scoreboard players set @s cao_joined 1
scoreboard players set @s cao_deaths_seen 0
give @s minecraft:bone[minecraft:custom_name={text:"Osso do Cao Atrevido",color:"gold"},minecraft:custom_data={cao_item:"bone"}] 1
give @s minecraft:bread 4
tellraw @s [{"text":"Bem-vindo ao ","color":"yellow"},{"text":"Cao Atrevido World Expansion","color":"gold","bold":true},{"text":"!","color":"yellow"}]
tellraw @s {"text":"1) Dorme numa cama -> Mundo dos Sonhos.  2) /function caoatrevido:quests/start -> missões.  3) /function caoatrevido:world/enter -> Mundo Atrevido (6 biomas).","color":"gray"}
function caoatrevido:player/join
