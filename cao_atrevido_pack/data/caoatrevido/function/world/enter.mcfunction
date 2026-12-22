execute in caoatrevido:atrevido_world run fill -2 99 -2 2 99 2 minecraft:stone_bricks
execute in caoatrevido:atrevido_world run fill -2 100 -2 2 103 2 minecraft:air
execute in caoatrevido:atrevido_world run tp @s 0 101 0
effect give @s minecraft:slow_falling 15 0 true
tellraw @s {"text":"Bem-vindo ao Mundo Atrevido! 6 biomas: Planícies dos Cães, Campos do Scratch, Minecraftices, Fábrica Blockbench, Terras de Cristal e Floresta dos Sonhos. Voltar: /function caoatrevido:world/leave","color":"gold"}
