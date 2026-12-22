scoreboard players set #tick cao_timer 0
scoreboard players add #loop cao_timer 1
function caoatrevido:sleep/detect
execute as @a unless score @s cao_joined matches 1.. run function caoatrevido:player/first_join
execute as @a if score @s cao_deaths > @s cao_deaths_seen run function caoatrevido:player/death
execute as @a[tag=cao_dead,scores={cao_health=1..}] run function caoatrevido:player/respawn
execute as @a[scores={sleeping=1}] run function caoatrevido:sleep/timer
function caoatrevido:hub/altar_check
function caoatrevido:quests/check
function caoatrevido:bosses/check
execute store result score #mod cao_tmp run scoreboard players get #loop cao_timer
scoreboard players operation #mod cao_tmp %= 4 cao_const
execute if score #mod cao_tmp matches 0 run function caoatrevido:world/effects
