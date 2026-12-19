---
# qou-g158
$schema: bean/1.0.0
title: Read the 232 class-D NARROW witness-copy findings
status: completed
type: task
tags:
    - reorg-2026-10-04
created_at: 2026-10-04T15:10:19Z
updated_at: 2026-12-19T15:32:00Z
parent: qou-9nnz
---

Extracted 2026-10-04 from the prose of session log `qou-psjm` (work had no bean).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8345, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## Round-3 note 2026-12-15

Exact-arithmetic or witness-hygiene drain: non-math, but multi-file. Grouped on round-3 card R3-C (witness and exact-arithmetic drains), which asks how much agent time to spend (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-C re-measure 2026-12-15
Not re-measured this round (needs its own detector run or a full re-run); stays todo. See /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/drains-report.md.

## 2026-12-19 — read done (Re-home orphan beans thread)

Re-measured on main: **32 NARROW in 24 files**, down from 232. Routine work drained the rest. I read all 32; the classification is in `docs/audits/2026-12-19-witness-copy-class-d-read.md` (PR 15870).
- **Fixed in PR 15870: 4 real copies.** Three probes now read the producer's witness instead of a typed value. The audit drops to 28.
- **Stale copy, left for the probe's owner: 1.** The N=4 baseline in `qbeta_closed_form_wiring_n4_to_n10.py` is no longer in its source witness.
- **Not defects: 27.** 13 are circular matches against audit witnesses that harvest literals from code. That group is a scanner false-positive class; teaching the scanner to skip it is follow-on work, not done here.

Close this bean when PR 15870 merges. The read is complete.

## 2026-12-19 closed

PR 15870 merged: the three probes read their reference values from witnesses. The one stale copy left (BASELINE_N4_ppQ in qbeta_closed_form_wiring_n4_to_n10.py) is recorded in docs/audits/2026-12-19-witness-copy-class-d-read.md.
