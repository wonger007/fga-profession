# Review: the lead's response (each review is its own REVIEW-<app>-<model>-<time>.local.md; see the comment)

<!--
Review file: .ai-workflow/REVIEW-<app>-<model>-<YYYYMMDD-HHMM>.local.md (claude-code, codex or antigravity, the model as a
short lowercase name such as opus-5.5, and the time the review started). A reviewer only ever creates a new file; it never edits or deletes an existing one, its own
older ones included, or this one:
# Review by <app>
- **Reviewer:** <app>, <model as the app names it>; <independent | self review (same app as the builder)>
- **Commits reviewed:** `<hash>` (<version>), `<hash>` (<version>)
- **Date:** <YYYY-MM-DD HH:MM>
- **Scratchpad files:** <the SCRATCHPAD-<app>-<model>-<topic>.local.md files supporting this review, or None>
## Findings (most important first)
1. **<High | Medium | Low> (<sure | fairly sure | unsure>): <short title>.** <file:line>: <what's wrong, why,
   suggested fix for the builder to evaluate and incorporate> (scratchpad: <file>, if one supports it)
## What I couldn't check
- <...>
## On other reviews (only if another review of these commits was waiting; read it after your own findings, once finished)
- <its file name: which findings you agree with, disagree with (and why), or would fix differently; or not read, still in progress>
Review complete.

This file is the lead's. Before applying, read every REVIEW*.local.md and list each commit under review with who
covered it (app, model, self review or not). Once a finding has an entry below (fixed or rejected), remove it from
its review file; a deferred one stays there, named in the handoff. Delete a review file only when no finding is left
in it (never because new commits arrived). When adding commits for review with no review files left, reset this
file to its title and comment.
Lead response, one entry per finding; never leave a "Checked by" line empty:
## Lead response
<app>, <YYYY-MM-DD>.
### REVIEW-<app>-<model>-<time>.local.md (commits <hashes>)
- **1:** Fixed in <commit> | Rejected: <why> | Deferred: kept in the review file, named in the handoff's Next steps
  (or Blockers)
  - **Checked by:** <what you opened or ran, and what it showed; the scratchpad file used, if any>
-->

## Lead response
Claude Code (Opus 5.6), 2027-01-02.
### Set 2027-01-02 (skipped quests, pick-up order, known issue note): `592149f`, `09e992f`
Status: ended after round 2: clean
#### Findings so far
Round 1, Antigravity gemini-4-neon-high, 20270102-0126, on both commits; 6 findings and 1 question, all unique; all real, fixed in `53e53da` (1.24.1):
- 1 High, Horde Blackrock Spire: three boss steps shared by 4742 and 4903 kept the box of 4903 for who skipped it. Fixed: `Writer.has_box` splits such a step. 
  - **Checked by:** two tests that fail on `09e992f`; regenerated, only that guide changed.
- 2 High, `check_ready` no longer looked inside dungeons, as every step has `.isOnQuest` now. Fixed: the quests named in "*Also" are allowed by name, the exception is gone.
  - **Checked by:** new cases in its test; all guides pass the sharper check.
- 3 High, `check_audience` no longer saw two Enter steps in a row. Fixed: only steps for who did something in another guide count for nobody.
  - **Checked by:** a new test with both cases; all guides pass.
- 4 Medium, three tests missed cases. Fixed: a box needs the check of its own quest alone; the level tests run with the real steps too; a quest without a level counts as 0.
  - **Checked by:** the tests pass; the box test fails on `09e992f`.
- 5 Low, misleading message and no test in `check_quest_order`. Fixed, with a test.
  - **Checked by:** the test.
- 6 Low, README "Dungeon guides skip nothing". Fixed: "skip no gray quests"; the decision's line too.
  - **Checked by:** read.
- Question, what `#completewith` does when its labelled step is skipped: RestedXP compares step numbers (`currentStep > completewith`, GuideWindow.lua:711), so it only ends once the player is past that step. Safe.
Same mistake elsewhere: searched every use of `.isOnQuest`, `.isQuestTurnedIn` and `-ID` in the scripts; `run_errands` still finds its steps inside (4 errands checked).
Added to the set after round 1, asked for by the user: `896fc9a` (1.24.2), Cozy Sleeping Bag's own menu entry.
Round 2, Antigravity gemini-4-neon-high, 20270102-0140, on `53e53da` and `896fc9a`; every fix works and breaks nothing; 1 finding, unique:
- 1 Low, the test for boxes doesn't look at a plain "+Done". Real; fixed after the loop, as its rules say.
