import { spawn, spawnSync } from 'node:child_process';
import { createHash, randomUUID } from 'node:crypto';
import { createReadStream, createWriteStream, existsSync } from 'node:fs';
import { copyFile, mkdir, mkdtemp, open, readFile, readdir, rename, rm, stat, writeFile } from 'node:fs/promises';
import { homedir, release } from 'node:os';
import { basename, delimiter, dirname, join, resolve } from 'node:path';
import { Readable } from 'node:stream';
import { pipeline } from 'node:stream/promises';
import { fileURLToPath } from 'node:url';

const home = dirname(fileURLToPath(import.meta.url));
const project = process.env.NIGHTMARE_PROJECT ?? join(homedir(), 'Desktop', 'Cobblemon Local');
const runtime = resolve(process.env.NIGHTMARE_DATA ?? join(process.env.LOCALAPPDATA, 'Nightmare Cobblemon'));
const cache = join(project, 'Modpack Teste v1', 'Cliente', '.minecraft');
const game = join(runtime, '.minecraft');
const pack = await json(join(home, 'pack.json'));
const betaPath = join(home, 'beta.json');
const beta = existsSync(betaPath) ? await json(betaPath) : null;
const fabricId = `fabric-loader-${pack.fabric}-${pack.minecraft}`;
const officialHosts = new Set(['piston-meta.mojang.com', 'piston-data.mojang.com', 'launcher.mojang.com',
  'launchermeta.mojang.com', 'libraries.minecraft.net', 'resources.download.minecraft.net',
  'meta.fabricmc.net', 'maven.fabricmc.net', 'cdn.modrinth.com',
  'github.com', 'release-assets.githubusercontent.com', 'objects.githubusercontent.com', 'hmcl.glavo.site']);

async function saveJson(file, value) {
  await mkdir(dirname(file), { recursive: true });
  const temporary = `${file}.${randomUUID()}.tmp`;
  try {
    await writeFile(temporary, JSON.stringify(value, null, 2));
    await rename(temporary, file);
  } finally {
    await rm(temporary, { force: true });
  }
}

async function launchSettings() {
  const file = join(runtime, 'game-preferences.json');
  if (!existsSync(file)) return null;
  const { minMemory, maxMemory, width, height } = await json(file);
  if (![minMemory, maxMemory, width, height].every(Number.isInteger)
      || minMemory < 512 || maxMemory < 2048 || maxMemory > 65536 || minMemory > maxMemory
      || width < 320 || width > 7680 || height < 240 || height > 4320) {
    throw new Error('Revise os limites de RAM e resolução nas configurações do launcher.');
  }
  return { minMemory, maxMemory, width, height };
}

async function prepareOfflineSkin(name) {
  const selected = join(runtime, 'offline-skins', name + '.png');
  if (!existsSync(selected)) return null;
  const mod = pack.offlineSkinMod;
  const root = 'CustomSkinLoader';
  const jar = await materialize(join(root, 'Nightmare', mod.name), mod.url, mod.sha512, 'sha512');
  const relativeSkin = 'LocalSkin/skins/{USERNAME}.png';
  const localProvider = { name: 'LocalSkin', type: 'Legacy', skin: relativeSkin, checkPNG: true, model: 'auto' };
  const configFile = join(game, root, 'CustomSkinLoader.json');
  const config = existsSync(configFile) ? await json(configFile) : {
    enableLocalProfileCache: false,
    loadlist: [{ name: 'Mojang', type: 'MojangAPI', apiRoot: 'https://api.mojang.com/', sessionRoot: 'https://sessionserver.mojang.com/' }]
  };
  if (!Array.isArray(config.loadlist)) throw new Error('A lista de fontes de skin do cliente está inválida.');
  if (config.loadlist[0]?.skin !== relativeSkin) {
    const existing = config.loadlist.find(provider => provider?.type === 'Legacy' && provider.skin === relativeSkin);
    config.loadlist = [existing ?? localProvider, ...config.loadlist.filter(provider => provider !== existing)];
    await saveJson(configFile, config);
  }

  const skinFile = join(game, root, 'LocalSkin', 'skins', name + '.png');
  await mkdir(dirname(skinFile), { recursive: true });
  if (!existsSync(skinFile) || !((await readFile(skinFile)).equals(await readFile(selected)))) {
    const temporary = `${skinFile}.${randomUUID()}.tmp`;
    try {
      await copyFile(selected, temporary);
      await rename(temporary, skinFile);
    } finally {
      await rm(temporary, { force: true });
    }
  }
  return jar;
}

async function microsoftProfile() {
  const localConfig = join(runtime, '.hmcl', 'config');
  const selection = join(localConfig, 'launcher-settings.json');
  if (!existsSync(selection)) return {};
  const { selectedAccount } = await json(selection);
  if (typeof selectedAccount !== 'string' || !selectedAccount) return {};

  const stores = [join(localConfig, 'accounts.json'), join(runtime, 'hmcl-user', 'config', 'user-accounts.json')];
  let account;
  for (const store of stores) {
    if (!existsSync(store)) continue;
    const { accounts } = await json(store);
    if (!Array.isArray(accounts)) continue;
    account = accounts.find(item => item?.accountID === selectedAccount && item.type === 'microsoft');
    if (account) break;
  }
  const id = typeof account?.profileID === 'string' ? account.profileID.replaceAll('-', '') : '';
  if (!/^[a-f\d]{32}$/i.test(id)) return {};

  const cacheFile = join(runtime, 'profile-avatars', `${id}.json`);
  const skinPath = join(runtime, 'profile-avatars', `${id}.png`);
  const cached = existsSync(cacheFile) ? await json(cacheFile).catch(() => ({})) : {};
  const previous = { name: cached.name, skinPath: existsSync(skinPath) ? skinPath : undefined };
  const cacheAge = await stat(cacheFile).then(file => Date.now() - file.mtimeMs, () => Infinity);
  if (previous.name && cacheAge < 15 * 60 * 1000) return previous;

  try {
    const profileResponse = await fetch(`https://sessionserver.mojang.com/session/minecraft/profile/${id}`,
      { redirect: 'error', signal: AbortSignal.timeout(5500) });
    if (!profileResponse.ok) return previous;
    const profile = await profileResponse.json();
    if (!/^[A-Za-z0-9_]{3,16}$/.test(profile.name ?? '')) return previous;
    const texture = profile.properties?.find(property => property.name === 'textures')?.value;
    const skinAddress = texture && JSON.parse(Buffer.from(texture, 'base64').toString('utf8')).textures?.SKIN?.url;
    if (typeof skinAddress === 'string') {
      const address = new URL(skinAddress);
      if (!['http:', 'https:'].includes(address.protocol) || address.hostname !== 'textures.minecraft.net'
          || address.username || address.password || address.port || address.search || address.hash
          || !/^\/texture\/[a-f\d]{32,64}$/i.test(address.pathname)) throw new Error('URL de skin inválida.');
      const skinResponse = await fetch(`https://textures.minecraft.net${address.pathname}`,
        { redirect: 'error', signal: AbortSignal.timeout(5500) });
      if (!skinResponse.ok) throw new Error('Skin indisponível.');
      const png = Buffer.from(await skinResponse.arrayBuffer());
      if (png.length > 1048576 || png.subarray(0, 8).toString('hex') !== '89504e470d0a1a0a') throw new Error('Skin inválida.');
      await mkdir(dirname(skinPath), { recursive: true });
      const temporary = `${skinPath}.${randomUUID()}.tmp`;
      try {
        await writeFile(temporary, png);
        await rename(temporary, skinPath);
      } finally {
        await rm(temporary, { force: true });
      }
    } else {
      await rm(skinPath, { force: true });
    }
    await saveJson(cacheFile, { name: profile.name });
    return { name: profile.name, skinPath: existsSync(skinPath) ? skinPath : undefined };
  } catch {
    return previous;
  }
}

async function json(file) {
  return JSON.parse((await readFile(file, 'utf8')).replace(/^\uFEFF/, ''));
}

async function checksum(file, algorithm) {
  const hash = createHash(algorithm);
  for await (const chunk of createReadStream(file)) hash.update(chunk);
  return hash.digest('hex');
}

async function download(url, file) {
  let address = new URL(url);
  for (let attempt = 0; attempt < 5; attempt++) {
    if (address.protocol !== 'https:' || !officialHosts.has(address.hostname)) {
      throw new Error('Origem de download inesperada.');
    }
    const response = await fetch(address, { redirect: 'manual', signal: AbortSignal.timeout(180000) });
    if (response.status >= 300 && response.status < 400 && response.headers.has('location')) {
      address = new URL(response.headers.get('location'), address);
      await response.body?.cancel();
      continue;
    }
    if (!response.ok) throw new Error(`Download indisponível (HTTP ${response.status}): ${basename(file)}`);
    await pipeline(Readable.fromWeb(response.body), createWriteStream(file, { flags: 'wx' }));
    return;
  }
  throw new Error('Muitos redirecionamentos no download.');
}

async function materialize(relative, url, digest, algorithm = 'sha1') {
  const file = join(game, relative);
  const valid = async candidate => existsSync(candidate) && (!digest || (await checksum(candidate, algorithm)) === digest);
  if (await valid(file)) return file;
  const source = join(cache, relative);
  const tmp = `${file}.${randomUUID()}.partial`;
  await mkdir(dirname(file), { recursive: true });
  try {
    if (await valid(source)) await copyFile(source, tmp);
    else await download(url, tmp);
    if (!(await valid(tmp))) throw new Error(`Verificação do arquivo falhou: ${basename(file)}`);
    await rename(tmp, file);
    return file;
  } finally {
    await rm(tmp, { force: true });
  }
}

async function batch(items, work) {
  let next = 0;
  let failure;
  await Promise.all(Array.from({ length: Math.min(items.length, 12) }, async () => {
    while (!failure && next < items.length) {
      const item = items[next++];
      try { await work(item); } catch (error) { failure = error; }
    }
  }));
  if (failure) throw failure;
}

function allowed(rules) {
  if (!rules) return true;
  let result = false;
  for (const rule of rules) {
    const os = rule.os ?? {};
    if (rule.features || (os.name && os.name !== 'windows') ||
        (os.arch && os.arch !== (process.arch === 'ia32' ? 'x86' : process.arch)) ||
        (os.version && !new RegExp(os.version).test(release()))) continue;
    result = rule.action === 'allow';
  }
  return result;
}

function libraryAsset(library) {
  if (library.downloads?.artifact) return library.downloads.artifact;
  const [group, artifact, version] = library.name.split(':');
  const path = `${group.replaceAll('.', '/')}/${artifact}/${version}/${artifact}-${version}.jar`;
  return { path, url: new URL(path, library.url).href, sha1: library.sha1 };
}

function java() {
  const bundled = join(process.env.APPDATA, '.minecraft', 'runtime', 'java-runtime-delta', 'windows-x64', 'java-runtime-delta');
  for (const folder of [join(runtime, 'java-21'), process.env.JAVA_HOME, bundled].filter(Boolean)) {
    const candidate = join(folder, 'bin', 'java.exe');
    if (existsSync(candidate) && /version "21\./.test(spawnSync(candidate, ['-version'], { encoding: 'utf8', windowsHide: true }).stderr ?? '')) return candidate;
  }
  if (/version "21\./.test(spawnSync('java.exe', ['-version'], { encoding: 'utf8', windowsHide: true }).stderr ?? '')) return 'java.exe';
  return null;
}

async function prepareJava() {
  if (java()) return;
  console.log('Baixando o Java 21…');
  const api = 'https://api.adoptium.net/v3/assets/latest/21/hotspot?architecture=x64&image_type=jre&os=windows&vendor=eclipse';
  const response = await fetch(api, { redirect: 'error', signal: AbortSignal.timeout(30000) });
  if (!response.ok) throw new Error('O catálogo oficial do Java 21 está indisponível.');
  const archive = (await response.json())[0]?.binary?.package;
  if (!archive?.link || !/^[a-f0-9]{64}$/i.test(archive.checksum)) throw new Error('O download oficial do Java 21 não pôde ser validado.');
  const staging = await mkdtemp(join(runtime, 'java-'));
  try {
    const zip = join(staging, 'java.zip');
    await download(archive.link, zip);
    if (await checksum(zip, 'sha256') !== archive.checksum.toLowerCase()) throw new Error('O SHA-256 do Java 21 divergiu.');
    const result = spawnSync('tar.exe', ['-xf', zip, '-C', staging], { windowsHide: true });
    if (result.status !== 0) throw new Error('Não foi possível extrair o Java 21.');
    const dirs = await readdir(staging, { withFileTypes: true });
    const entry = dirs.find(dir => dir.isDirectory() && existsSync(join(staging, dir.name, 'bin', 'java.exe')));
    if (!entry) throw new Error('Executável do Java 21 ausente.');
    const candidate = join(staging, entry.name);
    const version = spawnSync(join(candidate, 'bin', 'java.exe'), ['-version'], { windowsHide: true, encoding: 'utf8' });
    if (version.status !== 0 || !/version "21\./.test(version.stderr ?? '')) throw new Error('O Java baixado não iniciou.');
    const published = join(runtime, 'java-21');
    if (existsSync(published)) await rename(published, join(runtime, 'java-21-anterior-' + randomUUID()));
    await rename(candidate, published);
  } finally {
    await rm(staging, { recursive: true, force: true });
  }
}

function serverList(serverAddress) {
  const string = value => {
    const bytes = Buffer.from(value);
    const length = Buffer.alloc(2);
    length.writeUInt16BE(bytes.length);
    return Buffer.concat([length, bytes]);
  };
  const entries = [];
  if (serverAddress) entries.push(['Nightmare Cobblemon', serverAddress]);
  entries.push(['Nightmare Cobblemon - Teste local', '127.0.0.1:25566']);
  const count = Buffer.alloc(4);
  count.writeInt32BE(entries.length);
  return Buffer.concat([
    Buffer.from([10, 0, 0, 9]), string('servers'), Buffer.from([10]), count,
    ...entries.flatMap(([name, address]) => [
      Buffer.from([8]), string('name'), string(name), Buffer.from([8]), string('ip'), string(address), Buffer.from([0])
    ]),
    Buffer.from([0])
  ]);
}

async function installNpcResources() {
  const name = 'Nightmare NPCs.zip';
  const source = join(home, name);
  if (!existsSync(source)) return;
  const directory = join(game, 'resourcepacks');
  const target = join(directory, name);
  const contents = await readFile(source);
  await mkdir(directory, { recursive: true });
  if (!existsSync(target) || !(await readFile(target)).equals(contents)) {
    const temporary = target + '.' + randomUUID() + '.tmp';
    try {
      await writeFile(temporary, contents);
      await rename(temporary, target);
    } finally {
      await rm(temporary, { force: true });
    }
  }

  const file = join(game, 'options.txt');
  const original = existsSync(file) ? await readFile(file, 'utf8') : '';
  const entry = /^resourcePacks:(.*)$/m.exec(original);
  const packs = entry ? JSON.parse(entry[1]) : ['vanilla'];
  if (!Array.isArray(packs) || packs.some(pack => typeof pack !== 'string')) {
    throw new Error('A lista de pacotes de recursos do Minecraft está inválida.');
  }
  const id = 'file/' + name;
  if (packs.includes(id)) return;
  packs.push(id);
  const selection = 'resourcePacks:' + JSON.stringify(packs);
  const updated = entry ? original.replace(entry[0], selection)
    : original + (original && !original.endsWith('\n') ? '\n' : '') + selection + '\n';
  const temporary = file + '.' + randomUUID() + '.tmp';
  try {
    await writeFile(temporary, updated);
    await rename(temporary, file);
  } finally {
    await rm(temporary, { force: true });
  }
}

async function install() {
  let lock;
  await mkdir(runtime, { recursive: true });
  const lockPath = join(runtime, 'install.lock');
  try { lock = await open(lockPath, 'wx'); } catch (e) {
    if (e.code === 'EEXIST') throw new Error('Já existe uma instalação em andamento.');
    throw e;
  }
  try {
    await prepareJava();
    console.log(`Verificando os ${pack.mods.length} mods do cliente…`);
    await batch(pack.mods, ({ name, url, sha512 }) => {
      if (name !== basename(name) || !name.endsWith('.jar')) throw new Error('Nome de mod inválido.');
      return materialize(join('mods', name), url, sha512, 'sha512');
    });
    console.log('Preparando Minecraft e Fabric…');
    const vanillaPath = join('versions', pack.minecraft, `${pack.minecraft}.json`);
    let metadataUrl = '';
    if (!existsSync(join(game, vanillaPath)) && !existsSync(join(cache, vanillaPath))) {
      const manifest = await fetch('https://piston-meta.mojang.com/mc/game/version_manifest_v2.json', { redirect: 'error', signal: AbortSignal.timeout(15000) });
      if (!manifest.ok) throw new Error('Catálogo de versões do Minecraft indisponível.');
      const version = (await manifest.json()).versions.find(item => item.id === pack.minecraft);
      if (!version) throw new Error('Versão do Minecraft ausente no catálogo.');
      metadataUrl = version.url;
      await materialize(vanillaPath, metadataUrl, version.sha1);
    }
    const vanilla = await json(await materialize(vanillaPath, metadataUrl));
    const fabric = await json(await materialize(join('versions', fabricId, `${fabricId}.json`),
      `https://meta.fabricmc.net/v2/versions/loader/${pack.minecraft}/${pack.fabric}/profile/json`));
    const artifacts = [...fabric.libraries, ...vanilla.libraries.filter(lib => allowed(lib.rules))].map(libraryAsset);
    const client = join('versions', pack.minecraft, `${pack.minecraft}.jar`);
    await materialize(client, vanilla.downloads.client.url, vanilla.downloads.client.sha1);
    await batch(artifacts, artifact => materialize(join('libraries', artifact.path), artifact.url, artifact.sha1));
    const remapped = join('.fabric', 'remappedJars', `minecraft-${pack.minecraft}-${pack.fabric}`, 'client-intermediary.jar');
    if (!existsSync(join(game, remapped)) && existsSync(join(cache, remapped))) await materialize(remapped, '');
    console.log('Verificando os recursos do jogo…');
    const index = vanilla.assetIndex;
    const assets = await json(await materialize(join('assets', 'indexes', `${index.id}.json`), index.url, index.sha1));
    const hashes = [...new Set(Object.values(assets.objects).map(asset => asset.hash))];
    await batch(hashes, hash => {
      const shard = hash.slice(0, 2);
      return materialize(join('assets', 'objects', shard, hash), `https://resources.download.minecraft.net/${shard}/${hash}`, hash);
    });
    const listPath = join(game, 'servers.dat');
    if (!existsSync(listPath)) {
      await writeFile(listPath, serverList(beta?.server), { flag: 'wx' });
    } else if (beta?.server && (await readFile(listPath)).equals(serverList())) {
      const next = listPath + '.' + randomUUID() + '.partial';
      try {
        await writeFile(next, serverList(beta.server), { flag: 'wx' });
        await rename(next, listPath);
      } finally {
        await rm(next, { force: true });
      }
    }
    await installNpcResources();
    await writeFile(join(runtime, 'modpack-ready'), fabricId);
    console.log('Instalação verificada.');
    return { vanilla, fabric, artifacts, client };
  } finally {
    await lock.close();
    await rm(lockPath, { force: true });
  }
}

async function offline(name, files, smokeTest, settings) {
  if (!/^[A-Za-z0-9_]{3,16}$/.test(name)) throw new Error('Use um nome de 3 a 16 letras, números ou sublinhados.');
  const skinMod = await prepareOfflineSkin(name);
  const hash = createHash('md5').update(`OfflinePlayer:${name}`).digest();
  hash[6] = (hash[6] & 15) | 48;
  hash[8] = (hash[8] & 63) | 128;
  const nativeDir = join(runtime, 'natives');
  await mkdir(nativeDir, { recursive: true });
  const vars = {
    natives_directory: nativeDir, launcher_name: 'NightmareCobblemon', launcher_version: '0.1.0',
    classpath: [...files.artifacts.map(item => join(game, 'libraries', item.path)), join(game, files.client)].join(delimiter),
    auth_player_name: name, version_name: fabricId, game_directory: game, assets_root: join(game, 'assets'),
    assets_index_name: files.vanilla.assetIndex.id, auth_uuid: hash.toString('hex'), auth_access_token: '0',
    clientid: '', auth_xuid: '', user_type: 'legacy', version_type: 'release'
  };
  const expand = args => args.flatMap(arg => typeof arg === 'string' ? [arg] : allowed(arg.rules) ? [arg.value].flat() : [])
    .map(arg => arg.replace(/\$\{([^}]+)\}/g, (_, key) => {
      if (!(key in vars)) throw new Error(`Parâmetro de jogo desconhecido: ${key}`);
      return vars[key];
    }));
  const jvm = [`-Xms${settings?.minMemory ?? 512}M`, `-Xmx${settings?.maxMemory ?? 4096}M`];
  if (skinMod) jvm.push(`-Dfabric.addMods=${skinMod}`);
  const args = [...jvm, ...expand(files.fabric.arguments.jvm), ...expand(files.vanilla.arguments.jvm), files.fabric.mainClass,
    ...expand(files.vanilla.arguments.game), ...expand(files.fabric.arguments.game)];
  if (settings) args.push('--width', String(settings.width), '--height', String(settings.height));
  const argFile = join(runtime, 'launch-offline.args');
  await writeFile(argFile, args.map(arg => `"${arg.replaceAll('\\', '\\\\').replaceAll('"', '\\"')}"`).join('\n'));
  console.log('Abrindo Minecraft 1.21.1 com Fabric…');
  const getJava = java();
  const logFile = join(runtime, 'java-launch.log');
  const log = smokeTest ? null : await open(logFile, 'w');
  let child;
  try {
    child = spawn(getJava, [`@${argFile}`], {
      cwd: game, windowsHide: true, stdio: smokeTest ? 'inherit' : ['ignore', log.fd, log.fd], detached: !smokeTest
    });
  } finally {
    await log?.close();
  }
  const exit = new Promise(done => child.once('exit', done));
  await new Promise((done, fail) => { child.once('spawn', done); child.once('error', fail); });
  if (smokeTest) {
    process.exitCode = await exit ?? 1;
  } else {
    const timeout = Symbol();
    const result = await Promise.race([exit, new Promise(done => setTimeout(done, 2500, timeout))]);
    if (result !== timeout && result !== 0) throw new Error('O Minecraft encerrou ao iniciar. Confira java-launch.log na pasta da instância.');
    child.unref();
    console.log('Minecraft iniciado.');
  }
}

async function microsoft(settings) {
  const hmclFolder = join(project, 'Cliente HMCL');
  const name = 'HMCL-3.17.3.jar';
  const digest = '81bbcb6004f751c139cffbef0eb3d641f5e82b4c402b07da3eb3e806fbe58a4a';
  const local = join(hmclFolder, name);
  const jar = join(runtime, name);
  if (!existsSync(jar) || await checksum(jar, 'sha256') !== digest) {
    const temp = jar + '.' + randomUUID() + '.partial';
    try {
      if (existsSync(local) && await checksum(local, 'sha256') === digest) await copyFile(local, temp);
      else await download('https://github.com/HMCL-dev/HMCL/releases/download/v3.17.3/' + name, temp);
      if (await checksum(temp, 'sha256') !== digest) throw new Error('O SHA-256 do HMCL divergiu.');
      await rename(temp, jar);
    } finally { await rm(temp, { force: true }); }
  }
  const profileSettings = join(runtime, '.hmcl', 'config');
  await mkdir(profileSettings, { recursive: true });
  const configPath = join(profileSettings, 'game-directories.json');
  const directoryId = 'game-directory:7105bc1f-490e-5e8c-878c-f5844c3d4bc3';
  if (!existsSync(configPath)) await writeFile(configPath, JSON.stringify({
    '$schema': 'https://schemas.glavo.site/hmcl/game-directories/1.0.0',
    directories: [{ id: directoryId, path: '.minecraft' }]
  }));
  const launcherSettings = join(profileSettings, 'launcher-settings.json');
  if (!existsSync(launcherSettings)) await writeFile(launcherSettings, JSON.stringify({
    '$schema': 'https://schemas.glavo.site/hmcl/launcher-settings/1.0.0',
    selectedGameDirectory: directoryId,
    selectedInstance: { [directoryId]: fabricId }
  }));
  if (settings) {
    const file = join(game, 'versions', fabricId, '.hmcl', 'config', 'instance-game-settings.json');
    const existing = existsSync(file) ? await json(file) : {};
    const properties = { autoMemory: false, ...settings };
    await saveJson(file, {
      '$schema': 'https://schemas.glavo.site/hmcl/instance-game-settings/1.0.0',
      ...existing, ...properties,
      overrideProperties: [...new Set([...(existing.overrideProperties ?? []), ...Object.keys(properties)])]
    });
  }
  const child = spawn(java(), [`-Dhmcl.home=${join(runtime, 'hmcl-user')}`,
    `-Dhmcl.dependencies.dir=${join(hmclFolder, '.hmcl', 'dependencies')}`,
    `-Djavafx.cachedir=${join(hmclFolder, '.javafx-cache')}`, '-jar', jar],
    { cwd: runtime, windowsHide: true, stdio: 'ignore', detached: true });
  await new Promise((done, fail) => { child.once('spawn', done); child.once('error', fail); });
  child.unref();
  console.log('Entre com Microsoft no HMCL e clique em Launch Game na instância Fabric.');
}

try {
  const [action, name] = process.argv.slice(2);
  if (!['install', 'offline', 'microsoft', 'smoke-test', 'profile'].includes(action)) throw new Error('Ação do launcher inválida.');
  if (['offline', 'smoke-test'].includes(action) && !/^[A-Za-z0-9_]{3,16}$/.test(name ?? '')) {
    throw new Error('Use um nome de 3 a 16 letras, números ou sublinhados.');
  }
  if (action === 'profile') {
    console.log(JSON.stringify(await microsoftProfile()));
  } else {
    const settings = action === 'install' ? null : await launchSettings();
    const files = await install();
    if (action === 'offline' || action === 'smoke-test') await offline(name, files, action === 'smoke-test', settings);
    if (action === 'microsoft') await microsoft(settings);
  }
} catch (error) {
  console.error(error.message);
  process.exitCode = 1;
}
