title @s actionbar {"text":"No stat points left: buy more with XP levels","color":"red"}
playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.8
tellraw @s ["",{"text":"You have no stat points. ","color":"red"},{"text":"[Buy 1 with XP]","color":"green","bold":true,"click_event":{"action":"run_command","command":"trigger stats.lvlcost set 1"}}]
