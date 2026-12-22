execute at @e[tag=cao_boss,limit=1] run particle minecraft:portal ~ ~2 ~ 1 1 1 0.1 100
effect give @e[tag=cao_boss] minecraft:speed 600 1 true
effect give @e[tag=cao_boss] minecraft:strength 600 0 true
tellraw @a {"text":"Fase 2: o Supremo fica mais rápido e forte!","color":"gold"}
