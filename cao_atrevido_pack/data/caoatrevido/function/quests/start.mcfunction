execute if score @s cao_quest matches 1.. run tellraw @s [{"text":"Já tens uma missão ativa (etapa ","color":"yellow"},{"score":{"name":"@s","objective":"cao_quest"},"color":"gold"},{"text":"). Completa-a primeiro!","color":"yellow"}]
execute unless score @s cao_quest matches 1.. run function caoatrevido:quests/start_now
