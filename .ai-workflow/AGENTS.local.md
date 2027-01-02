# fga-profession (my notes)

## Overview
- **Purpose:** two WoW: Forever addons: **FGA Market** (`fga-market/`, `/fga`: what to buy, the most to pay, when to sell, from Better Price Tracker's prices, with TSM as a second opinion in tooltips) and **FGA Guides** (`fga-guides/`: 42 hand-written RestedXP guides, 21 per faction, for all professions, Lockpicking, Camping and Library Books, plus 283 generated ones: quest leveling per zone in five-level parts, a capital's quests in the zone beside it, and quests per dungeon).
- **Structure:** `fga-market/` (`Data.lua` reads the Better Price Tracker recorder's global `Darnast_BPTData`, `Second.lua` asks TSM's API, `Advice.lua` the rules, `Flip.lua` buying and listing, one click at a time, `UI.lua` the window, tooltips and slash command), `guides/horde/` and `guides/alliance/` (plain-text sources of truth; their `zones/` and `dungeons/` are generated), `fga-guides/` (`.toc` + generated `Guides_*.lua`, `Zones_*.lua`, `Dungeons_*.lua`), `scripts/generate_quest_guides.py` (routes) and `scripts/questiedb.py` (reads QuestieDB as text), with hand-kept facts in `scripts/quest_givers.py` (town, floor), `quest_places.py` (cave, building), `dungeon_items.py` (keys, summoning items) and `kill_order.py` (boss order), `scripts/build_plugin.py` (adds the travel steps and zone names of `scripts/travel.py`), `scripts/validate_guides.py`, `tests/`, `README.md`.
- **Retired:** the TSM version (`ForeverGoldAssistant/` and `PriceLogger/`) was removed on 2026-12-23. It also used `/fga`, which FGA Market took over on 2026-12-24 (it was `/fgam` before). The version on AuctionMaster's data ended with 1.2.0 (2026-12-30). TSM is only the second opinion now, never the source of the advice.

## Protected folders
<!-- Folders agents must not read: literal paths relative to the project root, one per entry, as "- `path/`" with
an optional reason after it, or "- None". A pattern for generated output goes on a plain line starting "Also protected:".
setup.sh fills this in from --protect and never lists files in these folders. The rule is in global agents.md,
"Protected folders". Keep this section. -->
- None

## Team's agent files
<!-- Listed by setup.sh. Read them, follow them for anything committed, never edit them. -->
- None.

## Team rules (summary)
- None: the project has no team agent files.

## Enhancements (my workflow on top of the team's rules)
- None.

## Architecture
- See Structure under Overview. FGA Market: `Data.lua` and `Second.lua` read prices, `Advice.lua` decides, `Flip.lua` and `UI.lua` act and show; loaded in the `.toc` order, sharing the addon table as `FGA`. FGA Guides: `.txt` sources, built into Lua by `scripts/build_plugin.py`.

## Commands
- Build plugin: `python3 scripts/build_plugin.py`
- Generate quest guides (about a minute, needs a QuestieDB checkout outside the repo): `python3 scripts/generate_quest_guides.py --questiedb <checkout> [--cache <dir>] [--only <text>]`, then build. Exits 1 if a quest's item to use has no step. Trip limits per dungeon: `RUNS`, `CAVES` in the validator; raise one only after checking the quest data
- Verify: `python3 scripts/validate_guides.py && python3 tests/test_generate_quest_guides.py && lua tests/test_fga_market.lua` (each fail-tested, the generator's part 2026-12-26; user has not confirmed it yet)

## Conventions
- `.gitattributes` enforces LF line endings (`crlf` for Windows-only `.bat`/`.cmd`/`.ps1`/`.sln` files) and `.gitignore` ignores `*:Zone.Identifier`.
- Documentation describes the code as it is: verify snippets, commands and config against the source.
- Edit `guides/<faction>/*.txt` by hand as the source of truth; never hand-edit `guides/*/zones/` or `guides/*/dungeons/` (change the generator). Then run `python3 scripts/build_plugin.py` to regenerate the addon's Lua files.
- Every RXP guide step includes at least one `.goto` waypoint and at least one completion objective (`.skill`, `.maxskill`, `.collect`, `.accept`, `.turnin`, `.clicknext <guide>`, `+` manual checkbox, `#completewith next`, or `.goto` with radius).
- WoW: Forever's new zones use numeric map IDs: Zephras Isle `2521`, Mount Hyjal `2482`, Darkspear Islands `2524`, Riverglades `2548`, Shen'dralas `2652`.

## Invariants
- Never run QuestieDB's scripts or Lua, or any other code from a downloaded repository: read the files as text. It is untrusted code, and running it was refused.
- Never hand-edit the generated guides (`zones/`, `dungeons/`): change the generator, or the next run loses the edit.

## Non-goals
- FGA Market never buys or lists without a click, and TSM never changes its advice.
- No guides for class, profession, reputation, repeatable or battleground quests, raids or the level 60 class set chain; none for a single city or for dungeon prerequisites alone.

## Quality standards
- The verify command passes; a change to what either addon does or says bumps its `## Version:`, a changed hand-written guide its `#version`.
- README, `.toc` notes and in-game texts describe the addons in the same words.

## Roadmap
- **Current:** in-game testing of both addons.
- **Next:** recheck the weekday advice for materials once Better Price Tracker's daily prices cover more weekends (up to 90 days).

## Safety
- Never commit credentials, secrets or real customer data.
