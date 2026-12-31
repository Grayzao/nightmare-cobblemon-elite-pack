# O clone inclui o telhado, as placas e as entidades de bloco.
execute unless data storage nightmare_simetria_oeste:obra movido if block 116 71 492 cobblemon:pc[part=bottom] if block 132 71 492 cobblemon:healing_machine if block 119 71 510 dark_oak_sign if block 113 71 483 air if block 124 70 516 sea_lantern if block 124 70 529 deepslate_bricks store success storage nightmare_simetria_oeste:obra movido byte 1 run clone 112 70 488 136 84 510 112 70 482 replace move
execute if data storage nightmare_simetria_oeste:obra {movido:1b} run function nightmare_simetria_oeste:acesso
execute unless data storage nightmare_simetria_oeste:obra {concluida:1b} run say Warp oeste: a migracao nao passou pelas verificacoes.
forceload remove 112 482 136 529
