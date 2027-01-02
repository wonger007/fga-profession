# Review by Antigravity
- **Reviewer:** Antigravity, gemini-4-neon-high; independent
- **Commits reviewed:** `53e53da` (1.24.1), `896fc9a` (1.24.2)
- **Date:** 2027-01-02 01:40
- **Scratchpad files:** None
- **Started by:** the lead

Workflow: setup.sh --check run by lead (up to date); Setup: complete; Protected folders: none; local files read; rules read: reviews.md.

## Verdict on each fix and commit

- **`53e53da` Fix 1 (`Writer.has_box` / `Writer.together` in [generate_quest_guides.py](file:///tmp/rev.2oOR1A/clone/scripts/generate_quest_guides.py#L2382-L2398), [50_Blackrock_Spire_quests.txt](file:///tmp/rev.2oOR1A/clone/guides/horde/dungeons/50_Blackrock_Spire_quests.txt), [Dungeons_Horde.lua](file:///tmp/rev.2oOR1A/clone/fga-guides/Dungeons_Horde.lua)):** Works and breaks nothing. `has_box` matches every manual-box path in `objectives_once`; Highlord Omokk, War Master Voone, and Overlord Wyrmthalak are cleanly split into `.complete -4742,N` (`.isOnQuest 4742`) followed by `+Warlord's Command: part M done` (`.isOnQuest 4903`), with `On the way` `#completewith` labels and `Dungeons_Horde.lua` intact.
- **`53e53da` Fix 2 (`check_ready` in [validate_guides.py](file:///tmp/rev.2oOR1A/clone/scripts/validate_guides.py#L359-L428)):** Works and breaks nothing. Removing the `".isOnQuest" not in step` bypass restores checking inside dungeons while allowing `*Also` quests via `ALSO` and `titles`, and the new cases in `test_a_dungeon_needs_its_quests_first` verify both pass and fail paths.
- **`53e53da` Fix 3 (`check_audience` in [validate_guides.py](file:///tmp/rev.2oOR1A/clone/scripts/validate_guides.py#L163-L192)):** Works and breaks nothing. Tracking unconditionally accepted quests (`taken`) and checking `needs` against `taken` (plus `*Only if you have done`) restores duplicate-Enter detection on `.isOnQuest`-guarded steps without flagging steps gated on quests from other guides, verified by `test_entering_twice_is_seen_in_steps_that_check_the_log`.
- **`53e53da` Fix 4 ([test_generate_quest_guides.py](file:///tmp/rev.2oOR1A/clone/tests/test_generate_quest_guides.py#L1574-L1626)):** Works and breaks nothing (see Low finding #1 below for one manual-box variant not matched by the box regex). Requiring `.isOnQuest \d+$` catches shared manual-box steps, the Blackrock Spire regression test checks all three bosses, `LowestLevelFirst.accepts` runs both `gray=False` and `gray=True`, and treating unlabeled quests as level `0` catches out-of-order base-level quests in Ready/All-quests lists.
- **`53e53da` Fix 5 (`check_quest_order` in [validate_guides.py](file:///tmp/rev.2oOR1A/clone/scripts/validate_guides.py#L351) and [test_generate_quest_guides.py](file:///tmp/rev.2oOR1A/clone/tests/test_generate_quest_guides.py#L1131-L1137)):** Works and breaks nothing. The message omits `, and no .isOnQuest` when the quest is accepted in the guide, and the new unit test covers valid order, brought quests, `.complete` before `.accept`, and `.turnin` before `.accept`.
- **`53e53da` Fix 6 ([README.md](file:///tmp/rev.2oOR1A/clone/README.md#L88) and [DECISIONS.local.md](file:///tmp/rev.2oOR1A/clone/.ai-workflow/DECISIONS.local.md#L13)):** Works and breaks nothing. Both now say dungeon guides skip no gray quests, consistent with the skipped-quests paragraph above.
- **`896fc9a` (Cozy Sleeping Bag menu entry, 1.24.2):** Works and breaks nothing. Both [14_Cozy_Sleeping_Bag_Horde.txt](file:///tmp/rev.2oOR1A/clone/guides/horde/14_Cozy_Sleeping_Bag_Horde.txt#L1-L8) and [14_Cozy_Sleeping_Bag_Alliance.txt](file:///tmp/rev.2oOR1A/clone/guides/alliance/14_Cozy_Sleeping_Bag_Alliance.txt#L1-L8) bump `#version` to `2`, keep `#group FGA Professions` and their `#name`, and set `#subgroup Cozy Sleeping Bag` (matching the `#subgroup Camping`, `#subgroup Library Books`, and `#subgroup Lockpicking` pattern). [Guides_Horde.lua](file:///tmp/rev.2oOR1A/clone/fga-guides/Guides_Horde.lua#L2231-L2320) and [Guides_Alliance.lua](file:///tmp/rev.2oOR1A/clone/fga-guides/Guides_Alliance.lua#L2241-L2330) are rebuilt in sync, [fga-guides.toc](file:///tmp/rev.2oOR1A/clone/fga-guides/fga-guides.toc#L6) is bumped to `1.24.2`, and [README.md](file:///tmp/rev.2oOR1A/clone/README.md#L121) is updated.

## Findings (most important first)

1. **Low (sure): `test_no_guide_waits_for_a_quest_that_may_be_skipped` omits plain `+Done` manual boxes from `verb == "note"`.** [tests/test_generate_quest_guides.py:1577](file:///tmp/rev.2oOR1A/clone/tests/test_generate_quest_guides.py#L1577): The tightened regex `\+(?:.*: (?:part \d+ )?done|Done, going there now|Done here)$` checks `CANT_WAIT` (`+Done, going there now`), `verb == "log"`, mixed-objective parts, and `+Done here`, but does not match plain `+Done` emitted by `verb == "note"` for non-`CANT_WAIT` quests in `INSIDE_FIRST` (`5125` Aurius' Reckoning in Stratholme and `79963` in Scarlet Monastery, [scripts/generate_quest_guides.py:2690](file:///tmp/rev.2oOR1A/clone/scripts/generate_quest_guides.py#L2690)). Both quests are currently isolated properly in their own steps by `Writer.has_box` (`n.goal["verb"] in ("log", "note")`), so no guide is broken today, but if `has_box` ever regressed on `"note"` this test would miss a shared `+Done` step. Suggested fix: skip `#completewith` steps (`On the way` key hints, which also use `+Done`) and match plain `+Done` as well:
   `if "#completewith" not in step and re.search(r"(?m)^\s*\+(?:.*: (?:part \d+ )?done|Done(?:, going there now| here)?)$", step) and taken:`

## What I couldn't check

- **Verify request — full verify run on `53e53da` and `896fc9a`:** [HANDOFF.local.md](file:///tmp/rev.2oOR1A/clone/.ai-workflow/HANDOFF.local.md#L124-L127) still records `## Verify and checks` only up to `09e992f` (not `53e53da` or `896fc9a`), and as a read-only reviewer I cannot run commands. Please run the project verify command at `896fc9a`:
  `python3 scripts/validate_guides.py && python3 tests/test_generate_quest_guides.py && lua tests/test_fga_market.lua`
  and record the commit hash and pass/fail counts (guide count, generator test count, Lua addon test results) in `HANDOFF.local.md` (along with the simulated-player check on `53e53da`/`896fc9a`).
- **Git metadata and in-game menu display:** I could not run `git log` / `.ai-workflow/IDENTITY` verification directly (commit messages visible in `.review-commits.diff` are neutral with no AI attribution) or verify RestedXP's in-game menu rendering of `#subgroup Cozy Sleeping Bag` (its header format matches the other single-guide entries under `FGA Professions`).
- **Open reading and handoff length (unchanged from round 1):** The level-order reading (`"no real order"`) noted in [HANDOFF.local.md](file:///tmp/rev.2oOR1A/clone/.ai-workflow/HANDOFF.local.md#L62) still awaits user confirmation, and `HANDOFF.local.md` remains past its ~50-line cap (as already reported by `setup.sh --check`).

## On other reviews

- [REVIEW-antigravity-gemini-4-neon-high-20270102-0126.local.md](file:///tmp/rev.2oOR1A/clone/.ai-workflow/REVIEW-antigravity-gemini-4-neon-high-20270102-0126.local.md) (round 1, on `592149f` and `09e992f`): all 6 findings were settled in `53e53da` and verified above; the `#completewith` question was answered from RestedXP's code (`currentStep > completewith`, safe). There are no other reviews of `53e53da` or `896fc9a`.

Review complete.
