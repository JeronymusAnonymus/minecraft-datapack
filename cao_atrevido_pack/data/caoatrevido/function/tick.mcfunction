# So um contador por tick; os seletores correm no loop a cada 10 ticks (0,5s).
scoreboard players add #tick cao_timer 1
execute if score #tick cao_timer matches 10.. run function caoatrevido:internal/loop
