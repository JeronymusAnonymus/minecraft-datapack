xp add @s 5 points
scoreboard players add @s dreams 1
execute store result score @s cao_roll run random value 1..3
execute if score @s cao_roll matches 1 run loot give @s loot caoatrevido:dreams/essence
execute if score @s cao_roll matches 2 run loot give @s loot caoatrevido:dreams/petals
