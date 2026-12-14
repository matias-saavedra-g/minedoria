# Runs on world load and on /reload (function tag #minecraft:load)

# --- Public objectives (players use these through /trigger) ---
scoreboard objectives add stats.points dummy "Stat Points"
scoreboard objectives add stats.menu trigger
scoreboard objectives add stats.addpoints trigger
scoreboard objectives add stats.lvlcost trigger
scoreboard objectives add stats.respec trigger

# --- Internal objectives ---
scoreboard objectives add dorias.config dummy
scoreboard objectives add dorias.tmp dummy
scoreboard objectives add dorias.bought dummy
scoreboard objectives add dorias.lvl dummy
scoreboard objectives add dorias.count dummy
scoreboard objectives add dorias.added dummy
scoreboard objectives add dorias.deaths deathCount

# Per-stat objectives and default settings
function dorias:stats/setup

# --- Clean up objectives left by Minedoria 1.x (unused now) ---
function dorias:admin/remove_v1_objectives

