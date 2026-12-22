particle minecraft:happy_villager ~ ~1.5 ~ 0.5 0.5 0.5 0.02 8
execute store result score #mod cao_tmp run scoreboard players get #loop cao_timer
scoreboard players operation #mod cao_tmp %= 10 cao_const
execute if score #mod cao_tmp matches 0 run title @s actionbar {"text":"Altar: /function caoatrevido:hub/item_drop para depositar uma relíquia","color":"light_purple"}
