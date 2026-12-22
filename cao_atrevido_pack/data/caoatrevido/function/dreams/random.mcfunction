execute store result score @s cao_roll run random value 1..4
execute if score @s cao_roll matches 1 run function caoatrevido:dreams/peaceful
execute if score @s cao_roll matches 2 run function caoatrevido:dreams/nightmare
execute if score @s cao_roll matches 3 run function caoatrevido:dreams/treasure
execute if score @s cao_roll matches 4 run function caoatrevido:dreams/events
