scoreboard players set @s cao_tmp 0
execute if score @s cao_tmp matches 0 store result score @s cao_tmp run clear @s minecraft:amethyst_shard[minecraft:custom_data~{cao_relic:"crystal"}] 1
execute if score @s cao_tmp matches 0 store result score @s cao_tmp run clear @s minecraft:echo_shard[minecraft:custom_data~{cao_relic:"essence"}] 1
execute if score @s cao_tmp matches 0 store result score @s cao_tmp run clear @s minecraft:nether_star[minecraft:custom_data~{cao_relic:"core"}] 1
execute if score @s cao_tmp matches 1.. run function caoatrevido:hub/deposit_ok
execute if score @s cao_tmp matches 0 run tellraw @s {"text":"Não tens nenhuma relíquia (cristal/essência/núcleo) para depositar. Sonha, faz quests ou derrota o boss.","color":"red"}
