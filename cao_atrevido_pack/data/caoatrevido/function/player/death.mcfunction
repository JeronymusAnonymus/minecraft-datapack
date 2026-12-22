scoreboard players operation @s cao_deaths_seen = @s cao_deaths
tag @s add cao_dead
scoreboard players set @s sleeping 0
tellraw @s {"text":"Caíste... mas um cão atrevido levanta-se sempre.","color":"red"}
