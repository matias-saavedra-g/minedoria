# /trigger stats.respec: 1 asks for confirmation, 2 resets
scoreboard players operation @s dorias.tmp = @s stats.respec
scoreboard players reset @s stats.respec
execute if score @s dorias.tmp matches 2 run return run function dorias:stats/respec
tellraw @s ["",{"text":"Reset all your stats? ","color":"red"},{"text":"Every spent point comes back to you. ","color":"gray"},{"text":"[Confirm]","color":"red","bold":true,"hover_event":{"action":"show_text","value":{"text":"Reset my stats","color":"red"}},"click_event":{"action":"run_command","command":"trigger stats.respec set 2"}},{"text":" "},{"text":"[Cancel]","color":"gray","click_event":{"action":"run_command","command":"trigger stats.menu"}}]
