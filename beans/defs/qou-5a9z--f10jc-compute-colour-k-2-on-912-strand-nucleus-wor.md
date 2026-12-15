---
# qou-5a9z
$schema: bean/1.0.0
title: 'F10j(c) compute: colour k ≥ 2 on 9–12-strand nucleus words (provisional M, whole word)'
status: todo
type: task
parent: qou-mfx2
created_at: 2026-11-30T23:31:37Z
updated_at: 2026-12-15T12:20:00Z
---

Filed by F9 for F10 (lead request, 2026-11-30). F7's dense multiplicity-space engine is limited to k = 1 at n = 9–12 (Σdim³ 1.1e9 at n = 9, k = 2; 1.1e13 at n = 12, k = 2), and sparse apply is ~1.6e10 at n = 10, k = 2. Needed: a transfer-matrix contraction along the word (~L·Σ_J dim_J·(k+1) per basis vector of the smallest space) or a compiled backend, to reach K ≥ 3 for ³H/³He/⁴He so that the remainder (A+1)·Σ_{k>K} w_k falls below B. Status: F10j(c) is UNDECIDED (compute). At K = 1 the whole word is not pair-additive (⁴He/²H 2.80 vs the piece-local 6.00), but it binds less than the pair sum. Inputs: computations/probes/mtower/f10j_c_engine_probe.py, f10j_unframed_rerun_probe.py (PR #10540 @ c63da54e5).


## 2026-12-03 — parent repaired (stability hygiene, session_0151ZZJy1AVkFZ7kVUxgipSw)

Parent `qou-splp` -> `qou-mfx2`. The old parent `qou-splp` is a task; its parent `qou-mfx2` is the nearest epic. Same rule as the owner-approved 2026-11-22 cleanup in `qou-w3yy` (nearest legal ancestor; orphans to a topical epic). No content change.

## 2026-12-15 — reconciled and narrowed (milestone drain round 2, theme T3 option A, manager call; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Settled on main: F14d on main (PR #10700): corpus T(c,d) glues are indefinite (Lean); indefinite-glue probe is super-pairwise at 26/56 points but small, ⁴He/²H ≤ 6.95, and the stretch never binds ²H.
Still open: The colour k ≥ 2 run on 9–12-strand words still needs a transfer-matrix contraction (dense and sparse routes are too large). Option B of theme card T3 if wanted.
