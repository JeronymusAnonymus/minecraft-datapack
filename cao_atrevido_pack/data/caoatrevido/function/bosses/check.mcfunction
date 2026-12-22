execute if score #global cao_boss_active matches 1 unless entity @e[tag=cao_boss] run function caoatrevido:bosses/death
execute if score #global cao_boss_active matches 1 store result score #boss_hp cao_tmp run data get entity @e[tag=cao_boss,limit=1] Health 1
execute if score #global cao_boss_active matches 1 store result bossbar caoatrevido:boss value run scoreboard players get #boss_hp cao_tmp
execute if score #global cao_boss_active matches 1 if score #boss_hp cao_tmp matches ..200 if score #global cao_boss_phase matches 1 run function caoatrevido:bosses/enter_phase2
execute if score #global cao_boss_active matches 1 if score #boss_hp cao_tmp matches ..100 if score #global cao_boss_phase matches 2 run function caoatrevido:bosses/enter_phase3
