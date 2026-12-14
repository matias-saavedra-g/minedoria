# Macro: spend one point on $(stat). Arguments: stat, name. Returns 1 if spent.
$execute if score @s dorias.$(stat) >= #max.$(stat) dorias.config run return run function dorias:stats/maxed {name:"$(name)"}
$scoreboard players add @s dorias.$(stat) 1
scoreboard players remove @s stats.points 1
function dorias:stats/apply_all
$title @s actionbar ["",{"text":"$(name) ","color":"aqua"},{"score":{"name":"@s","objective":"dorias.$(stat)"},"color":"white","bold":true},{"text":"/","color":"gray"},{"score":{"name":"#max.$(stat)","objective":"dorias.config"},"color":"gray"}]
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.4
return 1
