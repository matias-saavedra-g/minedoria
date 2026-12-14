# Minedoria Datapack <!-- omit in toc -->

- [Overview](#overview)
- [Installation](#installation)
- [How to play](#how-to-play)
- [Stats](#stats)
- [Server settings](#server-settings)
- [Commands reference](#commands-reference)
- [Uninstalling](#uninstalling)
- [Development](#development)
- [Changes from 1.x](#changes-from-1x)

## Overview
Minedoria is a Minecraft: Java Edition datapack that adds an RPG-like stat system. Players trade experience levels for stat points and spend them on eleven attributes (strength, speed, health, armor and more) from a clickable chat menu. There are no mods and no resource pack, and it works in single player and on servers.

**Supported versions:** Java Edition 26.3 and 26.4 (data pack formats 121 to 129). Both were tested on the official server jars.

## Installation
1. Download `minedoria.zip` from the [latest release](https://github.com/matias-saavedra-g/minedoria/releases/latest), or build the pack yourself with `python3 tools/build.py --zip` (it writes `dist/minedoria.zip`).
2. Put the `minedoriapack` folder or the zip in your world's `datapacks` folder:
   - Single player: *Edit world → Open world folder → datapacks*, or pick it in *Create New World → Data Packs*.
   - Server: `world/datapacks/`.
3. Run `/reload` or restart the world. Check it with `/datapack list`: `file/minedoria…` must be among the enabled packs.

On a player's first join after installation, a welcome title appears with an **[Open Stats]** button.

## How to play
- Open the menu with **`/trigger stats.menu`**, or by clicking **[Open Stats]** in the welcome message.
- **[Buy 1] / [Buy 5]**: turn experience levels into stat points. One point costs 10 levels by default.
- **[+]** spends one point on a stat, and **[+5]** spends up to five at once. The value shown is `points/max`. Hover over a stat's name to see what each point does.
- **[Reset Stats]** gives back every spent point, after you confirm.
- Your stats stay with you when you die and respawn, and when you log out and back in.

Click at a normal pace. The game kicks players who send commands very fast ("Kicked for spamming"), which is why the bulk **[+5]** and **[Buy 5]** buttons exist.

## Stats
Each stat adds a named attribute modifier (`dorias:<stat>`) on top of the vanilla value. It never overwrites the vanilla base, so armor, enchantments, effects and other datapacks still stack normally.

| Trigger value | Stat | Attribute | Each point | Default max |
|---|---|---|---|---|
| 1 | Strength | `attack_damage` | +0.5 attack damage | 10 |
| 2 | Speed | `movement_speed` | +5% movement speed | 6 |
| 3 | Health | `max_health` | +1 heart (2 health) | 10 |
| 4 | Armor | `armor` | +1 armor point | 10 |
| 5 | Knockback | `attack_knockback` | +0.25 attack knockback | 4 |
| 6 | Toughness | `armor_toughness` | +0.5 armor toughness | 8 |
| 7 | Attack Speed | `attack_speed` | +5% attack speed | 10 |
| 8 | Luck | `luck` | +0.5 luck | 10 |
| 9 | Jump | `jump_strength` | +0.03 jump strength | 5 |
| 10 | Mining Speed | `block_break_speed` | +10% block breaking speed | 10 |
| 11 | Fall Resistance | `safe_fall_distance` | +1 block of fall without damage | 5 |

With every stat at its default maximum, a character uses 88 points.

## Server settings
Settings are scores on the fake players of the `dorias.config` objective. They survive `/reload` and restarts, and need operator permissions to change:

```mcfunction
# XP levels per stat point (default 10)
/scoreboard players set #level_cost dorias.config 30

# Maximum points for a stat: #max.<str|spd|hp|armor|kb|tough|atkspd|luck|jump|mining|fall>
/scoreboard players set #max.hp dorias.config 20

# Give or take points from a player
/scoreboard players add <player> stats.points 5
```

Every click shows a vanilla "Triggered [stats.…]" line in chat. To hide command feedback for everyone, run `/gamerule send_command_feedback false`.

## Commands reference
Players need no operator permissions for these:

| Command | Effect |
|---|---|
| `/trigger stats.menu` | Show the menu |
| `/trigger stats.lvlcost set <n>` | Buy up to `n` points with levels (64 at most per use) |
| `/trigger stats.addpoints set <1-11>` | Spend one point on a stat (see the table) |
| `/trigger stats.addpoints set <101-111>` | Spend up to five points on a stat |
| `/trigger stats.respec` | Ask to reset stats; `set 2` confirms |

## Uninstalling
1. Run `/function dorias:admin/uninstall`. It removes the modifiers from every online player and deletes the pack's scoreboards.
2. Run `/datapack disable "file/<pack name>"` (as shown by `/datapack list`) and remove the pack from `datapacks`.

Players who were offline during step 1 keep their modifiers. Run `/execute as <player> run function dorias:player/remove_modifiers` for each of them while the pack is still enabled.

## Development
- `minedoriapack/` is the pack itself. `data/dorias/function/tick.mcfunction` handles the triggers, first joins and respawns. `load.mcfunction` creates the scoreboards and default settings.
- `tools/build.py` holds the stat table and generates the repetitive functions (`menu/show`, `stats/apply_all`, `stats/dispatch`, `stats/setup` and more). To rebalance a stat or add a new one, edit `STATS` and run `python3 tools/build.py`. Don't edit the generated files by hand; each one starts with a "Generated by" line.
- Text components use the current format: `click_event` with `command`, and `hover_event` with `value`. The old `clickEvent` and `hoverEvent` keys are silently ignored since 1.21.5.
- Releases are automatic: `.github/workflows/release.yml` runs on every push to `main` that changes `minedoriapack/` or `tools/`, and can also be started by hand from the Actions tab (choose a patch, minor or major bump). It builds the zip, checks that the generated functions are committed, creates the next `vX.Y.Z` tag (starting at `v2.0.0`) and publishes a release with `minedoria.zip` and generated notes.
- `pack.mcmeta` uses `min_format` and `max_format`. If you test a newer game version, raise `max_format` to that version's data pack format.

## Changes from 1.x
Version 1.x never worked as intended. Version 2 fixes these problems:
- Player scores were set up in the load function, which runs as the server and not as a player. Players were never initialized, so the attribute step set movement speed, max health and the other stats to 0.
- The menu used `clickEvent`/`hoverEvent`, which current versions ignore, so the buttons did nothing.
- `pack.mcmeta` declared only `pack_format: 48` (1.21.0–1.21.1), so 26.x lists the pack as made for an older version. 1.21.0–1.21.1 still used `generic.`-prefixed attribute ids, so the attribute commands didn't match that version either.
- Buying a point always also printed "not enough levels", because the check ran after the levels were taken.

When a player from 1.x joins for the first time with version 2, the pack resets their attribute base values to vanilla and keeps their unspent `stats.points`. It also deletes the old, unused 1.x scoreboards.
