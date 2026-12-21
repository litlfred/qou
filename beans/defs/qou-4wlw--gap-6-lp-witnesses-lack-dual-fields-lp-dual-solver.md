---
# qou-4wlw
$schema: bean/1.0.0
title: 'GAP: 6 LP witnesses lack dual fields; lp_dual_solver lacks Gx>=b form'
status: in-progress
type: task
priority: normal
created_at: 2026-12-04T07:53:56Z
updated_at: 2026-12-21T12:10:00Z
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
