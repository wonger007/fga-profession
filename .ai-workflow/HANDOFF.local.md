# Handoff (keep under ~50 lines; rewrite, don't append)

## Current lead
Claude Code (Opus 5.6), since 2026-12-23

## Current task
None open. Last set (`592149f` to `896fc9a`): reviewed, clean, pushed and copied into WoW on 2027-01-02. In WoW: `fga-guides` 1.24.2, `fga-market` 1.4.5; neither confirmed in game.

## Goal and done when
Goal: a RestedXP guide for quest leveling in each zone, all dungeon prerequisites included, with little back and forth and batched turn-ins.
- Every zone where a faction has at least five usable quests has guides (36 Horde zones, 40 Alliance; 109 and 120 guides; capitals count as the zone beside them).
- Every dungeon has a guide holding all its quests and all their prerequisites (27 per faction); extra trips only where a quest chain forces them.
- No step comes before one it depends on (the generator asserts it, the validator checks it).
- Verify passes.
- Arrow (2026-12-27): in RestedXP, at every step of every guide, also when a guide is opened again halfway, the arrow points to the step or, from the other continent, to the way there (not inside dungeons, not to or from Zephras Isle and Darkspear Islands).
- Zone names (2026-12-27): every guide's first step names its zone; so does each step whose zone may differ from where the player was, unless its text already says it. Flight point: the nearest one, with its zone, is named there too.
- Kill order (2026-12-28): inside a dungeon one step per boss, in the order a group comes past them; drops from many enemies beside those.
- Zone guides cover about five levels (cuts at 5, 10, 15... for all zones); every quest of the old guides is still in exactly one of its zone's guides.

Dungeon order (2026-12-30), goal: prerequisite chains and pick-ups, then what the dungeon's own quests ask for outside, then inside; the only exceptions are an objective a chain waits for, one at the same spot as a chain objective, and one trip into the caves before a portal.
All quests (2026-12-30), goal: after the last pick-up and before what is left to do outside, a dungeon guide says that you have all its quests, each ticked off from the log, and what is next outside. Left out when nothing is left outside; no arrow when the next stop is for one class only.

Ready step (2026-12-30), goal: right before every visit to a dungeon, a dungeon guide asks for all quests of that visit and says ready to enter.
- Every quest the visit takes, or that belongs to the dungeon, is asked for by `.accept <id>,1` (only looks at the log); those got inside are named. The validator (`check_ready`) enforces it.
- Nothing done inside comes before it; zone guides don't change.

Start levels (2026-12-30), goal: a zone guide is named after the level where about a quarter of its quests can be done, mobs at most 2 levels higher; guides only one level off keep their name (RestedXP remembers progress by name); a step names mobs 4 levels or more above the player; no quest lost.

Skipped quests (2027-01-02), goal: when the player skips a quest, its objectives, turn-in and the quests that need it are skipped without a click, in zone and dungeon guides; who takes everything loses no step. Exception: the steps that list the quests to have before a dungeon still name it (the user wants all quests before going in).

Pick-up order (2027-01-02), goal: in dungeon guides, where neither a chain nor the way decides, the lowest required level first (`Guide._lowest_first`; at most 90 yards longer in all).

Gray quests (2026-12-28), goal: in a zone guide, a quest that is gray to the player is skipped without a click, unless it is only talking to NPCs.
- Not sent to accept, nor to do, a gray quest with anything but talking; by the player's level at that moment.
- A quest that isn't gray, and a talking quest whose prerequisites are done, is never skipped; a finished quest is always turned in.
- No step blocks a player who lacks a skipped quest; dungeon guides don't change; no quest line lost.

Better Price Tracker (2026-12-30), goal: advice only from its recorder's data; the item tooltip laid out like AuctionMaster's, its last line saying whether TSM agrees with the advice and the price; nothing needs AuctionMaster. High: advice or prices from the wrong auction house, faction or an old recording; TSM changing the advice; a wrong "agrees"; a Lua error with missing or odd data; Flip working differently than before; any broken fix.

Confidence (2026-12-30), goal: for every item in the bags with a TSM price, high, medium or low by Better Price Tracker's prices, with the reason. High: a wrong price or level, "high" for a price it hardly ever reached or for giving something away, a Lua error, the advice changed by it. High for the rename: a leftover that breaks loading, `/fga` or the settings.

One run (2026-12-31), goal: at the "all quests" step and at the door of a dungeon, the player has every quest of that dungeon that can be had by then, so one run completes them all; a second run only where a quest chain forces it.
- The "all quests" step asks for every quest accepted by then and still in the log, also those handed in before the door; quests that depend on another guide are named as "Also ...".
- Nothing is named under "Next, outside the instance" that the step doesn't ask for or name; the validator checks it.
- Every guide with more than one run has a reason in the quest data for each extra run; no quest that could be had before the first run is accepted after it.
- Mob warnings give the level of the mob they name; the "all quests" step never comes before the "Before you leave" steps of an earlier visit. No quest lost, zone guides change only in those warnings, verify passes.

Messaging audit (2026-12-31), goal: every file names and describes the two addons the same way and as they work now; nothing old or mislabeled is left. Done when: README, both `.toc` files, in-game texts and code agree; no guide route changed; verify passes.

Capitals (2026-12-31), goal: no city has a guide of its own; its quests are in the guides of the zone beside it, high ones in a part of their level; no quest lost or in two zone guides; a levelling guide never leads on to a part that is mostly in a capital.

High for the guides (also for the set `520d216`, `b0f975d`, `5fcdd01`): a quest that can be had before the first run but isn't asked for or named, or is asked for though the player can't have it then (so the guide is stuck); a second run that no quest forces; a quest lost, or in two zone guides; a city quest in a part whose level doesn't fit, or a guide that leads on to a wrong one; a wrong mob level; a step that can't be done, blocks the player or sends them to the wrong place; any broken fix. For tests: one that cannot fail.

## My requests (verbatim)
- 2027-01-01: "update ai-workflow and do 1-3": 1 review `6184940`, `83569d4`, `8e45a15`, `73abb77` (a new set from round 1, until clean), 2 push all once clean, 3 copy both addons into WoW.
- 2027-01-01: "Remove it", to "Remove the unused prerequisite-guide code, with its three tests?": done in `73abb77`.
- 2026-12-31: "update ai-workflow.  Tell me about the addons we created. I want to do an audit for everything including readme and every file to make sure everything has the same messaging while removing any old stuff or mislabeled things."
- 2026-12-31: "why havent the open stuff been taken care of", then "Do both", to: update the quest data, then review it with the two open commits until clean. Then: "push and copy into WoW when clean".
- 2026-12-31: "Push and copy": done for `fffbc53` to `b0f975d`.
- 2026-12-31: "Review until clean", for `fffbc53`, `9863d71` and `728a267`.
- 2026-12-31: "also, for the quests by zone, does it make sense to make the city quests part of the zone and NOT its own zone?", then "lets roll the city quests into the zone": its own commit, after the dungeon fixes.
- 2026-12-31, on the three open findings of round 2: "fix all, the #1 the requirement is that I want to make sure i have all available quests before doing my dungeon so that i only need to run it through once to complete that dungeons quests unless i HAVE to make a second run".
- 2026-12-30, on the new set: "push and copy into WoW when clean", "if it hitst hte limit i need to know why".
- 2027-01-02: "where is my sleeping bag quest addon, put it under professions", then "thanks doesnt count as camping/cooking": it was under FGA Professions, Camping; done in `896fc9a`: its own entry.
- 2027-01-02: "Copy it" (1.24.0 into WoW: done), then "review with agv until clean then push copy": the loop on `592149f` and `09e992f`, rounds from 1; push and copy into WoW once clean.
- 2027-01-02: "if i skip a quest i want it to auto skip the killing of the quest i skipped", then "also if there is real order for the dungeon quests, sort it by level to acquire": done in `09e992f`. The second was read as "no real order", and the user was told so; no answer yet. In a step shared by two quests, the text of the skipped one still shows.
- 2026-12-30: "Run round 4", then "if there were edits it should have been round1": new work since the last set means a new set from round 1, never the next number of the old one.
- 2026-12-30: "audit for proper naming": done in `0834936`.
- 2026-12-30: "do we have labeling in folders or addon name for auctionmaster", then "change it to fga-auction": done in `90d8806`; then "fga  market": done in `f64386a`.
- 2026-12-30: "i do have TSM installed so when TSM recommends prices for items in inventory do a confidence level based on better price tracker": done in `81e484a`. Read as: items in the bags; TSM's list price by its operation, else its market value.
- 2026-12-30, FGA AuctionMaster: "Better Price Tracker * use this as a more closer input than auctionmaster ...", "keep auctionmaster as backup but the source of truth will be the better price tracker", "use auctionmaster as a second not so accurate opinion", "mimic the tooltip that auctionmaster does and add a line that agrees or disagrees with the buy sell recomendations and the price", then "actually get rid of auctionmaster i will reinstall TSM": done in `a0df9af`. Read as: TSM takes over the second opinion.
- 2026-12-30, on whether Gar'Thok and Gazlowe are upstairs: "just make a note of those two npc's".
- 2026-12-30: "review with agv": read as finishing round 2 of the open loop.
- 2026-12-30: "how is this a level 6-10 or 7-10 guide when the quests start at level 9" (Darkshore) and "also check the levels in which you are killing the mobs required" (done in `38e6499`).
- 2026-12-30: "correct so a banner needs to go up saying we got the dungeon quests, then it goes to completeing outside dungeon quest then inside" (done in `59d2ffe`); "push and copy into WoW when clean".
- 2026-12-30: "review loop with agv then push copy": push and copy into WoW once clean.
- 2026-12-30: "audit the other guides for both the top of tower or basement and if we have all the quests for a dungeon (inside or out)" and "obviously prio pre chain quests > outside quests > inside quests": both done in `d6bde74`. Left out on purpose: optional lead-ins, repeatable quests, profession quests (4083, 5127), the class set chain, quests not seen in Forever (7604, 7761, 7848), Fragments of the Past (5247, only the outdoor pool of Dire Maul), Important Heirlooms for the Horde (96403: the sources disagree), 5166/5167 in Stratholme and Scholomance and 81790 in Blackrock Depths (their long chains are in Blackrock Spire and Maraudon).
- 2026-12-30, at the tower of Sentinel Hill: "im at the top of the tower to get the quest.... was there no indication that this npc was at the top of the tower?": done in `7dd2a3e` (1.18.1), with six others whose place allthings.how gives. Floor still unknown: Kadrak, Captain Rugelfuss and Mountaineers Wallbang, Gravelgaw, Cobbleflint, Yorana Windyreed, Gryan Stoutmantle; no readable source.
- 2026-12-30: "review loop with agv and push and copy": new set, `1889670` and `80a779f`, rounds from 1; push and copy into WoW when clean. Done.
- 2026-12-30: "lets have a step that says we are ready to finally go into the dungeon", "AND YOU HAVE TO HAVE ALL DUNGEON QUESTS in order to go in": done in `80a779f` (1.18.0). Read as: every dungeon guide, before every visit; quests that need something from another guide are named as "Also ...", not demanded.
- 2026-12-30, picture of step 27 of the Deadmines guide ("Explosives placed ... part 2 done"): "explain this in the dungeon guide", then "that step where we place explosives in deadmines needs to be in the deadmines instance so it needs to be pushed to after the ready to enter dungeon": done in `1889670` (1.17.3). QuestieDB had the objective twice, once at a wrong spot in Sentinel Hill; the only such quest. Forge at Gilnid and the back exit: search results of Mobalytics and EpicCarry, and the quest text; the pages themselves refuse automated readers.
- 2026-12-28: "review loop with agv until clean": new set, `7d5ee6a` and `6e4c5af`, rounds from 1. "push and copy into WoW when clean" (earlier) still holds.
- 2026-12-28, FGA AuctionMaster: "any way to have a option for the ADDON to buy at a good price for me and sell at the recommended price? and call it flip?", then "Build Flip", then "can i have an option of how much currencty to automate the flip ... like set a limit for how much flip can do": built in `6e4c5af` (1.1.0, `fga-auctionmaster/Flip.lua`). Told the user: one click per purchase and listing, never automatic (game rules). Done when: nothing bought or listed without a click, never over the price shown or the limit. Written from scratch: AuctionMaster is All Rights Reserved, never copy its code. Never tried on a real auction house.
- 2026-12-28 and 29: "push and copy into WoW when clean", "Run round 4": done 2026-12-29.
- 2026-12-28: "maybe add talk to alba fairmoon in sentinel hill on quest turn ins?  also maybe like if i have to go into a basement or up a tower to say that too", then "maybe like in sentinell hill in the inn?": done in 1.17.0 (`scripts/quest_givers.py`). Read as: at every step that talks to a quest giver, not only turn-ins; the inn by distance to the innkeeper (up to 12 yards "in", up to 27 "in or next to"); towers, cellars and floors only where a quest text or a public guide says so.
- 2026-12-28: "need to add if they are in a cave or something like a landmark for some of the quests": done in `128501c`, 1.16.0 (`scripts/quest_places.py`). Read as: name the cave, mine, building or landmark at the start of the objective's step, only where the quest's own text names it; no guesses. Covers zone and dungeon guides outside instances.
- 2026-12-28: "yes, add the missing item amounts and check other quests as well if they need qty... / review loop with agv + push +copy" (after asking whether A Dynamite Plan is a prerequisite for the dungeon quest: it is): done in `2d68ab3`, 1.15.0. Read as: every kind of step, not only what to bring; also gold and materials the objectives don't count.
- 2026-12-28: "review loop agv and push and copy when clean": round 29 on `dc618e2`, with `efae685` and `ddf8abc`, pushed earlier without a review.
- 2026-12-28, with a picture of the RestedXP guide menu (Forever Dungeon Quests, Forever Professions, Forever Zone Leveling): "lets make it FGA Dungeon Quest / FGA etc etc": done in `dc618e2`. Read as: only "Forever" becomes "FGA", "Quests" stays plural.
- 2026-12-28: "for the zone leveling guide, i need it to notice the players level and if the quests are gray then to auto skip it unless its super easy and doesnt involve killing gray mobs", then "by easy it means just talking to npc for the xp and no killing of mobs": done in `788675c`. Read as: collecting, clicking and exploring count as not easy; a quest after a skipped one is skipped too.
- 2026-12-28: "review loop with agv and push when clean": this commit.
- 2026-12-28: "any way to optimize the dungeon quest guide to have less walking? or does it do that already": answered; the user may name a dungeon and step.
- 2026-12-28: "I need the dungeon quest guide to ONLY be about dungeon quests.", then "if it leads to one then that is fine like if its a prerequesiste to get a dungeon quest", then "keep them" (the 12 follow-ups after a dungeon quest). Checked all 54 guides: nothing else in them, no change needed. Then "ok then make sure its stated optional in teh guide": read as Captain Sander's Hidden Treasure, done in `ddf8abc`.
- 2026-12-28: "mallet for zulfarak summoning gahz was not IN THE GUIDE", "do the other summoning or items needed like keys for dungeons", "ofc there are things like keys that are obtained while u are in dungeon but shouldnt be a prerequisite for entering but something to add along the way", "ie. like maraudon": done in `39981ec` (`scripts/dungeon_items.py`). From outside = step before going in; from inside = beside the bosses, never blocking.
- 2026-12-28, with a picture of Zul'Farrak: "i need a confirmation that we have all quests... also wtf is this garbage... need steps in kill order": both done. All quests of Zul'Farrak are in, by QuestieDB and ForeverDungeonJournal; left out: Wildmane the Elder (holiday) and three optional lead-ins, which are in zone guides. Read as: kill order for all dungeons.
- 2026-12-27: "lets add if the next quest is in another location to name that location", "always on the first step to name it as well": done in `09a4441` (`name_zones` in `scripts/travel.py`). Read as: the zone, at the start of the step that goes on there.
- 2026-12-27: "use coordinates whenever possible, otherwise use the percentages ...", then "go back to percentages then": done in `c547e4a`; the two tests that asked for coordinates went with the code, one for percentages came.
- 2026-12-27: "Copy into WoW" and "update ai-workflow" (both done); "Fix it" (the Barrens 9-10 starting point, done in `e08a086`); "only have Forever Dungeon Quests" (done in `55bfb61`)

## Corrections from me
- 2026-12-27: "there are no waypoints for the guides". RestedXP shows no arrow for a `.goto` ending in `,0`: 726 of them, most guides' first step included. All removed, the validator rejects them. Found by reading RestedXP's code, not seen in game: user, after 1.7.1: "no arrows". Saved state: step 2 of the Zul'Farrak prerequisites guide (The Hinterlands), last dungeon Maraudon (Kalimdor). Likely cause, not confirmed: RestedXP hides the arrow for a step on another continent. The user chose "Fix arrows first" and is resetting RestedXP ("im resetting rxp"). Travel steps added in `141126d`. Then: "arrow is enabled on a default rxp guide but not in our guide" and "the RestedXP works with arrows, the RXP Forever does not": RXP Forever (imported, not ours) points to the same Hinterlands spot, already writes places with their continent, and has no arrow either. So the format (changed in `15e37af`, harmless) was not the cause; the step being on another continent fits again, and the travel steps of `141126d` are the fix to test. After 1.9.1: "still no arrow". The save from just before that `/reload` had our Hall of Thanes guide at its last steps: RestedXP reopens a guide where it was left, and the travel step ended after one step. Fixed in `88a4e6c`; cause confirmed in game (Kalimdor). Places are percentages again since `c547e4a`, at the user's word.
- 2026-12-23: "we replaced TSM with auctionmaster"; changed on 2026-12-30: AuctionMaster out, TSM back as second opinion only.

## Commits under review
None open. All covered by Antigravity (gemini-4-neon-high): `592149f`, `09e992f`, `53e53da`, `896fc9a` in the set of 2027-01-02, clean after round 2; earlier ones in the sets of 2026-12-31 and 2027-01-01.

## Readings the builder chose
- "Each zone" leaves out class, profession, reputation, repeatable and battleground quests, raids and the level 60 class set chain (README says so). Deadwind Pass and Darkspear Islands have no quests left, so no guide.
- Dungeon prerequisites: full chains in the dungeon guides; zone guides mark the quests a dungeon needs. Optional lead-ins that cost a trip of their own are left out.

## Recently done
- 2027-01-02: skipped quests, level order, sleeping bag menu entry, 1.24.0 to 1.24.2 (`09e992f` to `896fc9a`): reviewed, pushed, copied into WoW.
- 2027-01-01: known issue of the boat hints inside Shadowfang Keep noted in the README (`592149f`): reviewed, pushed.
- 2027-01-01: newest quest data and its fixes, messaging audit, unused prerequisite mode removed, 1.23.0 to 1.23.4 and FGA Market 1.4.5 (`520d216` to `73abb77`): reviewed, pushed, copied into WoW.
- 2026-12-31: one-run fixes, mob warnings, capitals in the zones, 1.21.5 to 1.22.2 (`fffbc53` to `b0f975d`): reviewed but for `b0f975d`, pushed, copied into WoW.
- 2026-12-30: tests for unknown sales (`5fcdd01`): not reviewed, pushed.

## Next steps
- FGA Market was run on the recorder's real file, not in game; TSM's agreement was tried on the real prices in its AppHelper, through a stand-in for its API. On 2026-12-30 the recorder had 1 hour of sales; What to buy stays empty until it has 6. TSM 4.15.15 and its AppHelper are installed (2026-12-30), with prices for Normal-Alliance.
- User: try in game: the "all quests" step (Gnomeregan, Horde) and 26-35 Elwynn Forest (starts in Stormwind, level 26). RestedXP remembers a guide by name: whoever was in a city guide, 12-20 Dun Morogh, 17-25 Elwynn Forest or 13-20 Tirisfal Glades picks the new one by hand.
- Amounts: the text gives none for a few items (Coarse Thread 375, Soothing Spices 555, Fine Thread 565, Frost Oil 713, Patterned Bronze Bracers 716, probably one each), some enemies (such as 8424, 97265, 97386) and 94669's deposit; the guides show none there.
- Unsure: when quests turn gray in Forever above level 48 (Classic's formula used; observed values may be up to two levels earlier).
- The user has not said yet how the zone names and flight points (since 1.11.1) look in game; 1.24.2 is what is installed since 2027-01-02.
- Not reported yet: the boat step goes away on arrival; the arrow is there when a guide is opened again halfway.
- Review loops follow `cli-reviews.md`; the round number restarts at 1 with every loop (the user, 2026-12-28: "why are you not restarting the number on the review loops"); in the user's words, "if its a similar cause but found in a different area or spot it is a unique finding".
- Uncertain in 1.13.0, from general knowledge or one source: which gate Wrex's keyring opens, the prisoner in Shadowfang Keep, the statue order in Sunken Temple, Rocknot and the Lyceum in Blackrock Depths, the Gordok doors. One site says the mallet is no longer needed, most say it is.
- Push only when the user says so.
- User: test in game: Flip first, with a small limit (such as `10s`) and something cheap; then the new guides, `/fga`, tooltips, the Undercity recipe vendor. A full restart of WoW is needed once (`Flip.lua` is a new file). RestedXP remembers a guide by group and name.
- Recheck the weekday advice once Better Price Tracker's daily prices cover more weekends.

## Verify and checks
- At `896fc9a`: verify passes (325 guides, 223 generator tests, addon tests); regenerating twice from QuestieDB `b43d842` gives the same guides. Simulated players: one who skips a third of the quests is never held up (3,021 steps before); no race or class that takes everything loses a step.
- At `73abb77`: verify passes (325 guides, 213 generator tests, addon tests); a full regeneration from QuestieDB `b43d842` gives the same guides and addon files, byte for byte.
- Not tried in game either: that RestedXP ticks the `.accept <id>,1` lines was read in its code.

## Blockers / open questions
- Check in game: Nanaya (The Shaper's Terrace) appears only after Cinder, Vitrix, Snowtalon and Bolt (one source). Note in `scripts/dungeon_items.py`.
- Settled, known issue: five "take a boat/zeppelin" hints for one class show inside Shadowfang Keep (Alliance Shadowfang Keep guide: paladin, warlock, rogue; Horde Blackfathom Deeps guide: Undead paladin, warlock). The user, 2027-01-01: "leave it as it is, just make a note to user that this is a known thing". It is in the README; don't change the guides or the travel test for it.
- Note, floor to check in game: **Gar'Thok** (Razor Hill) and **Gazlowe** (Ratchet). The guides say "upstairs", from spawn heights only (Gar'Thok clear, Gazlowe very likely); Antigravity doubts both. If one is wrong, change it in `scripts/quest_givers.py`.
- Not confirmed by a second source: levels and prerequisites of most of the 1,034 quests new in Forever. For 9 old quests Classic data asks for a higher level than QuestieDB (2842, 299, 303, 631, 632, 633, 8304, 8551, 2201); a Forever guide also gives 25 for 2842. Check in game.

## Last updated
2027-01-02 by Claude Code (Opus 5.6)
