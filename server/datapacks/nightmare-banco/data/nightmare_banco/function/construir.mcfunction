fill 158 70 453 186 70 463 polished_blackstone_bricks
fill 159 70 454 185 70 462 polished_deepslate
fill 169 70 458 175 70 467 deepslate_tiles
fill 158 71 453 158 76 463 deepslate_bricks
fill 186 71 453 186 76 463 deepslate_bricks
fill 158 71 453 186 76 453 deepslate_bricks
fill 158 71 463 186 76 463 deepslate_bricks
fill 159 71 463 159 77 463 polished_blackstone_bricks
setblock 159 72 463 chiseled_polished_blackstone
fill 165 71 463 165 77 463 polished_blackstone_bricks
setblock 165 72 463 chiseled_polished_blackstone
fill 168 71 463 168 77 463 polished_blackstone_bricks
setblock 168 72 463 chiseled_polished_blackstone
fill 176 71 463 176 77 463 polished_blackstone_bricks
setblock 176 72 463 chiseled_polished_blackstone
fill 179 71 463 179 77 463 polished_blackstone_bricks
setblock 179 72 463 chiseled_polished_blackstone
fill 185 71 463 185 77 463 polished_blackstone_bricks
setblock 185 72 463 chiseled_polished_blackstone
fill 161 73 463 162 75 463 purple_stained_glass
setblock 161 76 463 magenta_stained_glass
fill 166 73 463 167 75 463 purple_stained_glass
setblock 166 76 463 magenta_stained_glass
fill 178 73 463 179 75 463 purple_stained_glass
setblock 178 76 463 magenta_stained_glass
fill 181 73 463 182 75 463 purple_stained_glass
setblock 181 76 463 magenta_stained_glass
fill 168 71 463 176 76 463 polished_blackstone_bricks
fill 170 71 463 174 74 463 air
fill 171 75 463 173 75 463 air
fill 157 77 452 187 77 464 deepslate_tiles
fill 159 78 453 185 78 463 waxed_oxidized_cut_copper
fill 160 79 454 184 79 462 dark_prismarine
setblock 160 76 455 chain
setblock 160 75 455 lantern[hanging=true]
setblock 160 76 461 chain
setblock 160 75 461 lantern[hanging=true]
setblock 166 76 455 chain
setblock 166 75 455 lantern[hanging=true]
setblock 166 76 461 chain
setblock 166 75 461 lantern[hanging=true]
setblock 178 76 455 chain
setblock 178 75 455 lantern[hanging=true]
setblock 178 76 461 chain
setblock 178 75 461 lantern[hanging=true]
setblock 184 76 455 chain
setblock 184 75 455 lantern[hanging=true]
setblock 184 76 461 chain
setblock 184 75 461 lantern[hanging=true]
fill 168 71 458 176 71 458 polished_blackstone_bricks
setblock 168 72 458 soul_lantern
setblock 176 72 458 soul_lantern
fill 160 71 455 162 73 455 chiseled_bookshelf[facing=south]
setblock 161 74 455 soul_lantern
fill 182 71 455 184 73 455 chiseled_bookshelf[facing=south]
setblock 183 74 455 soul_lantern
setblock 169 70 464 sea_lantern
setblock 169 71 465 lantern
setblock 175 70 464 sea_lantern
setblock 175 71 465 lantern
setblock 171 82 464 polished_blackstone_bricks
setblock 172 82 464 polished_blackstone_bricks
setblock 173 82 464 polished_blackstone_bricks
setblock 170 81 464 polished_blackstone_bricks
setblock 171 81 464 ochre_froglight
setblock 172 81 464 ochre_froglight
setblock 173 81 464 sea_lantern
setblock 174 81 464 polished_blackstone_bricks
setblock 169 80 464 polished_blackstone_bricks
setblock 170 80 464 ochre_froglight
setblock 171 80 464 ochre_froglight
setblock 172 80 464 sea_lantern
setblock 173 80 464 ochre_froglight
setblock 174 80 464 ochre_froglight
setblock 175 80 464 polished_blackstone_bricks
setblock 169 79 464 polished_blackstone_bricks
setblock 170 79 464 sea_lantern
setblock 171 79 464 sea_lantern
setblock 172 79 464 ochre_froglight
setblock 173 79 464 sea_lantern
setblock 174 79 464 sea_lantern
setblock 175 79 464 polished_blackstone_bricks
setblock 169 78 464 polished_blackstone_bricks
setblock 170 78 464 ochre_froglight
setblock 171 78 464 ochre_froglight
setblock 172 78 464 sea_lantern
setblock 173 78 464 ochre_froglight
setblock 174 78 464 ochre_froglight
setblock 175 78 464 polished_blackstone_bricks
setblock 170 77 464 polished_blackstone_bricks
setblock 171 77 464 sea_lantern
setblock 172 77 464 ochre_froglight
setblock 173 77 464 ochre_froglight
setblock 174 77 464 polished_blackstone_bricks
setblock 171 76 464 polished_blackstone_bricks
setblock 172 76 464 polished_blackstone_bricks
setblock 173 76 464 polished_blackstone_bricks
setblock 177 71 464 dark_oak_sign[rotation=0]{"front_text":{"messages":["{\"text\":\"BANCO POKÉMON\"}","{\"text\":\"Venda de Pokémon\"}","{\"text\":\"Consulte o banqueiro\"}","{\"text\":\"\"}"],"color":"white","has_glowing_text":1}}
execute positioned 172.5 71 456.5 unless entity @e[type=cobblemon:npc,tag=nightmare_banqueiro,distance=..3] run function nightmare_banco:criar_banqueiro {classe:"nightmare_banco:banqueiro"}
execute positioned 172.5 71 456.5 run tag @e[type=cobblemon:npc,distance=..2,sort=nearest,limit=1] add nightmare_banqueiro
data merge entity @e[type=cobblemon:npc,tag=nightmare_banqueiro,limit=1] {Invulnerable:1b,NoAI:1b,PersistenceRequired:1b,Rotation:[0f,0f]}
execute if entity @e[type=cobblemon:npc,tag=nightmare_banqueiro,limit=1] run function nightmare_banco:concluir
