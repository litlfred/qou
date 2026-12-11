# The bulk cell cap is already at the ceiling the port placement allows

**Date:** 2026-12-07 · **Scope:** (a) comparison probe plus an exact bound; nothing wired · Owner card 14:42:20Z, "Both, cells first" · **Preregistration:** `computations/probes/strong_cell_cap/PREREGISTRATION.md` (commit 0437670ec, before any number) · **Probe:** `probe.py`, witness `strong-cell-cap.witness.json`.

## Result
Under the derived port placement (P1 one strand pair per bond, P2 saturation, P3 permutation invariance; `QOU/Nuclear/ThreeStrandPortCapDerivation.lean`), a cell can be occupied at all its vertices with probability at most the smallest vertex cap: the joint event lies inside each vertex's own event. This is the k-vertex form of `joint_le_left` / `joint_le_right`. In the bulk every vertex has degree 12 and cap 1/4, and production's geometric mean also gives 1/4 there. **So no cell rule allowed by the placement can raise bulk binding, and the cell-cap route cannot close the heavy shortfall.** Bar failed, as predicted.

The scoring adds a second fact. Where a cell's vertex caps differ (near the surface), the geometric mean is above the minimum, so production credits surface cells beyond what any placement allows. Replacing it with the largest allowed rule (MIN) costs 10.5 points on the heavy band.

| cell rule (row base + Pauli ladder) | mean | A ≤ 16 | 17–56 | 57–150 | ≥ 151 | fit "bulk" N = Z (diag.) |
|---|---|---|---|---|---|---|
| GM, geometric mean (production) | 7.21 % | −7.9 | −2.3 | −6.3 | −8.2 | 14.82 |
| MIN, largest allowed joint occupancy | 18.68 % | −22.3 | −18.0 | −18.5 | −18.7 | 14.61 |
| PROD, independent vertices | 73.81 % | −52.2 | −59.1 | −71.7 | −81.8 | 6.77 |
| NONE, cap 1 (breaks P1–P3; diagnostic) | 157.2 % | +45.0 | +106.1 | +150.3 | +185.8 | 39.95 |

| prediction | outcome |
|---|---|
| P1 MIN ≤ GM for every nuclide | held |
| P2 MIN and GM have the same fitted bulk coefficient to 0.01 MeV | **failed as worded**: 14.61 vs 14.82. In the true bulk they are equal (both 1/4); the fit over A = 120..428 still mixes in surface cells, and MIN's larger surface coefficient (20.4 vs 16.1) leaks into the intercept. The fit is a float64 diagnostic (`np.polyfit`) |
| P3 PROD far below GM | held |
| P4 NONE over-binds heavy by more than +20 % | held: +186 % |
| Bar: MIN or PROD raises heavy ≥ 1 point | **failed** (both lower it) |

## What this says
1. The heavy shortfall is not a cap problem. The bulk cells already get the most the placement allows.
2. Production's geometric-mean cell rule is itself outside the placement picture at the surface, and it hides about 10 points of heavy binding that a placement-consistent rule would remove. That makes the bulk deficit larger, not smaller, once the rule is made consistent.
3. With placement and caps closed, the bulk shortfall has to come from the cell weights themselves (b ρ_{q,1}^k per k-cell, b ρ^4 per octahedron) or from the edge share in the bulk (1/2), or from a term the count does not yet have.

## Literature
Fréchet–Hoeffding upper bound: a joint probability is at most the smallest marginal (Nelsen 2006, §2.5), already cited by the port-cap audit. No new paper ingested.
