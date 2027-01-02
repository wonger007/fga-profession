# FGA Market and FGA Guides (WoW: Forever)

Two World of Warcraft: Forever addons that work on their own or together (FGA is short for Forever Guide Assistance):

- **FGA Market** (`fga-market/`): what to buy at the auction house, the most to pay, and when to sell it, from Better Price Tracker's prices, with TSM as a second opinion. Open it with `/fga`.
- **FGA Guides** (`fga-guides/`): RestedXP guides for quest leveling by zone, for every dungeon's quests, and for every profession, Lockpicking, Camping and Library Books (the last four based on [wow-professions.com/forever](https://www.wow-professions.com/forever/)). Crafting guides also say when to buy materials.

## FGA Market

### Install

1. Install and enable **Better Price Tracker** and its Windows recorder. In the recorder, choose your own auction house (region, realm type and faction), start recording, and enable the addon it makes, **Better Price Tracker - Local Data**.
2. Optional, for a second opinion: **TradeSkillMaster** (TSM) and **TradeSkillMaster_AppHelper**, kept up to date by the TSM desktop app.
3. Copy the `fga-market/` folder into your WoW `Interface/AddOns/` directory.
4. Restart WoW and type `/fga`.

**Better Price Tracker decides.** Its recorder gets new prices about every hour while it runs; the game reads them at login and after `/reload`. The price now is the average of the cheapest 15% of the units listed, and the usual price comes from its daily prices.

How many sell in a day comes from the recorder too. Nothing is called a good seller before the recorder has 6 hours of sales, so leave it running for the first 6 hours. An item with more listed than sells in 3 days isn't one either.

**TSM is a second, less accurate opinion.** It only shows beside the advice and never changes it.

### Use it

The window opens by itself at the auction house (untick **Open at the auction house** to stop that).

- **What to buy:** items cheap enough to resell, with the most to pay, how many to buy, what to sell them at and the expected profit after the auction house's 5% cut. Hover over a row for the steps. Click **Bought** to keep track of something you bought without Flip.
- **When to sell:** what to do with the items in your bags and the ones you marked as bought: sell now, sell, wait or vendor.
- **Flip** (on What to buy, at the auction house): looks up the live price and shows what it would buy, never for more than **Pay up to**. A second click buys it and notes what you paid. Stackable goods are bought together, gear and patterns one auction for each click. If the price went up in between, nothing is bought.
- **List** (on When to sell): looks up the live price and shows the price to list at and the deposit. A second click lists it, for as long as you last chose in the game's own sell window (24 hours if you never did). When the price is low it says to wait instead. Take what you bought from your mail first.
- **Flip limit:** the most Flip may spend in all. Type `5` for 5 gold or `2g 50s` and press Enter; empty is no limit. The bottom line shows what it spent so far, **Reset** starts from zero. Deposits aren't counted, and sales don't raise it.
- **Spend up to 25% per item:** how much of your gold to put into one item. Click it to change it.
- **Item tooltips** show the usual price, the price now, how many sell, the most to pay, what to sell at and the advice (buy, sell now, sell, wait or vendor). The last line says whether TSM agrees with the advice and with the price; prices within 15% of each other count as agreeing. The most to pay is for reselling at a profit. For materials you will use yourself, go by **Vs. usual price** instead.
- **Confidence in TSM's price:** for items in your bags, the tooltip and **When to sell** also show what TSM would list them at, and how far Better Price Tracker backs that: high, medium or low. It counts on how many of the last 30 days the item was at that price or more, and how far the price is above the one now. A price well under what the item is worth, or under what a vendor pays, is low too, and an item that sells slowly is one level lower. TSM's price comes from the Auctioning operation of the item's TSM group; without one, it is TSM's market value.

Flip never buys or lists by itself: the game and its rules want a click for each. The profit is an estimate from past prices, and the deposit of what doesn't sell is lost.

| Command | Does |
|---|---|
| `/fga` | Opens or closes the window |
| `/fga buy` | What to buy |
| `/fga sell` | When to sell what you have |

## When to buy crafting materials

The crafting guides give this advice at their first trainer step:

| Profession | Usually cheapest |
|---|---|
| Alchemy (herbs) | The weekend, Saturday most: 10-20% under the week's average. Dearest around Thursday |
| Blacksmithing, Engineering (stone, bars) | Saturday, by about 4% |
| Leatherworking (leather) | Saturday, by about 4% |
| Tailoring, First Aid (cloth) | No useful difference between days |
| Enchanting (dust, essences) | No reliable day |
| Cooking (fish, meat) | No reliable day |

The price itself matters more than the day. Hover over a material: **Vs. usual price** says how far under or over its usual price it is. Lower: buy. Higher: wait if you can.

**Where this comes from:** the daily prices of common materials at 16 US and EU auction houses, from FGA Market's earlier price source (AuctionMaster), 5 to 23 December 2026, each day compared with the week around it. That covers only two weekends, so treat it as a hint and check it again once there is more data. A day there runs from 22:00 to 22:00 UTC, so "Saturday" starts on Friday evening.

## FGA Guides

### Install

1. Make sure [RestedXP Guides (`RXPGuides`)](https://github.com/RestedXP/RXPGuides) is installed in `Interface/AddOns/RXPGuides/`.
2. Copy (or symlink) the `fga-guides/` folder into your WoW `Interface/AddOns/` directory:
   ```text
   Interface/AddOns/fga-guides/
     fga-guides.toc
     Guides_Horde.lua
     Guides_Alliance.lua
     Zones_Horde.lua
     Zones_Alliance.lua
     Dungeons_Horde.lua
     Dungeons_Alliance.lua
   ```
3. Restart WoW (or run `/reload` if the folder already existed), ensure **FGA Guides** is enabled in AddOns, and open **FGA Zone Leveling**, **FGA Dungeon Quests** or **FGA Professions** in the RestedXP guide menu (under **Available Guides**).

### Zone leveling and dungeon quests

- **FGA Zone Leveling** covers each zone where your faction has at least five quests, in guides of about five levels: Westfall is 9-10, 11-15 and 16-20. The quests of a capital are in the guides of the zone beside it, whatever their level: Stormwind City's in Elwynn Forest (up to 38-45), Ironforge's in Dun Morogh, Darnassus's in Teldrassil, Orgrimmar's in Durotar, Thunder Bluff's in Mulgore and Undercity's in Tirisfal Glades. All zones are cut at the same levels, so at level 11 you can take any 11-15 guide, and the menu groups them that way. Each quest is in one guide only. Levels with few quests are joined, so a guide can span more. A guide starts at the level where you can do about a quarter of its quests, counting how strong the mobs are. Where mobs are four levels or more above you, the step says their level. The few quests far above a guide's levels come last and are skipped until you have the level. Each guide picks up quests together, does objectives that are close together in one go, and turns in together. Higher-level quests wait behind a level check instead of sending you out too early.
- **FGA Dungeon Quests** has one guide per dungeon with all its quests and every quest you must do first, wherever it starts. The order is always the same: first every prerequisite chain and pick-up, then what the quests ask for outside the instance, then the dungeon itself. So you only go back when a quest is unlocked by finishing another one. Where neither a chain nor the way decides the order, quests are picked up by the level they ask for, lowest first. A quest with parts in several dungeons, such as The Test of Righteousness, is in the guide of each. After the last pick-up, a step lists every quest you should have by then, those you hand in before going inside too, so that one run is enough unless a quest forces another. It also says what is next outside, and is left out when nothing is. Right before each visit, a "Ready to enter" step lists the quests you need: RestedXP ticks off each one in your log, and the guide goes on once all are there and you tick "Ready to enter". Quests you only get inside are named there too. In the zone guides, a note marks each quest that a dungeon needs.

A zone guide stays in its zone where it can: its first step lists quests to bring from elsewhere, and quests that end elsewhere say who takes them. You turn those in when you get there. Quests that follow one from an earlier guide of the zone you haven't done are skipped; a note names that guide.

Skip a quest in a zone or dungeon guide, and all that belongs to it is skipped too: its kills and other objectives, its turn-in, and the quests that only open after it. A step that does two quests at once stays for the one you have, and still names the other. In a dungeon guide, the steps that list the quests to have before you go in still name a skipped one; click past it there.

Zone guides skip quests that are gray to you: you aren't sent to pick them up, and one you already have is skipped until it is finished. It goes by your level at that moment, so also when you level up halfway through. Quests that are only talking to people, or bringing something from one to the other, stay. RestedXP may still accept a gray quest by itself when it is offered right as you turn in the one before; its steps are skipped, so you can abandon it. What follows a skipped quest is skipped with it, even if it isn't gray itself, because you can't take it. A finished quest is always turned in. This works through RestedXP's own setting **Skip overleveled steps**, which is on by default. When a quest turns gray is calculated with Classic's formula; from about level 49 that may be up to two levels late. Dungeon guides skip no gray quests, since a dungeon needs its quests whatever your level.

Not included: class, profession, reputation, repeatable and battleground quests, raids, the level 60 class set chain (RestedXP has its own guides for it), the rewards for ten and more library books (see the library book guides), and quests nobody has recorded in WoW: Forever yet. Class quests that need a dungeon are in that dungeon's guide. Deadwind Pass and Darkspear Islands have no quests left after that, so they have no guide.

Inside a dungeon there is one step per boss, in the order a group comes past them (`scripts/kill_order.py`, after the numbers on Atlas's maps, or the ForeverDungeonJournal addon where Atlas has no map). What drops from many enemies, or lies around, is in a step beside those ("Along the way in Zul'Farrak"), and once more at the end for what is still missing. An objective is skipped when you don't have its quest.

What a dungeon asks for without a quest telling so is in `scripts/dungeon_items.py`. Items from outside come before you go in, such as the Mallet of Zul'Farrak. Keys and summoning items from inside show beside the bosses ("On the way in Blackrock Depths"), from where you find them to the first door or boss that needs them; a key that only helps on later runs shows once. Items are skipped when you have them.

Steps say how many of something you need ("Bring 10 Rough Dynamite"), as far as the quest's text tells. Without a number it is one, or the text doesn't say; the quest log always has the real count. What a quest needs without counting it, such as gold, is noted where you accept it ("you also need 15 gold"). Dungeon guides list what to bring from the auction house in their first step.

Where a quest's own text names a cave, mine, building or landmark, the step starts with it ("In the Jangolode Mine: Kill 4 Kobold Digger"), as the arrow can't show that a spot is inside something. A step without one is not always in the open: the quest's text may simply not say. Quest givers get the same: the town, and the inn, tower or cellar where that is known ("Talk to Alba Fairmoon in Sentinel Hill, in the inn"). "In or next to the inn" means the spot is close to the innkeeper, but not known to be inside. Floors come from quests, public guides and, for the people of Classic, their height in the CMaNGOS database. For people new in WoW: Forever nobody has published heights, so without a floor in the text they may still be up or down.

RestedXP shows no arrow to a place on the other continent, or while you are inside a dungeon. Where the next step may be across the sea, a travel step points to the nearest boat or zeppelin instead. It stays for all the steps over there, so also when you open a guide again halfway, and goes away once you are there. The first step of every guide names its zone ("Start in: Westfall"), and so does each step that goes on in another zone ("Next stop: Duskwood"). `scripts/travel.py` adds all this to every guide when the addon is built, so it isn't in the `.txt` files. Where a step names the next zone, it also names the nearest flight point, with its zone (`Camp Mojache, Feralas`). That is the nearest in a straight line within the zone, or in a neighboring zone with a road in; the guides don't know which flight points your character has. For Zephras Isle, the Darkspear Islands and Shen'dralas none is known yet.

**Known issue:** inside Shadowfang Keep, some classes still see a travel step telling them to take a boat or zeppelin to the Eastern Kingdoms, where they already are. Ignore it, or tick "I'm in the Eastern Kingdoms" to clear it. It shows for paladins, rogues and warlocks in the Alliance's Shadowfang Keep guide, and for Undead paladins and warlocks in the Horde's Blackfathom Deeps guide, which also goes there.

The routes are calculated, not played through. A spot or an objective can be off, most likely in the new zones.

### Included profession guides (42 total: 21 Horde, 21 Alliance)

Their plain-text source files live directly under `guides/horde/` and `guides/alliance/` and compile into `fga-guides/Guides_Horde.lua` and `Guides_Alliance.lua` (faction-guarded so each character only loads its own faction).

- **Fishing & Cooking (1–300 combined):**
  - 4 starter 1–75 Fishing guides per faction (Horde: Mulgore, Durotar, Tirisfal Glades, Zephras Isle; Alliance: Elwynn Forest, Dun Morogh, Teldrassil, Zephras Isle on map `2521`) chaining via `#next` into `75-300 Fishing & Cooking (H)` / `(A)`.
- **Primary Crafting (1–300, Horde & Alliance):**
  - Alchemy, Blacksmithing, Enchanting, Engineering, Leatherworking, Tailoring.
- **Primary Gathering (1–300, Horde & Alliance):**
  - Herbalism, Mining (including Smelting 1–175 shortcut), Skinning.
- **Secondary Professions (1–300, Horde & Alliance):**
  - First Aid, Cooking (standalone), Fishing (standalone).
- **Class & Forever Extras (Horde & Alliance):**
  - Lockpicking (1–300, `<< Horde Rogue` / `<< Alliance Rogue`).
  - Camping & Campfire Kits (Basic/Journeyman/Expert Campfire Kits + Tier 1–3 camp items & crafting station blueprints).
  - Cozy Sleeping Bag, with its own entry under **FGA Professions** (from level 14: the six-quest chain in order, with the way between the zones).
  - Library Book Locator (all 40 books across Kalimdor & Eastern Kingdoms, leaving out second copies such as the Loch Modan copy of *Rumi of Gnomeregan*, routed geographically to Owen Thadd in Undercity or Garion Wendell in Stormwind City).

### Updating When Game or Addon Versions Change

#### 1. When WoW: Forever / Classic releases a new patch
If WoW flags the addon as **Out of Date** after a client update:
1. Find the current client interface number in-game by running:
   ```text
   /run print((select(4, GetBuildInfo())))
   ```
   *(Or check the `## Interface:` line at the top of `Interface/AddOns/RXPGuides/RXPGuides.toc` after updating `RXPGuides`.)*
2. Update `## Interface:` (and `## Interface-Classic:` if applicable) in `fga-guides/fga-guides.toc`:
   ```ini
   ## Interface: 11509, 16001
   ## Interface-Classic: 11509
   ```
   Replace or append the new 5-digit interface number, and bump `## Version:`.
3. Do the same in `fga-market/fga-market.toc`, which has only an `## Interface:` line.
4. Re-copy both addon folders into `Interface/AddOns/` (not needed if symlinked) and restart WoW.

#### 2. When `RXPGuides` updates
Because FGA Guides is an addon of its own (`## Dependencies: RXPGuides`), updating `RXPGuides` will **not** overwrite it. If a major `RXPGuides` update renames a guide tag or directive:
1. Check `GuideLoader.lua` and `functions.lua` in `RestedXP/RXPGuides`.
2. Update the affected `.txt` files in `guides/`.
3. Rebuild and validate (see below).

#### 3. When editing guide steps or routes
1. Edit the source `.txt` files under `guides/horde/` or `guides/alliance/` (never edit the generated `.lua` files directly).
2. Increment `#version <N>` in any modified guide header so `RXPGuides` prefers the updated version over any cached guide data.
3. Rebuild the addon's Lua files and run the validator:
   ```bash
   python3 scripts/build_plugin.py
   python3 scripts/validate_guides.py
   ```
4. Copy the updated `fga-guides/` folder to `Interface/AddOns/` (or `/reload` if symlinked).

#### 4. When quest data changes
The files in `guides/*/zones/` and `guides/*/dungeons/` are generated: don't edit them by hand. Quest facts (IDs, places, prerequisites) come from [QuestieDB](https://github.com/Questie/QuestieDB), which is read as text and not copied into this repository.
1. Get or update a QuestieDB checkout outside this repository.
2. Raise `VERSION` in `scripts/generate_quest_guides.py`, which becomes `#version` in every generated guide.
3. Generate (about a minute), then rebuild and validate. The generator ends with an error if a quest gives an item to use and no step has it, or if a quest's text no longer names the place written for it in `scripts/quest_places.py`:
   ```bash
   python3 scripts/generate_quest_guides.py --questiedb /path/to/QuestieDB
   python3 scripts/build_plugin.py
   python3 scripts/validate_guides.py
   ```

## Development

Validates every `.txt` guide file (headers, the order of accepting, doing and turning in quests, `#next` chaining, zones/coordinates, autocompleting objectives, IDs, skills, color codes), that escorts come right after accepting them, that no dungeon guide goes into its dungeon or the caves before it more often than needed (the limits are `RUNS` and `CAVES` in the script), that items to use go with the right objective, checks `fga-guides.toc` and `fga-market.toc`, verifies the generated `.lua` files match `guides/`, and runs `luac -p` on every addon `.lua` file. It prefers `luac5.1`, since WoW runs Lua 5.1; with a newer `luac` the output says so, because newer syntax would pass there and still fail in game:

```bash
python3 scripts/validate_guides.py
```

Tests of FGA Market's advice, Flip and window, outside the game with stand-ins for WoW's functions (any Lua from 5.1 on):

```bash
lua tests/test_fga_market.lua
```

Tests of the route generator with a small made-up set of quests:

```bash
python3 tests/test_generate_quest_guides.py
```
