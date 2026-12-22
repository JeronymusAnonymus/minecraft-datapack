execute unless score #global boss_ready matches 1 run tellraw @s {"text":"O boss ainda está selado: deposita 3 relíquias no altar primeiro (ou /function caoatrevido:debug/test_boss para testar).","color":"red"}
execute if score #global cao_boss_active matches 1 run tellraw @s {"text":"O Cão Atrevido Supremo já está invocado!","color":"red"}
execute if score #global boss_ready matches 1 unless score #global cao_boss_active matches 1 run function caoatrevido:bosses/summon_now
