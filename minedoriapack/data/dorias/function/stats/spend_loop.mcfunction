# Spends points one at a time until dorias.count is used up, the stat is maxed
# or the player runs out of points
scoreboard players set @s dorias.added 0
execute store result score @s dorias.added run function dorias:stats/dispatch
execute if score @s dorias.added matches ..0 run return 0
scoreboard players remove @s dorias.count 1
execute if score @s dorias.count matches 1.. if score @s stats.points matches 1.. run function dorias:stats/spend_loop
