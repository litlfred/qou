---
# qou-ncyx
$schema: bean/1.0.0
title: 'Two LP-dual probes crash: deuteron LP lost its inactive channels under convention D'
status: completed
type: bug
parent: qou-5vkl
priority: normal
tags:
    - compute-accuracy
created_at: 2026-12-15T15:15:16Z
updated_at: 2026-12-22T12:40:37Z
---

Two probes read the deuteron LP dual from computations/deuteron-real-sdp.witness.json and crash on main:
- computations/probes/lpdual_active_set_vs_edge_set_negative.py (ValueError: min() of an empty inactive set)
- computations/qbeta/qbk2_reeb_vs_lp_dual_active_channel.py (mpf format crash; its 'inactive (y_star=0)' reading is also void)

Cause: commit ade023a385 (2026-08-26, bean qou-tmou, excise convention C from the deuteron dual) changed the LP's active set from [0,1,2,3,4,7,9] (4 inactive: [3,2,1], [3,1,1,1], [2,2,1,1], [1^6]) to all 11 channels active. The probe witnesses (2026-07-18, 2026-08-15) predate it, so they record the convention-C active set and have been stale since.

First attributed to #14420 in a message on 2026-12-15; that was a shallow-clone artefact, corrected here.

Re-reading what each probe tests under convention D is a content question; the probes are left alone. Found during the f7af LP-dual migration (#14765).


Related: qou-tmou (the change that caused it).

## Filed 2026-12-15

Filed under milestone qou-5vkl (Stability (a crashing probe)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").

## 2026-12-22 — claimed (thread "Drain the stability backlog chores", lane D of milestone drain qou-sfms)

Re-measuring on current main.

## 2026-12-22 — re-measured: the crash is gone; what is left is a content question (lane D, qou-sfms)

On qou main `11ee557d6c` both probes run to exit 0:

- `computations/probes/lpdual_active_set_vs_edge_set_negative.py` → *"VERDICT: NEGATIVE — NO connection."*
- `computations/qbeta/qbk2_reeb_vs_lp_dual_active_channel.py` → *"VERDICT: CONFIRMED (multi-channel) … the LP-dual has 10 active blocks"*.

The crash went away with `63f7ab425b` (2026-12-15, *"Deuteron phase B: exact equality-row LP; fix the string-chi crash"*, #14765), which re-ran the deuteron LP with an exact solver. The active set is now 10 of 11 blocks; the only inactive block is `[5,1]`.

What is left is not a crash:

- Both committed witnesses predate that change and move on re-run (82 and 155 changed lines).
- The qbk2 probe's re-run verdict contradicts its own data. It says *"[5,1] IS one of the active channels (y_star=0.000>0)"* and *"inactive blocks (including the LARGEST, [3, 2, 1] dim 16)"*, while the new witness lists `inactive_blocks = [[5, 1]]`. Under the current LP, the probe's claim that the qbk2 correction sits on an active `[5,1]` channel no longer holds.

Re-reading what each probe tests under convention D is a content question. It goes to the owner on a card (thread "Drain the stability backlog chores"); the probes and witnesses are not changed here.

2026-12-22: on owner card "Fix three stale stability probes" in thread "Drain the stability backlog chores".

2026-12-22T10:55Z: owner chose "Fix all three". PR #17187 (issue #17186), head b148a22189, with the merge steward. Completes on merge.

2026-12-22: PR #17187 merged (owner card "Fix all three"). Status → completed.
