execute if score @s sleeping matches 1 run return 0
function caoatrevido:sleep/save_position
scoreboard players set @s sleeping 1
scoreboard players set @s cao_dream_time 0
execute in caoatrevido:dreams run fill -3 119 -3 3 119 3 minecraft:amethyst_block
execute in caoatrevido:dreams run fill -3 120 -3 3 123 3 minecraft:air
execute in caoatrevido:dreams run setblock 0 120 3 minecraft:end_rod
execute in caoatrevido:dreams run tp @s 0 121 0
effect give @s minecraft:slow_falling 10 0 true
effect give @s minecraft:night_vision 130 0 true
tellraw @s [{"text":"🌙 Entraste no Mundo dos Sonhos. ","color":"light_purple"},{"text":"Acordas em 2 minutos, ou /function caoatrevido:sleep/leave","color":"gray"}]
function caoatrevido:dreams/random
