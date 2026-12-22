scoreboard players set #global boss_ready 1
playsound minecraft:entity.warden.roar master @a ~ ~ ~ 1 1
tellraw @a [{"text":"⚔ Boss Final desbloqueado! ","color":"red","bold":true},{"text":"Invoca-o no altar: /function caoatrevido:bosses/summon","color":"gold"}]
