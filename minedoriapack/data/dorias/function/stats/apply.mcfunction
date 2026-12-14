# Macro: rebuild one modifier. Arguments: stat, attr, op, scale
# Modifier value = points in the stat x scale. A stat with 0 points has no modifier.
$data modify storage dorias:tmp mod set value {stat:"$(stat)",attr:"$(attr)",op:"$(op)"}
$execute store result storage dorias:tmp mod.value double $(scale) run scoreboard players get @s dorias.$(stat)
$attribute @s minecraft:$(attr) modifier remove dorias:$(stat)
$execute if score @s dorias.$(stat) matches 1.. run function dorias:stats/modifier_add with storage dorias:tmp mod
