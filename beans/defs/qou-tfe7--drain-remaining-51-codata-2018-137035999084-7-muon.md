---
# qou-tfe7
title: Drain Remaining 51 CODATA-2018 137.035999084, 7 Muon 137.035944, and 17 pyhecke Float64 Constants Across Compute Scripts
status: todo
type: task
priority: normal
tags:
    - compute-accuracy
created_at: 2026-11-19T07:31:23Z
updated_at: 2026-12-19T03:55:24Z
parent: qou-3l2l
---

Granular sub-issue of qou-3l2l (G5). Drain remaining 51 CODATA-2018 137.035999084 literals, 7 muon-anchor 137.035944 literals, and 17 pyhecke float64 constants across computations/ scripts to enforce 50-dps canonical substrate precision.

## 2026-12-15 — reconciled (milestone drain round 2, qou-sfms, batch decay-mass-errors)
Checked against origin/main: not completed and not superseded. Where this bean's last progress came from a batch PR closed unmerged (2026-11-20 triage, #8531, or the 2026-11-29 reset), its Lean files and probes are not on main (checked by path). Stays todo. Grouped under drain theme T2-anchors-literals (theme cards in /mnt/project-files/milestone-drain-2026-12-15/batch-decay-mass-errors-cards/).

## Round-3 note 2026-12-15

Exact-arithmetic or witness-hygiene drain: non-math, but multi-file. Grouped on round-3 card R3-C (witness and exact-arithmetic drains), which asks how much agent time to spend (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-C re-measure 2026-12-15
Re-measured on main (*.py under computations, tools, scripts): CODATA-2018 137.035999084 in 26 files (was 51), muon 137.035944 in 5 files (was 7). Not closed.



## 2026-12-19 (thread Drain witness hygiene beans, PR #15771)
Muon 137.035944 literals now only in comments. 137.035999084 (CODATA 2018 Cs recoil) is a declared deliberate choice in experimental_constants.py:280; changing it is an owner call.
