# Nightmare Cobblemon Elite Group

Launcher Windows para o modpack Nightmare Cobblemon. O pacote usa Minecraft Java 1.21.1, Fabric e Cobblemon 1.8.4.

O launcher prepara o modpack, oferece perfil offline ou Microsoft via HMCL, salva os ajustes de RAM e resolução e carrega a skin local ao jogar offline. Veja as [notas da versão](launcher/Notas%20da%20Versao.txt).

## Releases da equipe

Baixe o instalador de produção na release [Nightmare Cobblemon - Elite v1.0.3](../../releases/tag/v1.0.3). As Betas 1 a 6 são versões de teste e apontam para o servidor local.

## Instalar e testar

Baixe **Instalar Nightmare Cobblemon Beta.exe** em **Releases**. O instalador registra o servidor de teste local em `127.0.0.1:25566`. Consulte o [guia do launcher](launcher/README.md) para usar os perfis e a verificação de arquivos.

As instruções de instalação do Banco Pokémon ficam no [guia do servidor](server/README.md).

## Compilar no Windows

Na raiz do repositório, execute `powershell -NoProfile -File .\launcher\setup\Build.ps1`. O executável é salvo em `outputs/`.

## Menu do jogo

O [tema de vitrais](fancymenu/) inclui o menu principal com Giratina e os fundos de Criar novo mundo e Multijogador. Os layouts e as artes do FancyMenu estão disponíveis para instalação na pasta `config/fancymenu` da instância de teste. Em uma configuração existente, preserve os arquivos locais antes de aplicar o tema.
