---
# gpwr
$schema: bean/1.0.0
title: Regenerate GP-derived exploratory witnesses after the qou-b2ie GP fix (needs pyhecke_native wheel; canonical chain confirmed clean)
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-18T01:30:00Z
updated_at: 2026-12-20T13:05:00Z
parent: qou-5vkl
---

## Context

The Geck–Pfeiffer cyclic-shift completion (bean `qou-b2ie`, merged) fixed
`chi_lambdas_via_gp` / `chi_q_via_gp`, which previously returned WRONG χ on
some long braid words (stalled reduction). Witnesses produced by the pre-fix
GP path should be regenerated to confirm/replace their values.

## Blast-radius audit (2026-07-18, in-sandbox checkcorpus)

**Certified chain — CLEAN (no action).** `canonical_tr_m_via_chi_cache.py`
and `chi_at_q0_via_hoefsmit_mpfr.py` do NOT call the GP path (seminormal
throughout) — confirmed by grep. All canonical binding / L1 / L2 witnesses
are unaffected.

**At-risk = exploratory only (regenerate to confirm).** Committed
GP-derived witnesses, none wired to a dashboard:
- `computations/deltalambda/he4-binding-k-averaged-interface.witness.json`
- `computations/deltalambda/he4-binding-k-fingerprint-stage1.witness.json`
- `computations/deltalambda/he4-binding-k-presentation-correction.witness.json`
- `computations/deltalambda/he4-binding-k-stage2.witness.json`  (this probe
  already CAUGHT the bug and rebuilt on seminormal; low risk)
- `derived-chi-catalogue*.witness.json` set (exploratory χ catalogue)

## Why not done here

Regeneration requires the `pyhecke_native` wheel (maturin build), unavailable
in this sandbox. Run in a dev/CI env: rebuild the wheel, re-run each producer
`2>&1 | tee /tmp/<script>.log` per the long-compute logging discipline, and
diff the witness. Each GP result can be pre-screened for free with the new
`pyhecke_native.chi_gp_trivial_rep_consistent(n, word)` (χ_[n]=q^writhe).

- **Round 95 PR (`litlfred/qou#8505`)**: Formalized `CyclicShiftExploratoryWitnessLedger`, `canonicalCyclicShiftExploratoryWitnessLedger`, `cyclic_shift_witness_quadratic_balance`, `cyclic_shift_witness_diff_sq_nonneg`, and `cyclic_shift_exploratory_recovery` in `QOU.Foundations.CyclicShiftExploratoryWitnessAuditInteriorMaximumConeObstructionAnchorScriptlessWitnessPartitionSlugDriftDuplicateReconciliationDualCrystalProgressLogging` with 80-dps witness (`HEAD = 420a7c37f74e9880c86f0d911e737f7383abb435`, `scriptCommitSha = d704f443921c13d8784b9596ab759935d4d924a5`, `scriptHash = 4eb2afa633ca8746d20ab0222a78a41d73e277dc6132a4d1b3d4f66a6a76f479`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work; its last in-progress note names a batch-round PR that was closed unmerged on 11-20/11-27, so that work is not on main. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## Round-3 note 2026-12-15

Exact-arithmetic or witness-hygiene drain: non-math, but multi-file. Grouped on round-3 card R3-C (witness and exact-arithmetic drains), which asks how much agent time to spend (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-C re-measure 2026-12-15
Not re-measured this round (needs its own detector run or a full re-run); stays todo. See /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/drains-report.md.

## 2026-12-20 claimed (thread "Drain the stability backlog chores")
pyhecke_native is built in this container (chi_gp_trivial_rep_consistent present). Re-running the pre-fix GP witnesses.

## 2026-12-20 completed: the pre-fix GP witnesses reproduce with the fixed GP (thread "Drain the stability backlog chores")
Measured on origin/main d50adb012f in a detached worktree, with pyhecke_native built from crates/pyhecke-native (the fixed Geck–Pfeiffer path).
- Of the witnesses this item names, only three predate the qou-b2ie fix (2026-07-18): derived-chi-catalogue-bridge-factor-omega (2026-07-06), derived-chi-catalogue-matrix-m-mu-n-prototype (2026-06-08) and derived-chi-catalogue-production-wire-demo (2026-07-07). The four he4-binding-k witnesses and the other derived-chi-catalogue witnesses were all computed after the fix (2026-08-02 to 2026-12-19).
- Re-ran the three producers. Compared every field except provenance: no data value changed. The only differences are timing (wire-demo speedup 5284.8x -> 5095.5x, a wall-clock ratio), the Python version string and a new invocation block. bridge-factor-omega's one assertion fails on main and on the re-run alike (6 pass / 27 fail held-out cross-validation; a recorded negative result).
- Nothing to commit: regenerating would change only timestamps and timings.
