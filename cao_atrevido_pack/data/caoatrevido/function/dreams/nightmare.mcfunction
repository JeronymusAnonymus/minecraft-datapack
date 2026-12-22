effect give @s minecraft:darkness 8 0 true
effect give @s minecraft:slowness 8 0 true
particle minecraft:smoke ~ ~1 ~ 1 1 1 0.05 25
playsound minecraft:entity.warden.heartbeat master @s ~ ~ ~ 0.7 0.8
tellraw @s {"text":"Um pesadelo! Algo observa-te na escuridão...","color":"dark_red"}
