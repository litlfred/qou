---
# qou-g158
$schema: bean/1.0.0
title: Read the 232 class-D NARROW witness-copy findings
status: completed
type: task
tags:
    - reorg-2026-10-04
created_at: 2026-10-04T15:10:19Z
updated_at: 2026-12-26T14:20:00Z
parent: qou-9nnz
---

Extracted 2026-10-04 from the prose of session log `qou-psjm` (work had no bean).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8345, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## Round-3 note 2026-12-15

Exact-arithmetic or witness-hygiene drain: non-math, but multi-file. Grouped on round-3 card R3-C (witness and exact-arithmetic drains), which asks how much agent time to spend (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-C re-measure 2026-12-15
Not re-measured this round (needs its own detector run or a full re-run); stays todo. See /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/drains-report.md.

## 2026-12-19 closed (copied 2026-12-26 from commit 58ef1eac62)
PR 15870 merged: the three probes read their reference values from witnesses. The one stale copy left (BASELINE_N4_ppQ in qbeta_closed_form_wiring_n4_to_n10.py) is recorded in docs/audits/2026-12-19-witness-copy-class-d-read.md.
