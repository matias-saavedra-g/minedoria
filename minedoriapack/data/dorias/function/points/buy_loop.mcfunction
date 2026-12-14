# Buys one point per pass while the player has levels and wants more
execute store result score @s dorias.lvl run xp query @s levels
execute if score @s dorias.lvl < #level_cost dorias.config run return 0
function dorias:points/pay with storage dorias:tmp cost
scoreboard players add @s stats.points 1
scoreboard players add @s dorias.bought 1
scoreboard players remove @s dorias.tmp 1
execute if score @s dorias.tmp matches 1.. run function dorias:points/buy_loop
