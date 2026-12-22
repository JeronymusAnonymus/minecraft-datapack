execute as @a[scores={cao_quest=1}] store result score @s cao_tmp run clear @s minecraft:amethyst_shard 0
execute as @a[scores={cao_quest=1,cao_tmp=8..}] run function caoatrevido:quests/complete
execute as @a[scores={cao_quest=2,dreams=1..}] run function caoatrevido:quests/complete
execute as @a[scores={cao_quest=3,relics=3..}] run function caoatrevido:quests/complete
execute as @a[scores={cao_quest=4},advancements={caoatrevido:boss_defeated=true}] run function caoatrevido:quests/complete
