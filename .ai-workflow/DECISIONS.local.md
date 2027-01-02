# Decisions (append-only; newest first)
Lesson export: on

## Active decisions
- 2027-01-02: Skipped quests: every generated step checks the log (`may_skip`), so what belongs to a skipped quest is skipped; turn-in and next quest are separate steps for it.
- 2026-12-31: Capitals are part of the zone beside them: no city guides; their quests keep parts of their own level in that zone's guides.
- 2026-12-30: FGA AuctionMaster is now FGA Market: folder `fga-market`, saved settings `FGAMarketDB`; `/fga` stays.
- 2026-12-30: Confidence in TSM's price: high, medium or low, from how often the recorder's daily prices reached such a price; only shown, never acted on.
- 2026-12-30: Better Price Tracker is the source of truth: prices and sales only from it; TSM only says in tooltips whether it agrees; AuctionMaster isn't used.
- 2026-12-30: Level checks in zone guides: no quest is offered before the guide has asked for its level, even when the walk gets longer.
- 2026-12-30: Start level of a zone guide: where a quarter of its quests can be done, mobs included; a guide one level off keeps its name.
- 2026-12-30: Order in dungeon guides: chains and pick-ups, then outside objectives, then inside, even when the walk gets longer.
- 2026-12-28: Gray quests in zone guides: skipped by RestedXP's `.maxlevel` at the level each quest turns gray, only talking ones stay; dungeon guides skip no gray quests.
- 2026-12-28: Keys and summoning items: what comes from outside is a step before the dungeon; what is found inside shows beside the bosses and never blocks (`scripts/dungeon_items.py`).
- 2026-12-28: Dungeon steps in kill order: one step per boss after Atlas's map numbers (`scripts/kill_order.py`); never use DungeonNav's data, its licence forbids it.
- 2026-12-27: Places in percentages: the addon has them as the .txt guides do, zone and percent; no conversion to world coordinates.
- 2026-12-27: No dungeon prerequisite guides: one guide per dungeon, FGA Dungeon Quests.
- 2026-12-27: Zone guides in five-level parts: cut at the same levels for all zones (1-5, 6-10...), each quest whole in one part.
- 2026-12-26: Generated quest guides: zone and dungeon guides are computed by our generator from QuestieDB facts, read as text; never hand-edited, the database never committed.
- 2026-12-23: Material timing in the guides: static weekday advice per profession from real data, pointing to FGA Market's "Vs. usual price" tooltip for the live answer.
<!-- One line per decision still in force: <YYYY-MM-DD>: <title>: <the choice in a few words>. Sessions start by
reading only this list and the line above; keep it current as entries are added or superseded. -->
- 2026-12-28: Guide addon renamed: folder and `.toc` `fga-guides`, title FGA Guides; one addon for all guides; RestedXP groups FGA Zone Leveling, FGA Dungeon Quests, FGA Professions (1.14.8).
- 2026-11-28: Starter-zone chaining via `#next`: split 1–75 Fishing into 4 zone guides per faction chaining into a single 75–300 guide per faction.

## 2027-01-02: What belongs to a skipped quest is skipped
- **Status:** Active
- **Decision:** the generator treats every quest as one the player may not have (`may_skip`, `09e992f`, 1.24.0): `.complete -ID`, `.turnin -ID`, `.isOnQuest` on objectives, `.isQuestTurnedIn` on what follows. A turn-in and the next quest from the same person are two steps, as RestedXP skips whole steps.
- **Why:** the user: "if i skip a quest i want it to auto skip the killing of the quest i skipped".
- **Rejected:** dropping skipped quests from the lists before a dungeon (the user wants all quests before going in); splitting objectives done in one go (longer walks).

## 2026-12-31: Capitals are part of the zone beside them
- **Status:** Active
- **Decision:** `zone_plan` moves the quests of each capital to its neighbour (Stormwind to Elwynn Forest, Ironforge to Dun Morogh, Darnassus to Teldrassil, Orgrimmar to Durotar, Thunder Bluff to Mulgore, Undercity to Tirisfal Glades). High ones get a part at their level there, such as 26-35 Elwynn Forest. A guide only goes on to a part that is mostly in a capital from another such part (`in_the_city`) (`728a267`, 1.22.0). In 1-5 guides the capital's quests come last, and quests for some races only don't count for a guide's start level (`c10793d`).
- **Why:** the user: "lets roll the city quests into the zone".
- **Rejected:** dropping high-level city quests, or putting them in the starting parts, where nobody can do them.

## 2026-12-30: FGA AuctionMaster renamed to FGA Market
- **Status:** Active
- **Decision:** folder, `.toc`, title, globals and test file renamed (`90d8806` to FGA Auction, then `f64386a` to FGA Market); entries below keep the old name.
- **Why:** the user: "change it to fga-auction", then "fga  market"; it no longer uses the AuctionMaster addon.

## 2026-12-30: Confidence in TSM's price
- **Status:** Active
- **Decision:** `Second.ListPrice` is what TSM would list at (the Auctioning operation's min, normal and max around the lowest listing; else `DBMarket`). `Advice.Confidence` looks up how often such a price was reached within a week (table `REACHED`, measured on 5,980 items of us111, 2026-12-30): from 84% high, from 64% medium; under 40% of the days medium at most; low when well under its usual price, under what a vendor pays, or never had in 30 days (`REACHED` has a row for that); slow sellers one level lower. For items in the bags: tooltip and a "TSM price" column on When to sell.
- **Why:** the user: "when TSM recommends prices for items in inventory do a confidence level based on better price tracker".
- **Rejected:** a percentage (more exact than the data is); letting it change the advice.

## 2026-12-30: Better Price Tracker is the source of truth
- **Status:** Active
- **Decision:** `Data.lua` reads `Darnast_BPTData` (hourly prices, daily prices, sales); all advice comes from it. `Second.lua` asks TSM (`DBMinBuyout`, `DBMarket`) and the tooltip's last line says whether TSM agrees with the advice and, within 15%, the price. A good seller: at least the minimum sold a day and at most 3 days of sales listed (`SUPPLY_DAYS`, in place of AuctionMaster's share of listings sold); needs 6 hours of recorded sales.
- **Why:** the user: "the source of truth will be the better price tracker", then "actually get rid of auctionmaster i will reinstall TSM".
- **Rejected:** AuctionMaster as backup and second opinion (built the same day, taken out before it was committed); mixing sources within an item.

## 2026-12-30: Level checks in zone guides
- **Status:** Active
- **Decision:** `Guide._stages` starts a new band as soon as a quest asks for more than the level last asked for; before, up to two levels more were let through.
- **Why:** RestedXP stops at an accept the player is too low for. Zone guides: 260 -> 396 checks, about 10% more walking.
- **Rejected:** the old allowance only after the first check (41 guides still asked too early).

## 2026-12-30: Start level of a zone guide
- **Status:** Active
- **Decision:** `split_levels` names a part after the level where a quarter of its quests can be done, with mobs at most 2 levels higher (`BEARABLE`), if that is 2 levels or more above its lowest quest. The parts themselves are still cut at 5, 10, 15...
- **Why:** the user: "how is this a level 6-10 or 7-10 guide when the quests start at level 9", "also check the levels in which you are killing the mobs required".
- **Rejected:** renaming guides that are one level off too (87 more, before mobs were counted): RestedXP remembers progress by name.

## 2026-12-30: Order in dungeon guides
- **Status:** Active
- **Decision:** `Guide._chains_first`: before the first visit all prerequisites and pick-ups come first, then what the dungeon's own quests ask for outside, then the dungeon; other dungeons a quest has a part in come after it.
- **Why:** the user: "obviously prio pre chain quests > outside quests > inside quests".
- **Rejected:** leaving it to the shortest route, which did outside objectives early or after the visit.

## 2026-12-28: Guide addon renamed
- **Status:** Active
- **Decision:** `RXPGuides_ForeverProfessions/` is now `fga-guides/` (folder and `.toc`), title FGA Guides; still one addon with all guides
- **Why:** the user: "rename the guide questing addon to something better", "rename the .toc and everything to the new naming", "fga = forever guide assistance / name = fga-guides"; it holds far more than professions, and matches `fga-auctionmaster`. RestedXP doesn't look at the folder's name
- **Changed the same day:** the groups in RestedXP's menu are renamed too (`dc618e2`, 1.14.8), first left as they were; the user: "lets make it FGA Dungeon Quest / FGA etc etc"

## 2026-12-28: Gray quests in zone guides
- **Status:** Active
- **Decision:** the generator computes the last level each quest is green at (`last_green`, Classic's formula) and writes `.maxlevel` on its accept and objective steps (`788675c`, 1.14.0). Turn-ins are `.turnin -ID,1`, so a finished quest is still handed in. What follows such a quest has `.isQuestTurnedIn`. Objectives with different last levels share a step while all are green and have steps of their own after.
- **Why:** the user: "if the quests are gray then to auto skip it", easy being "just talking to npc for the xp and no killing of mobs".
- **Rejected:** `#maxlevel` (only read when a guide is loaded, not on leveling up); keeping a gray quest because a green one follows it (the user's words say skip).

## 2026-12-28: Keys and summoning items
- **Status:** Active
- **Decision:** a hand-kept table, `scripts/dungeon_items.py`, tells what each dungeon needs that no quest objective says (`39981ec`, 1.13.0). Outside items are steps before going in; inside ones `#completewith` steps up to the first stop that needs them.
- **Why:** the user: "shouldnt be a prerequisite for entering but something to add along the way". QuestieDB lists items and droppers but not what they open.

## 2026-12-28: Dungeon steps in kill order
- **Status:** Active
- **Decision:** `scripts/kill_order.py` holds each dungeon's stops in order; the generator writes one step per boss, with what has no fixed spot in a `#completewith` step beside them and once more at the end. Objectives inside are `.complete -ID,n`, which RestedXP skips without the quest (`53cfa8d`, 1.12.0).
- **Why:** the user, about one step with nine kills in Zul'Farrak: "need steps in kill order". QuestieDB has no positions inside dungeons.
- **Sources:** Atlas (GPL) for the order; ForeverDungeonJournal for Blackmaw Hold and The Shaper's Terrace, which Atlas lacks; the places of some objects beside a boss are the lead's own knowledge.
- **Rejected:** DungeonNav's routes: "All rights reserved", no use of its data in other projects without permission.

## 2026-12-27: Places in percentages
- **Status:** Active
- **Decision:** the addon's places are a zone and percentages, as in the .txt guides (`c547e4a`, 1.9.3). `to_world` and its tests are gone; a test now asks for percentages.
- **Why:** the user: "go back to percentages then", after hearing that the coordinates were computed from the same percentages. The format was not why the arrow was missing (the continent was).
- **Rejected:** world coordinates, below.

## 2026-12-27: Coordinates where possible
- **Status:** Superseded by 2026-12-27: Places in percentages
- **Decision:** `to_world` in `scripts/travel.py` writes places on Kalimdor and the Eastern Kingdoms as map/continent and world yards when the addon is built. Mount Hyjal, Zephras Isle, Darkspear Islands, Riverglades and Shen'dralas keep percentages.
- **Why:** the user: "use coordinates whenever possible, otherwise use the percentages or whatever you have if that is the most accurate way". For the new zones neither RestedXP, Questie nor QuestieDB holds the map edges needed to convert; Questie asks the game for them (`C_Map.GetWorldPosFromMapPos`), and RestedXP's own guides use percentages for Zephras Isle (1,981 of 2,058). The game converts a percentage itself, so it is the more accurate one there.
- **Change it when:** a source gives the edges of a new zone.

## 2026-12-27: No dungeon prerequisite guides
- **Decision:** only FGA Dungeon Quests (then called Forever Dungeon Quests); the "stop at the door" guides are no longer generated (`55bfb61`).
- **Why:** the user: "only have Forever Dungeon Quests". Every accept, objective and turn-in was in the dungeon guide too. Replaces the request of 2026-12-26 for prerequisites-only guides.
- **Left in place:** the generator's `to_the_door` mode and its three tests, unused; removing tests needs the user's yes.
- **Removed 2027-01-01** (`73abb77`), on the user's "Remove it".

## 2026-12-27: Zone guides in five-level parts
- **Status:** Active
- **Decision:** `split_levels` in the generator cuts every zone at levels 5, 10, 15 and so on. A part with fewer than 5 quests joins its neighbour unless that is over 10 levels away. A quest is accepted, done and turned in within one part; a turn-in elsewhere that only a later part needs waits for that part.
- **Why:** the user: "westfall 9-22 is too large", "recommend and implement level ranges". Shared cuts let a player switch zones at any bracket.
- **Rejected:** slicing the finished route at its level checks (quests would start in one guide and end in another); different cuts per zone (guides wouldn't line up).

## 2026-12-26: Generated quest guides
- **Status:** Active
- **Decision:** `scripts/generate_quest_guides.py` computes one leveling guide per zone and one quest guide per dungeon, per faction, from a QuestieDB checkout that `scripts/questiedb.py` reads as text. Zone guides stay in the zone (quests from elsewhere are brought, quests ending elsewhere are carried); dungeon guides include every prerequisite and collect everything before entering. They compile into `Zones_*.lua` and `Dungeons_*.lua` in the same addon.
- **Why:** the user asked for a guide for each zone with all dungeon prerequisites and as little back and forth as possible. A computed route can be regenerated when the data changes; 136 hand-written ones could not be kept right.
- **Rejected:** copying RXPGuides' own routes (CC BY-NC-SA, and they aren't per zone); running QuestieDB's own generator (never run downloaded code); committing the database (GPLv3 data, large).

## 2026-12-23: AuctionMaster replaces TSM
- **Status:** Superseded by 2026-12-30: Better Price Tracker is the source of truth
- **Decision:** `fga-auctionmaster/` (depends on AuctionMaster) replaces `ForeverGoldAssistant/` and `PriceLogger/`, which are deleted. Its source was copied from the installed 1.0.0 addon.
- **Why:** the user: "we replaced TSM with auctionmaster", and chose to remove the TSM version when asked. AuctionMaster's data addon already holds daily prices, so no logger is needed.
- **Rejected:** keeping the old code marked as retired (it caused wrong run instructions).

## 2026-12-23: Material timing in the guides
- **Status:** Active
- **Decision:** each crafting guide's first trainer step says which weekday its materials are cheapest, or that none is, and points to AuctionMaster's "Vs. usual price" tooltip line.
- **Why:** the user asked for when to buy materials. Data of 2026-12-05 to 23 (16 US/EU houses): herbs 11% and 19% under the week around them on the two weekends; stone, bars and leather about 4% on Saturday; cloth, dust and food nothing reliable. Two weekends is thin, so the README says so.
- **Rejected:** one weekday rule for all professions (not true for half of them); pointing to FGA's "pay up to" for materials (that price is for reselling).

## 2026-11-28: Live advice lives in the Gold Assistant
- **Status:** Superseded by 2026-12-23: AuctionMaster replaces TSM
- **Decision:** Guides in `guides/**/*.txt` stay static. Each crafting guide's first trainer step has a `*Live prices:` line pointing to `/fga`. All live-price logic (strategy presets, Level up cost per skill-up, the What to do plan) lives in `ForeverGoldAssistant/`, which opens on What to do.
- **Why:** Keeps the standalone-addon decision: no coupling to RXPGuides internals, which this project can't inspect. The Level up tab ranks the recipes the player actually knows, so it needs no item IDs for the guides' prose shopping lists.
- **Rejected:** Pricing the guides' shopping lists (they name materials without item IDs; mapping them by hand risks wrong IDs); steps that call into RXPGuides at runtime.

## 2026-11-28: Standalone ForeverGoldAssistant TSM addon
- **Status:** Superseded by 2026-12-23: AuctionMaster replaces TSM
- **Decision:** Add `ForeverGoldAssistant/` (`ForeverGoldAssistant.toc`, `Data.lua`, `Core.lua`, `UI.lua`) as a standalone WoW addon in this repository that queries `TSM_API.GetCustomPriceValue` live in-game rather than parsing Windows TSM desktop app cache files offline or coupling it inside `RXPGuides_ForeverProfessions/`.
- **Why:** Works across any realm using `TradeSkillMaster_AppHelper` without external scripts or `RXPGuides` dependency, and keeps `RXPGuides_ForeverProfessions/` focused on profession guides.
- **Rejected:** Parsing internal Windows TSM cache files offline; bundling TSM UI code into `RXPGuides_ForeverProfessions/`.

## 2026-11-28: Unified RXPGuides_ForeverProfessions plugin
- **Status:** Superseded by 2026-12-28: Guide addon renamed (still one addon for all guides)
- **Decision:** Rename `RXPGuides_CookingFishing/` to `RXPGuides_ForeverProfessions/` and bundle all 40 Horde & Alliance guides (Fishing+Cooking combined, 6 crafting, 3 gathering, First Aid, standalone Cooking & Fishing, Lockpicking, Camping, and Library Books) into `Guides_Horde.lua` and `Guides_Alliance.lua` generated from `guides/**/*.txt`.
- **Why:** User requested all remaining WoW: Forever professions plus Lockpicking and Camping in one unified plugin addon.
- **Rejected:** Keeping the narrow `RXPGuides_CookingFishing` name; separate addon folder per profession.

## 2026-11-28: Standalone RXPGuides plugin addon
- **Status:** Superseded by 2026-11-28: Unified RXPGuides_ForeverProfessions plugin
- **Decision:** Package the guides as a standalone WoW addon plugin (`RXPGuides_CookingFishing/` with `.toc` listing `## Dependencies: RXPGuides` and faction-guarded `Guides_Horde.lua` / `Guides_Alliance.lua`), generated deterministically from `guides/**/*.txt` by `scripts/build_plugin.py` and sync-checked by `scripts/validate_guides.py`.
- **Why:** Survives `RXPGuides` updates (unlike `Guides/Import.lua`), eliminates manual copy-pasting, supports per-character toggle and faction-gated loading, and keeps `guides/**/*.txt` as the single source of truth.
- **Rejected:** Hand-maintained `.lua` files separate from `.txt` sources (risks drift).

## 2026-11-28: Plain-text RXP guide files
- **Status:** Superseded by 2026-11-28: Standalone RXPGuides plugin addon
- **Decision:** Deliver plain-text `.txt` RXP guide files (`guides/horde/*.txt`, `guides/alliance/*.txt`) rather than a standalone WoW addon (`.toc`/`.lua`), and document loading them via `RXPGuides/Guides/Import.lua` wrapped in `RXPGuides.RegisterGuide([[...]])`.
- **Why:** User initially selected plain-text guide files only. `RXPGuides/GuideLoader.lua` (`addon.guideImporter:ImportString`) rejects raw plain text in the in-game Import UI (it requires compressed, account-keyed strings), so `Guides/Import.lua` is the supported way to load plain-text guides.
- **Rejected:** Standalone `.toc` addon plugin (not initially requested by user); generating encoded import strings (requires account-specific encoding).

## 2026-11-28: Starter-zone chaining via `#next`
- **Status:** Active
- **Decision:** Cover both Horde and Alliance with 4 separate 1–75 Fishing starter guides per faction (including Zephras Isle on map `2521`) that chain via `#next` into `75-300 Fishing & Cooking (H)` / `(A)`.
- **Why:** Matches all starting-zone tabs in the WoW-Professions Forever guide without cluttering the 75–300 guide with multi-zone conditionals, and lets `#defaultfor` pick each race's starter automatically.
- **Rejected:** Single recommended-route-only guide (would omit Durotar, Tirisfal, Dun Morogh, Teldrassil, and Zephras Isle).

## 2026-11-28: Price history is never dropped
- **Status:** Superseded by 2026-12-23: AuctionMaster replaces TSM (the logger and its history are gone; no history file was found on this PC)
Choice: the in-game history (`ForeverGoldAssistantDB.history`, `FGA.HISTORY_VERSION`) and the PriceLogger file (`~/.fga_price_history.json`, `STATE_VERSION`) each carry a format version. Newer code upgrades older data in `RepairHistory` / `load_state`; it fills in missing fields rather than discarding. Code that finds a newer version reads only and never writes. A damaged logger file is left untouched and the run stops. The logger keeps 10 rolling backups of its file and of the addon SavedVariables. The logger file sits outside the addon and script folders; never change `DEFAULT_STATE`.
Why: the user asked that updates to either logger never delete the database, and weeks of snapshots cannot be recreated.
