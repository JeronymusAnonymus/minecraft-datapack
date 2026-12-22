function caoatrevido:quests/rewards
scoreboard players add @s cao_quest 1
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.7 1.2
execute if score @s cao_quest matches 2 run tellraw @s {"text":"📜 Missão 2/4: dorme numa cama e visita o Mundo dos Sonhos.","color":"green"}
execute if score @s cao_quest matches 3 run tellraw @s {"text":"📜 Missão 3/4: deposita 3 relíquias no altar (/function caoatrevido:hub/item_drop).","color":"green"}
execute if score @s cao_quest matches 4 run tellraw @s {"text":"📜 Missão 4/4: invoca e derrota o Cão Atrevido Supremo (/function caoatrevido:bosses/summon).","color":"green"}
execute if score @s cao_quest matches 5.. run tellraw @s {"text":"🏆 Todas as missões completas! És um verdadeiro Cao Atrevido.","color":"gold","bold":true}
