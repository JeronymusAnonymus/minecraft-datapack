# Cao Atrevido World Expansion — arranque / reload
function caoatrevido:setup/scoreboards
function caoatrevido:setup/gamerules
function caoatrevido:setup/storage
execute unless score #global boss_ready matches 0..1 run scoreboard players set #global boss_ready 0
execute unless score #global cao_boss_active matches 0..1 run scoreboard players set #global cao_boss_active 0
scoreboard players set #tick cao_timer 0
tellraw @a [{"text":"[Cao Atrevido] ","color":"gold"},{"text":"Datapack carregado! Dorme numa cama para sonhar, ou /function caoatrevido:world/enter para o Mundo Atrevido.","color":"yellow"}]
