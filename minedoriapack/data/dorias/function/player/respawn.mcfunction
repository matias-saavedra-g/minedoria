# A player died and is alive again: restore the modifiers and fill the bigger health bar
scoreboard players set @s dorias.deaths 0
function dorias:stats/apply_all
execute if score @s dorias.hp matches 1.. run effect give @s minecraft:instant_health 1 4 true
