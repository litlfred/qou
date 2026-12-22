---
# qou-4wlw
$schema: bean/1.0.0
title: 'GAP: 6 LP witnesses lack dual fields; lp_dual_solver lacks Gx>=b form'
status: completed
type: task
priority: normal
created_at: 2026-12-04T07:53:56Z
updated_at: 2026-12-22T12:50:00Z
parent: qou-9nnz
---

Validator flags 6/32. Not re-routable: forms min t.x s.t. Gx>=Gv (4 probes), knapsack (benzene_assembly_spine), mixed bounds (collision_lagrangian_height_probe). Options: emit duals from existing solves (and mpmath), or extend lp_dual_solver. See .claude/agent-memory/compute-precision-auditor/lp-dual-validator-flags.md.
Source: docs/audits/2026-12-04-gg-derivation-chain-red-team.md (red team 2026-12-04, PR 11213).


## 2026-12-15 — round 3 slice 01 triage (thread "Probe lattice stiffness and anisotropy")
Status unchanged. Math or content, not a chore. Precision/witness-hygiene group: card "Drain the mechanical precision beans now as non-math PRs?" posted in the thread (rec. A; ep6t, fiiz, cd2y stay owner-gated).


## 2026-12-15 — precision drain pass (thread "Probe lattice stiffness and anisotropy")
Not drained in this pass: the 6/32 validator named here was not found on main under that name (the source audit docs/audits/2026-12-04-gg-derivation-chain-red-team.md is not on main), and scripts/lp-dual-backend-check.py needs scipy, which this container lacks. The next agent should name the validator script in this bean first.

## 2026-12-21 claimed (thread "Work the backlog, lane 1 of 3")
Validator is computations/lp_dual_witness_validator.py (run with PYTHONPATH=../tools/pyhecke/python:../tools/qou-substrate/python from computations/). Live count on main 0017a91afe: 5/26 flagged (binding_lp_with_inter_nucleon_bonds, binding_window_is_a_dual_vertex_hysteresis, collision_lagrangian_height, nfold_ip_coupling_duality_gap, which_functional_the_substrate_extremises). Plan: a generic dual-extraction helper for scipy HiGHS results in pyhecke.lp_dual_solver, called by each probe.

## 2026-12-21 scoped, claim released (thread "Work the backlog, lane 1 of 3")
Measured on main 0017a91afe. The validator is `computations/lp_dual_witness_validator.py` (run from `computations/` with `PYTHONPATH=../tools/pyhecke/python:../tools/qou-substrate/python`). Live: 26 flagged, 5 missing duals, all flagged on the script (`from scipy.optimize import linprog`):
- binding_lp_with_inter_nucleon_bonds_probe, binding_window_is_a_dual_vertex_hysteresis_probe, nfold_ip_coupling_duality_gap_probe, which_functional_the_substrate_extremises_probe: all solve the SAME form, `min c.x s.t. G x >= G v, x >= 0` (the "gram-cover" form; no net row, so `y0_star` has no meaning there). Each runs in under 1 s.
- collision_lagrangian_height_probe: a mixture LP (sum x = 1) that ALREADY certifies its dual in mpmath (`mu_star`, `g_star`, `certificate.primal_value`, `bound_gap`); it only lacks the standard field names. y0_star = g_star (normalisation row), y_star = mu_star, active_set = support, dual_obj = g_star, duality_gap = bound_gap. Re-run costs ~4 min (232 s recorded).

Why this is not a drive-by: emitting duals straight from the scipy solves means recording `backend: scipy-highs`, which the validator's float64-backend gate FAILS as a new f64 solve (dropping the field to dodge it is the laundering that gate's exemption list forbids). So the gram-cover fix needs either (a) a `solve_gram_cover_lp` in `pyhecke.lp_dual_solver` with a clarabel-MPFR or mpmath-KKT path, plus `verify_dual_present` accepting `lp_form: "gram-cover"` without `y0_star`; or (b) a measured `F64_BACKEND_EXEMPT` entry per probe. binding_window's subject IS dual-vertex degeneracy, so a KKT refinement must handle non-square active systems. The collision probe can be fixed alone by renaming (no new solve).

## 2026-12-21 PR #16860 (head ef18632a5e01472b5481fe8d086027f59c04c6f9)
solve_gram_cover_lp (mpmath two-phase simplex, 50 dps, backend mpmath-simplex) + verify_dual_present accepts lp_form gram-cover without y0_star. Four gram-cover probes record lp_duals; validator 5 -> 1 missing, no new f64-backend failure. Left: collision_lagrangian_height_probe (mixture LP, float-seeded certificate; needs the mixture form re-solved exactly, ~4 min probe). Keep this bean open for that one after #16860 merges.

## 2026-12-21 PR #16860 merged; claim released
4 of 5 done. Remaining: collision_lagrangian_height_probe (mixture LP; re-solve exactly as gram-cover with the sum-x=1 row split into two inequalities, y0_star = y[>=1] - y[<=1]). Free to take.

## 2026-12-22T09:25Z claimed (thread "Work the backlog, lane 1 of 3 (evening)")

## 2026-12-22T09:55Z (thread "Work the backlog, lane 1 of 3 (evening)")
collision_lagrangian_height solved exactly: certified primal = dual to better than 1e-50, multipliers unique, all landscape conclusions unchanged. `python3 lp_dual_witness_validator.py`: all 25 flagged witnesses include LP dual. The gram-cover solver now works at 2 dps + 10 digits (at dps + 10 it lost 38 digits on nearly equal rows and could report "unbounded"). Close when the lane 1 maintenance PR merges.

## 2026-12-22: PR #17241 opened (issue #17240)
Carries the fix described above; handed to the merge steward.

## 2026-12-22: closed
PR #17241 merged.
