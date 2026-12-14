# Give every spent point back and remove all Minedoria modifiers
function dorias:player/scores
function dorias:stats/refund
function dorias:stats/apply_all
title @s actionbar {"text":"Stats reset: your points are back","color":"green"}
playsound minecraft:block.enchantment_table.use master @s ~ ~ ~ 1 1
function dorias:menu/show
