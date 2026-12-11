---
# qou-gp24
$schema: bean/1.0.0
title: 'DP-10 Survey refresh: re-runnable count of Lean files dividing by n! over ℚ/ℝ'
status: completed
type: task
priority: low
tags:
    - constructive
    - divided-powers
created_at: 2026-11-29T14:24:44Z
updated_at: 2026-12-07T03:47:41Z
parent: qou-ifwe
---

Turn the 2026-11-29 survey (57 files) into a re-runnable count so the milestone has a number that goes down. Exclude finite-ratio and growth-bound files by list. Report-only, no gate.


- **2026-12-01 (`17:07 EST` Owner Milestone Consolidation):** Re-parented from retired milestone `qou-b86f` onto unified milestone **`qou-ifwe`**.


- **2026-12-03T13:23Z (session_0151ZZJy1AVkFZ7kVUxgipSw):** `scripts/divided-power-survey.py` + `scripts/divided-power-survey-exclusions.json` on `claude/constructive-divided-powers-2026-12-03`. Report only. A file counts when a non-comment line divides by a factorial (operand-aware, `![` vector notation not a factorial) and the file names a field. Measured on main 7d3442341: **49 match, 29 excluded by list (11 finite ratios, 11 QOU/Transcendental by prefix, 4 growth bounds, 2 ℚ-bridges, 1 numeric identity), 20 counted.** Not comparable to the 2026-11-29 figure of 57: that survey's method is not on disk (/mnt/project-files/lepton-ratio-2026-11-29 absent here). The exclusions were classified by me from the matching line and are open to review. Done when the PR lands.

- **2026-12-07 (session_01Qmmkt7b4Fs8C9ztoj6BeGR):** Verified on main: scripts/divided-power-survey.py is a strict lean-qa ratchet (--check), at 0 files in baseline scope; status was stale at todo.
