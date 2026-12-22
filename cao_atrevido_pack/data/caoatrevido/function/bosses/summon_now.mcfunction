scoreboard players set #global cao_boss_active 1
scoreboard players set #global cao_boss_phase 1
summon minecraft:warden ~ ~1 ~ {CustomName:{text:"Cão Atrevido Supremo",color:"gold"},CustomNameVisible:1b,PersistenceRequired:1b,Tags:["cao_boss"],Health:300.0f,attributes:[{id:"minecraft:max_health",base:300.0}]}
bossbar remove caoatrevido:boss
bossbar add caoatrevido:boss {"text":"Cão Atrevido Supremo","color":"gold"}
bossbar set caoatrevido:boss max 300
bossbar set caoatrevido:boss value 300
bossbar set caoatrevido:boss color purple
bossbar set caoatrevido:boss style progress
bossbar set caoatrevido:boss players @a
playsound minecraft:entity.warden.roar master @a ~ ~ ~ 1 0.7
tellraw @a {"text":"⚔ O CÃO ATREVIDO SUPREMO DESPERTOU!","color":"dark_red","bold":true}
function caoatrevido:bosses/phase1
