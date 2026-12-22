---
# qou-ncyx
$schema: bean/1.0.0
title: 'Two LP-dual probes crash: deuteron LP lost its inactive channels under convention D'
status: in-progress
type: bug
parent: qou-5vkl
priority: normal
tags:
    - compute-accuracy
created_at: 2026-12-15T15:15:16Z
updated_at: 2026-12-22T10:08:38Z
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
