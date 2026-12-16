# Reconstroi a faixa de pedra que ficou exposta pelo clone e espelha o acesso sul em torno de Z=516.
fill 112 70 505 136 70 510 stone
fill 121 70 504 127 70 511 deepslate_bricks
setblock 121 70 506 waxed_oxidized_cut_copper
setblock 127 70 506 waxed_oxidized_cut_copper
setblock 121 70 510 waxed_oxidized_cut_copper
setblock 127 70 510 waxed_oxidized_cut_copper
setblock 118 70 505 deepslate_tiles
setblock 130 70 505 deepslate_tiles
setblock 118 71 505 dark_oak_fence
setblock 130 71 505 dark_oak_fence
setblock 118 72 505 soul_lantern
setblock 130 72 505 soul_lantern
execute if block 116 71 486 cobblemon:pc[part=bottom] if block 116 72 486 cobblemon:pc[part=top] if block 116 71 490 cobblemon:pc[part=bottom] if block 116 72 490 cobblemon:pc[part=top] if block 116 71 494 cobblemon:pc[part=bottom] if block 116 72 494 cobblemon:pc[part=top] if block 116 71 498 cobblemon:pc[part=bottom] if block 116 72 498 cobblemon:pc[part=top] if block 132 71 486 cobblemon:healing_machine if block 132 71 490 cobblemon:healing_machine if block 132 71 494 cobblemon:healing_machine if block 132 71 498 cobblemon:healing_machine if block 119 71 504 dark_oak_sign if block 119 71 510 air if block 118 72 505 soul_lantern if block 118 72 527 soul_lantern run data modify storage nightmare_simetria_oeste:obra concluida set value 1b
execute if data storage nightmare_simetria_oeste:obra {concluida:1b} run say Warp oeste alinhado: fachadas a 13 blocos, 4 PCs e 4 curadores conferidos.
