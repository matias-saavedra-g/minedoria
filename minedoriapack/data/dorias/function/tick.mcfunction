# Runs every tick (function tag #minecraft:tick)

# New players (and players from Minedoria 1.x) get set up once
execute as @a[tag=!dorias.v2] at @s run function dorias:player/init

# Trigger handlers
execute as @a[scores={stats.menu=1..}] at @s run function dorias:menu/open
execute as @a[scores={stats.addpoints=1..}] at @s run function dorias:stats/spend
execute as @a[scores={stats.lvlcost=1..}] at @s run function dorias:points/buy
execute as @a[scores={stats.respec=1..}] at @s run function dorias:stats/respec_trigger

# Attribute modifiers are lost on death: put them back once the player respawns.
# @e[type=player] only matches living players, so this waits for the respawn.
execute as @e[type=player,scores={dorias.deaths=1..}] at @s run function dorias:player/respawn

# Triggers lock after each use (and after "trigger <x> set 0"); keep them usable
scoreboard players enable @a stats.menu
scoreboard players enable @a stats.addpoints
scoreboard players enable @a stats.lvlcost
scoreboard players enable @a stats.respec
