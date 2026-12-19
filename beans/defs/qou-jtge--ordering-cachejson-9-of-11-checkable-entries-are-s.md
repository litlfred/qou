---
# qou-jtge
$schema: bean/1.0.0
title: 'ordering-cache.json: 9 of 11 checkable entries are stale, and a plain re-run TRUNCATES it 270 to 11'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-16T02:59:18Z
updated_at: 2026-12-19T17:50:00Z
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

## 2026-12-19 closed (thread "Re-home orphan beans")

**The "9 of 11 stale" finding is an artifact, not staleness.** A fresh run differs because the Rust route is broken: `hecke_rust_bridge.compute_nucleus` never returns an ordering. The run therefore falls back to sorted `[1]*Z+[0]*N` and compares that with the committed search results. The bridge defect is filed separately as **qou-du82**.

**Measured against the current exact search (convention D).** I re-ran `HeckeEngine.ground_state_ordering`, which is exhaustive over all C(A, Z) placements, on every cache entry with C(A, Z) ≤ 20000. **All 16 match the committed cache byte for byte**. These are every entry up to ⁸O-16 (²H, ³He, ⁴He, ... ¹⁶O, including 6,6 / 6,8 / 7,7 / 8,8). 0 differ.

- **The other 254 entries cannot be re-derived in the tree:** no producer of them exists. The Rust ground-state search that wrote them is gone; the cache was last written in d27b002745 (2026-06-15, a move). Above 5000 orderings, `ground_state_ordering` uses an alternating heuristic, not a search, so disagreeing with it is no evidence either way.
- **Truncation:** `warm_cache` only fills missing keys. Nothing in the tree rewrites existing entries, so the 270 → 11 loss happens only if the file is deleted first. Do not regenerate by deletion; this note leaves the file unchanged.
- **Consumers:** `hecke_core_legacy.compute_phi1` (via get_ordering) and `ground_state_ordering_a3_probe` (reads the file). Both read the committed entries, which are verified wherever verification is possible.

No change to ordering-cache.json or ordering_cache.py. A per-entry provenance guard is not needed for the 16 verifiable entries, and it cannot be built for the 254 because there is no producer to hash.
