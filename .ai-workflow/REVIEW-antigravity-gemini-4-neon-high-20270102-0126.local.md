# Review by Antigravity
- **Reviewer:** Antigravity, gemini-4-neon-high; independent
- **Commits reviewed:** `592149f`, `09e992f` (1.24.0)
- **Date:** 2027-01-02 01:26
- **Scratchpad files:** None
- **Started by:** the lead

Workflow: setup.sh --check run by lead (up to date); Setup: complete; Protected folders: none; local files read; rules read: reviews.md.

## Findings (most important first)

None left: all settled in REVIEW.local.md.

## What I couldn't check

- **Running tests, validation, regeneration, and git commands:** As a read-only reviewer I could not run `./verify.sh`, `validate_guides.py`, the generator tests, or `git log` / `.ai-workflow/IDENTITY` checks. Note that `HANDOFF.local.md` reports `verify` passed and two regenerations matched at `09e992f`, and commit messages in `.review-commits.diff` are neutral with no AI attribution; please re-run `./verify.sh` and the simulated-player check (specifically testing skipping `4903` while keeping `4742` in Horde Blackrock Spire, and skipping any single quest while keeping all others) after fixing Findings #1–#4.
- **Verify request — RestedXP's runtime handling of `#completewith <label>` when the `#label` step is skipped:** Because I cannot read RestedXP's Lua code, please verify in RestedXP how `#completewith label` behaves when the labelled step is skipped via `.isOnQuest`, `.isQuestTurnedIn`, or `.turnin -ID`. Almost every dungeon `Along the way` / `On the way` (`#label insideN`, e.g. [guides/alliance/dungeons/52_Scholomance_quests.txt:536](file:///tmp/rev.9coXo8/clone/guides/alliance/dungeons/52_Scholomance_quests.txt#L536) / `inside3` on `.isOnQuest 5343`, [guides/alliance/dungeons/48_Blackrock_Depths_quests.txt:717-736](file:///tmp/rev.9coXo8/clone/guides/alliance/dungeons/48_Blackrock_Depths_quests.txt#L717-L736) / `inside7` on `.isOnQuest 4362`) and many `travel.py` boat/zeppelin steps (`#label travelN`, e.g. `Dungeons_Alliance.lua` `#label travel12` on `.turnin -5466`) now target skippable steps:
  1. If RestedXP completes `#completewith` as soon as the labelled step is evaluated as skipped (before the player reaches it), skipping only the labelled quest would hide `Along the way`, `On the way` keys, or the boat/zeppelin travel step for all earlier steps of the run.
  2. If RestedXP only clears `#completewith` when the labelled step completes normally (not when skipped), then `+Done` / `.collect` `On the way` steps (such as BRD's `inside7` steps) or travel steps could remain stuck when the labelled quest is skipped.
  3. If RestedXP clears `#completewith` strictly by step index once the player passes the labelled step, both cases are safe.
- **Open reading on level order:** In [.ai-workflow/HANDOFF.local.md:62](file:///tmp/rev.9coXo8/clone/.ai-workflow/HANDOFF.local.md#L62), the user's `"also if there is real order for the dungeon quests, sort it by level to acquire"` was read as `"no real order"` (`Guide._lowest_first`, bounded to `+SAME_STEP` = 90 yards detour) and the user hasn't replied yet; confirm this reading with the user if not yet settled.
- **All ~250 regenerated guides:** I inspected the generator, validator, travel, dungeon items, tests, and a broad sample of generated dungeon and zone guides (including Deadmines, Wailing Caverns, Shadowfang Keep, Blackfathom Deeps, Gnomeregan, Razorfen Kraul, City of Dalaran, Scarlet Monastery, Uldaman, The Drowned City, Krol'dok Stronghold, Zul'Farrak, Sunken Temple, Alcaz Prison, Blackmaw Hold, Blackrock Depths, Blackrock Spire, Scholomance, Stratholme, Dire Maul, The Shaper's Terrace, Dun Morogh, Elwynn Forest, Teldrassil, and Westfall), not every single generated file line by line.
- **Housekeeping noted by `setup.sh --check`:** `.ai-workflow/HANDOFF.local.md` is past its ~50-line cap (as already reported by `setup.sh --check`).

## On other reviews

There are no other reviews for `592149f` or `09e992f`.

Review complete.
