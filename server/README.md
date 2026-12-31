# Banco Pokémon

O banco fica ao lado do warp norte da cidade de teste. Use `/warp tp norte`, coloque o Pokémon no sexto espaço da equipe e fale com o banqueiro. A cotação de teste é de 50 dólares do Impactor.

A confirmação identifica o Pokémon pelo UUID. O inicial, o último Pokémon da equipe e Pokémon com item equipado ficam protegidos. Se o depósito falhar, não há remoção. A oferta vence após um minuto e pode ser usada uma vez.

## Instalação no servidor de teste

1. Pare o servidor e faça um backup do mundo.
2. Baixe as dependências indicadas em [banco-dependencies.json](banco-dependencies.json), confira os hashes SHA-512 e coloque os JARs em `mods/`.
3. Compacte o conteúdo de `datapacks/nightmare-banco` com `pack.mcmeta` na raiz. Coloque o ZIP em `world/datapacks/`.
4. Inicie o servidor Fabric de teste com Cobblemon 1.8.4 e Impactor. O datapack monta o banco e cria o NPC uma vez no mapa da cidade.

O pacote é instalado do lado do servidor. O launcher usa o mesmo perfil Fabric para conexão e para as notas da versão.

## Rancho Pokémon

O rancho fica ao sul do warp oeste. A loja usa a mesma conta Impactor do Banco Pokémon. Com o servidor parado, instale o JAR indicado em [rancho-dependencies.json](rancho-dependencies.json) e copie [config/cobbled_market](config/cobbled_market/) para `config/`. Compacte `datapacks/nightmare-rancho` com `pack.mcmeta` na raiz e instale o ZIP em `world/datapacks/`. Em uma cidade já construída, substitua o ZIP anterior do rancho. A construção e o comerciante são criados uma vez no mapa de teste.

| Produto | Preço em dólares do Impactor |
| --- | ---: |
| Bloco de rancho | 250 |
| Destiny Knot | 150 |
| Everstone | 75 |
| Power Weight, Power Bracer, Power Belt, Power Lens, Power Band ou Power Anklet | 100 cada |

O botão **Ver produtos** abre a vitrine com os ícones reais. Selecione um item para ver o preço e confirmar a compra de uma unidade. O prédio funciona como loja e não inclui blocos de pasto instalados.

## Simetria do warp oeste

No mapa de teste com o Centro Pokémon e o Rancho já construídos, o datapack `nightmare-simetria-oeste` move o Centro seis blocos ao norte. As duas fachadas ficam a 13 blocos do centro da plataforma e os acessos têm a mesma largura, com faixas de cobre e luminárias espelhadas.

Com o servidor parado e o mundo salvo em backup, compacte `datapacks/nightmare-simetria-oeste` com `pack.mcmeta` na raiz e instale o ZIP em `world/datapacks/`. A migração roda uma vez e confere os PCs e curadores nas novas posições.

## Skins do comerciante e do banqueiro

O visual dos dois NPCs usa o pacote de recursos que o launcher instala no cliente. Faça backup do mundo parado e substitua os ZIPs `nightmare-rancho` e `nightmare-banco` por pacotes montados a partir dos respectivos diretórios em `datapacks/`, com `pack.mcmeta` na raiz. Os NPCs existentes usam seus IDs de classe originais e carregam os visuais correspondentes ao reiniciar.

As texturas selecionadas são a [skin da fazendeira](https://pt-br.namemc.com/skin/84e95aed3b78e1a4) e a [skin do banqueiro](https://pt-br.namemc.com/skin/c79dcd3943abbb62). Uma troca só de textura ou modelo do pacote pode ser feita pelo launcher com o servidor ligado.
