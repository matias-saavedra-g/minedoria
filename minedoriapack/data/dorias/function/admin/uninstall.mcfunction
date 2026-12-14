# /function dorias:admin/uninstall, then /datapack disable "file/<pack name>"
# Online players lose their Minedoria modifiers now. Players who are offline keep
# theirs until you run "function dorias:player/remove_modifiers" as them.
execute as @a run function dorias:player/remove_modifiers
tag @a remove dorias.v2
function dorias:admin/remove_objectives
scoreboard objectives remove stats.points
scoreboard objectives remove stats.menu
scoreboard objectives remove stats.addpoints
scoreboard objectives remove stats.lvlcost
scoreboard objectives remove stats.respec
scoreboard objectives remove dorias.config
scoreboard objectives remove dorias.tmp
scoreboard objectives remove dorias.bought
scoreboard objectives remove dorias.lvl
scoreboard objectives remove dorias.count
scoreboard objectives remove dorias.added
scoreboard objectives remove dorias.deaths
data remove storage dorias:tmp mod
data remove storage dorias:tmp cost
tellraw @s {"text":"Minedoria removed. Now disable the pack with /datapack disable, or it reinstalls on the next /reload.","color":"yellow"}
