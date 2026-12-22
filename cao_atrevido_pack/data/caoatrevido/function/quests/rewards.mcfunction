execute if score @s cao_quest matches 1 run loot give @s loot caoatrevido:dreams/relics
execute if score @s cao_quest matches 1 run xp add @s 50 points
execute if score @s cao_quest matches 2 run loot give @s loot caoatrevido:dreams/essence
execute if score @s cao_quest matches 2 run xp add @s 75 points
execute if score @s cao_quest matches 3 run xp add @s 100 points
execute if score @s cao_quest matches 4 run xp add @s 150 points
tellraw @s {"text":"Missão concluída! Recompensa entregue.","color":"gold"}
