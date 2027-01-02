# Pitfalls & Gotchas (keep under ~40 lines; prune and graduate)
<!--
Format:
- [Area/Tool]: What fails or breaks, and the rule to prevent it.
Distil during handoff: delete what is fixed in code, keep active gotchas,
or graduate permanent rules into Invariants in AGENTS.local.md.
-->
- [RXPGuides/Import]: `addon.guideImporter:ImportString` in `GuideLoader.lua` only accepts account-keyed compressed strings and rejects plain-text guides; load custom plain-text guides via `RXPGuides/Guides/Import.lua` wrapped in `RXPGuides.RegisterGuide([[...]])`.
- [RXPGuides/Syntax]: `.isQuestTurnedIn <id>` skips the step when the quest is NOT turned in (not when it is); use `.maxskill <prof>,<cap>,1` or `.skill <prof>,<n>,1` to skip steps already completed.
- [RXPGuides/Groups]: `#group` names starting with `+` are hidden from **Available Guides** unless Gold Assistant mode (`RXPCData.GA`) is active; use a plain `#group` name without `+` (e.g. `FGA Professions`) so all guides appear in normal mode.
- [Lua/luac]: `luac` 5.4.4 aborts with a double free when `-p` gets several files at once, and accepts syntax WoW's Lua 5.1 rejects; check one file per call and prefer `luac5.1`.
- [Lua/tests]: `tests/test_fga_market.lua` runs the addon with stand-ins for WoW. A stub whose `__index` returns functions for every key hides nil-field bugs, so an unknown method must be an error.
- [WoW: Forever API]: no CRAFT_* events; `RegisterEvent` of an unknown event errors and stops the file. Register events through `pcall`. In-game Lua errors are saved in `_forever_/WTF/SavedVariables/Blizzard_Console.lua`; read it first when an addon doesn't load.
- [RXPGuides/Syntax]: `.turnin -<id>,1` skips itself when the quest isn't in the log or isn't finished; `.isOnQuest a,b` keeps the step if any of them is in the log.
- [QuestieDB]: it places some objectives of indoor quests on the outdoor map by the entrance, and marks a few neutral NPCs for one faction.
- [Quest guides]: a dungeon quest giver can stand inside the dungeon: count every stop inside, not only objectives, when checking how often a route enters.
- [Docs vs reality]: the repo can lag behind what is installed in the game; check the installed AddOns folder before giving run instructions.
- [Generator]: a stop without a place, or a place told apart by the length of a tuple, silently distorts routes; compare total yards with the last commit after every change to routing.
- [QuestieDB]: `friendlyToFaction` "AH" means neutral, missing means unknown; quest givers, wild animals and bosses all have it. Never derive "kill" or "talk" from it alone.
- [Generator]: escorts begin on accept, so nothing may come between accept and escort; when one leads away (300+ yards), everything around its start comes first.
- [Generator]: before calling a second dungeon trip forced, check whether its item is a reward of, or handed over by, an earlier quest in the chain (`questRewards`, a copy with its own id).
- [Sources]: Wowhead, Icy Veins, Warcraft Tavern and warcraft.wiki.gg's API refuse automated readers: use web search results. CMaNGOS classic-db (GitHub) is an independent check of levels and prerequisites of old quests, not of Forever's new ones.
- [Generator]: when a review names one wrong quest, search all usable quests for the same kind of gap: rounds 7 to 9 each had more cases than the one reported. A quest's own text (`objectivesText`) shows what the data leaves out.
- [QuestieDB]: `exclusiveTo` on one side only means "can't be taken after", so that quest comes first; only when both list each other is it a choice. List usable quests that no guide accepts after changing the selection.
- [RXPGuides/Arrow]: hidden inside instances and when the step is on another continent than the player (it prints a chat line once); check the player's place and step before changing the guides.
- [RXPGuides/no arrow]: seen in game: hidden because the step was on the other continent, not because of the format of the places. Ask for the player's continent first; `scripts/travel.py` adds the way there.
- [Validator/tests]: a test guide without the `#name` and `#displayname` lines hid that a check never ran on real guides; give test guides real headers.
- [Zone guides/levels]: a quest above the level last asked for blocks the player at its accept; after a change to `_stages`, run the test that no zone guide offers one.
- [Better Price Tracker]: `Darnast_BPTData` is only read when WoW starts or after /reload; use the newest hour with `full = 1`, hours and days are UTC.
- [FGA Market/unknown data]: never store an unknown value as 0 (sales as 0 made items "slow" and List offer 1 of a stack); keep it nil and grep every use when fixing one place.
- [Generator/quest data]: a newer QuestieDB changes about 95 guides by itself. The guides are made with QuestieDB commit `b43d842` (2026-12-31): regenerate with it, check that unchanged code gives no difference, and take newer data only as a change of its own (then update the commit here).
- [Generator/dungeon steps]: after changing `last_part_of`, `leave` or `objectives_once`, diff every dungeon guide and read quests with parts both outside and inside, and boss steps shared by two quests (RestedXP skips a step without a box for who lacks the other quest).
