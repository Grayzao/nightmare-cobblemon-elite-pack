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

O rancho fica ao sul do warp oeste. A loja usa a mesma integração de economia do Banco Pokémon. Compacte `datapacks/nightmare-rancho` com `pack.mcmeta` na raiz e instale o ZIP em `world/datapacks/` com o servidor parado. A construção e o comerciante são criados uma vez no mapa de teste.

| Produto | Preço em dólares do Impactor |
| --- | ---: |
| Bloco de rancho | 250 |
| Destiny Knot | 150 |
| Everstone | 75 |
| Power Weight, Power Bracer, Power Belt, Power Lens, Power Band ou Power Anklet | 100 cada |

O comerciante mostra o preço antes da confirmação e entrega uma unidade por compra. O prédio funciona como loja e não inclui blocos de pasto instalados.
