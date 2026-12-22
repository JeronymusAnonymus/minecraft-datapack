scoreboard players add @s relics 1
particle minecraft:enchant ~ ~1 ~ 1 1 1 0.2 80
playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 1 1.2
tellraw @s [{"text":"Relíquia depositada! Total: ","color":"light_purple"},{"score":{"name":"@s","objective":"relics"},"color":"gold"},{"text":"/3","color":"light_purple"}]
execute if score @s relics matches 3.. unless score #global boss_ready matches 1 run function caoatrevido:hub/unlock_boss
