# /trigger stats.lvlcost [set <n>]: trade XP levels for up to n stat points (max 64 per click)
scoreboard players operation @s dorias.tmp = @s stats.lvlcost
scoreboard players reset @s stats.lvlcost
execute if score @s dorias.tmp matches 65.. run scoreboard players set @s dorias.tmp 64
execute if score #level_cost dorias.config matches ..0 run scoreboard players set #level_cost dorias.config 1
execute store result storage dorias:tmp cost.levels int -1 run scoreboard players get #level_cost dorias.config

scoreboard players set @s dorias.bought 0
function dorias:points/buy_loop
function dorias:player/scores

execute if score @s dorias.bought matches 1.. run function dorias:points/bought
execute if score @s dorias.bought matches 0 run function dorias:points/too_poor
function dorias:menu/show
