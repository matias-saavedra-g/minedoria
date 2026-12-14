# /trigger stats.addpoints set <n>: n = 1-11 spends one point on that stat,
# n = 101-111 spends up to five (fewer clicks, so no "kicked for spamming")
scoreboard players operation @s dorias.tmp = @s stats.addpoints
scoreboard players reset @s stats.addpoints
function dorias:player/scores

scoreboard players set @s dorias.count 1
execute if score @s dorias.tmp matches 101..111 run scoreboard players set @s dorias.count 5
execute if score @s dorias.tmp matches 101..111 run scoreboard players remove @s dorias.tmp 100

execute if score @s stats.points matches ..0 run return run function dorias:stats/no_points
function dorias:stats/spend_loop
function dorias:menu/show
