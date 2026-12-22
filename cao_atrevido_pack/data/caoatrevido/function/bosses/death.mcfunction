scoreboard players set #global cao_boss_active 0
scoreboard players set #global cao_boss_phase 0
bossbar remove caoatrevido:boss
kill @e[type=minecraft:wolf,tag=cao_boss_minion]
tellraw @a {"text":"🏆 O CÃO ATREVIDO SUPREMO FOI DERROTADO!","color":"gold","bold":true}
advancement grant @a only caoatrevido:boss_defeated
function caoatrevido:bosses/rewards
