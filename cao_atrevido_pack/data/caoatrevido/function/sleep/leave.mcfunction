execute unless score @s sleeping matches 1 run return 0
scoreboard players set @s sleeping 0
scoreboard players set @s cao_dream_time 0
function caoatrevido:sleep/rewards
function caoatrevido:sleep/return_position
effect clear @s minecraft:night_vision
tellraw @s {"text":"☀ Acordaste.","color":"gold"}
