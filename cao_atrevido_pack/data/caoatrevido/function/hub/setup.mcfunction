fill ~-2 ~-1 ~-2 ~2 ~-1 ~2 minecraft:stone_bricks
setblock ~ ~-1 ~ minecraft:amethyst_block
setblock ~2 ~ ~2 minecraft:end_rod
setblock ~-2 ~ ~2 minecraft:end_rod
setblock ~2 ~ ~-2 minecraft:end_rod
setblock ~-2 ~ ~-2 minecraft:end_rod
particle minecraft:enchant ~ ~1 ~ 1 1 1 0.1 60
tellraw @a {"text":"Altar das Relíquias criado! Fica em cima do bloco de ametista e deposita relíquias com /function caoatrevido:hub/item_drop (precisas de 3).","color":"light_purple"}
