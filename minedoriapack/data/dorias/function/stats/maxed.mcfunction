# Macro: the stat is already at its maximum. Arguments: name. Returns 0.
$title @s actionbar {"text":"$(name) is already at its maximum","color":"red"}
playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.8
return 0
