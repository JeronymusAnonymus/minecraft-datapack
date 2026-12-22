execute at @e[tag=cao_boss,limit=1] run summon minecraft:wolf ~5 ~ ~ {Tags:["cao_boss_minion"],AngryTime:1200}
execute at @e[tag=cao_boss,limit=1] run summon minecraft:wolf ~-5 ~ ~ {Tags:["cao_boss_minion"],AngryTime:1200}
tellraw @a {"text":"Fase 1: o Supremo chama a matilha!","color":"yellow"}
