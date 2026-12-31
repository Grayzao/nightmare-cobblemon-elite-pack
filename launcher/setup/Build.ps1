param(
    [string]$ServerAddress,
    [string]$OutputDirectory = (Join-Path $PSScriptRoot '..\..\outputs')
)

$ErrorActionPreference = 'Stop'
$src = Split-Path $PSScriptRoot -Parent
$null = New-Item -ItemType Directory -Path $OutputDirectory -Force
$output = (Resolve-Path -LiteralPath $OutputDirectory).Path
$stage = Join-Path $output ('.setup-build-' + [guid]::NewGuid().ToString('N'))
$null = New-Item -ItemType Directory -Path $stage
$compiler = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'
$archive = Join-Path $stage 'launcher.zip'
try {
    if ($ServerAddress -and $ServerAddress -notmatch '^(?:[a-zA-Z0-9][a-zA-Z0-9.-]*|\[[0-9a-fA-F:]+\])(?::[1-9][0-9]{0,4})?$') {
        throw 'Endereco invalido. Use o dominio ou IP, seguido de :porta quando necessario.'
    }
    if ($ServerAddress -match ':(\d+)$' -and [int]$Matches[1] -gt 65535) { throw 'Porta invalida.' }
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $npcPack = 'Nightmare NPCs.zip'
    [IO.Compression.ZipFile]::CreateFromDirectory((Join-Path $src 'npc-resource-pack'), (Join-Path $stage $npcPack))
    $zip = [IO.Compression.ZipFile]::Open($archive, [IO.Compression.ZipArchiveMode]::Create)
    try {
        $files = 'Launcher.ps1','engine.mjs','pack.json','Abrir Launcher.cmd','Nightmare Decidueye - Retrato.ico',
            'Decidueye - Arte do Launcher.png','Notas da Versao.txt','README.md'
        foreach ($file in $files) {
            $path = Join-Path $src $file
            if ($file -eq 'Launcher.ps1') {
                $prepared = Join-Path $stage $file
                [IO.File]::WriteAllText($prepared,[IO.File]::ReadAllText($path),[Text.UTF8Encoding]::new($true))
                $path = $prepared
            }
            $null = [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip,$path,$file)
        }
        $null = [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip,(Join-Path $stage $npcPack),$npcPack)
        $config = $zip.CreateEntry('beta.json')
        $writer = [IO.StreamWriter]::new($config.Open())
        try { $writer.Write((@{server=$ServerAddress} | ConvertTo-Json -Compress)) } finally { $writer.Dispose() }
    } finally { $zip.Dispose() }
    $executable = Join-Path $output 'Instalar Nightmare Cobblemon Beta.exe'
    $stagedExe = Join-Path $stage 'NightmareSetup.exe'
    $compilerArgs = @(
        '/nologo','/target:winexe','/optimize+','/platform:anycpu','/reference:System.IO.Compression.dll',
        '/reference:System.IO.Compression.FileSystem.dll','/reference:System.Windows.Forms.dll',
        '/reference:Microsoft.CSharp.dll',"/resource:$archive,launcher.zip",
        "/win32icon:$(Join-Path $src 'Nightmare Decidueye - Retrato.ico')","/out:$stagedExe",
        (Join-Path $PSScriptRoot 'Setup.cs')
    )
    & $compiler @compilerArgs
    if ($LASTEXITCODE) { throw 'Falha ao compilar o instalador.' }
    Copy-Item -LiteralPath $stagedExe -Destination $executable -Force
    Get-Item -LiteralPath $executable | Select-Object FullName,Length
} finally {
    if ((Resolve-Path -LiteralPath $stage).Path -eq $stage -and (Split-Path $stage -Parent) -eq $output) {
        Remove-Item -LiteralPath $stage -Recurse -Force
    }
}
