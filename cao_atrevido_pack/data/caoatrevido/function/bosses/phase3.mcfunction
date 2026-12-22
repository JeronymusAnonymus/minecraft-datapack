effect give @a[distance=..24] minecraft:levitation 2 0 true
effect give @e[tag=cao_boss] minecraft:resistance 600 0 true
execute at @e[tag=cao_boss,limit=1] run particle minecraft:soul_fire_flame ~ ~2 ~ 1 1 1 0.1 100
tellraw @a {"text":"Fase 3: o Supremo está furioso! Cuidado com a levitação!","color":"red"}
