---
# qou-jtge
$schema: bean/1.0.0
title: 'ordering-cache.json: 9 of 11 checkable entries are stale, and a plain re-run TRUNCATES it 270 to 11'
status: in-progress
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-16T02:59:18Z
updated_at: 2026-12-15T13:00:00Z
parent: qou-5vkl
---


## Measured 2026-08-16 — two separate problems, and the second is a trap

Found via the `resume-cache-unvalidated` axis and the delete-and-re-run test
that resolved `qou-7bv5`.

**1. It is stale.** `ordering_cache.py` resumes from `ordering-cache.json` with
no guard of any kind — no q₀, no source hash. Of the 11 entries a fresh run
recomputes, **9 differ** from the committed values.

**2. A plain re-run TRUNCATES it, 270 → 11.** This is the part to be careful
with. The committed cache holds **270** keys; `ordering_cache.py`'s warm path
covers **11 nuclei**, so deleting and re-running produces an 11-key file and
silently drops 259 entries. I restored the committed file rather than commit
that, and verified it byte-identical to HEAD.

So the obvious repair — delete and re-run, which was correct for the deuteron χ
cache — is **wrong here** and would destroy data.

## How to attack

* Do **not** regenerate by deletion. Establish first which of the 270 keys are
  reachable from a producer at all; 259 of them are not produced by the default
  warm path and may be orphaned by an earlier, wider sweep.
* Add a guard so stale entries are discarded per-entry rather than wholesale —
  the shape `chi_at_q0_via_hoefsmit_mpfr` uses (compare a stored provenance key,
  discard on mismatch) rather than the all-or-nothing delete.
* Then regenerate the 11 warm entries and re-check the other 259 against
  whatever produced them.

**Consumers first.** Before any of that, grep what reads `ordering-cache.json`
and whether the 9 changed entries feed anything committed. The staleness is
established; the blast radius is not.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-22T09:25Z claimed (thread "Work the backlog, lane 1 of 3 (evening)")
