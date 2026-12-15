---
# qou-tcl2
$schema: bean/1.0.0
title: 'G2: block-dependent braid coefficient at level 3A (T(T+1) term)'
status: completed
type: task
priority: high
tags:
    - compute-accuracy
    - term-completeness
created_at: 2026-11-27T20:25:00Z
updated_at: 2026-12-15T17:30:00Z
parent: qou-tcl0
---

Closed form tr_M = τ_p^Z τ_n^N ∏ f_i and the Q-CLT proxy are log-linear in Z, N, interface counts: no dependence on the level-3A isospin block, so no T(T+1) term, no isobaric parabola (Q_β 0/1009 exothermic). Under convention D level 3A has 3A/2+1 nonzero blocks (19 at A=12), correcting the p(36) caveat in mass_table_comprehensive.py; evaluate block by block (character dims are ballot numbers).

2026-11-27: A-scaling follow-up in qou-o8lo / PR #9747 (T(T+1) coefficient = writhe/(N(N-1))).

2026-11-28 (merge-steward): Division-free `IsobaricBetaWritheCoulombStep.lean` + 80-dps composite beta^- benchmark probe landed on `origin/main` in PR #10000; open symmetry-energy scale items remain.

## Round-3 note 2026-12-15

Math: a binding / nuclear / EM-linking derivation item. Grouped on round-3 card R3-A (binding and nuclear derivation gaps) for the owner (round-3 sweep, thread "Drain figure and chore backlogs").

## Completed 2026-12-15 (round 3, R3-A re-check)
Evidence on origin/main: commit 64c1332e1ca6 (2026-12-08) lands `QOU.Nuclear.Level3ATwoRowIsobaricParabola` (0 sorry, `[CommRing R]`): two-row [3A−k,k] conjugate contents shift by −T(T+1)+T₀(T₀+1), blocks exhaust 2^{3A} states. ACCURACY.md Table 3.4b row "1D Ruled λ̄π Coulomb + Level-3A Two-Row Casimir + Λ_FCC Pauli Kinetic" lifts exothermic signs "from `0/1009` to `988/1009`" (conditional on the listed conjectures). The block-dependent T(T+1) term this bean asked for exists; its scale stays open on qou-o8lo and qou-tcl0.
