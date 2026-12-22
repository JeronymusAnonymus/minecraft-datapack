execute store result score @s cao_x run data get entity @s Pos[0] 1
execute store result score @s cao_y run data get entity @s Pos[1] 1
execute store result score @s cao_z run data get entity @s Pos[2] 1
data modify storage caoatrevido:players return set value {}
execute store result storage caoatrevido:players return.x int 1 run scoreboard players get @s cao_x
execute store result storage caoatrevido:players return.y int 1 run scoreboard players get @s cao_y
execute store result storage caoatrevido:players return.z int 1 run scoreboard players get @s cao_z
data modify storage caoatrevido:players return.dim set from entity @s Dimension
