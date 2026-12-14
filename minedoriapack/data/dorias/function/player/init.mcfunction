# First time a player is seen by Minedoria 2 (runs as and at the player)
tag @s add dorias.v2
function dorias:player/scores
function dorias:player/reset_base
function dorias:stats/apply_all
scoreboard players set @s dorias.deaths 0

title @s times 10 60 20
title @s title {"text":"Minedoria","color":"gold","bold":true}
title @s subtitle {"text":"Level up your player","color":"yellow"}
playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 0.5 1.2
tellraw @s ["",{"text":"[Minedoria] ","color":"gold"},{"text":"Trade XP levels for stat points and spend them on your character. ","color":"gray"},{"text":"[Open Stats]","color":"green","bold":true,"hover_event":{"action":"show_text","value":{"text":"Or type /trigger stats.menu","color":"green"}},"click_event":{"action":"run_command","command":"trigger stats.menu"}}]
