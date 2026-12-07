# Preregistration: the bulk cell cap under the derived port placement

**Date:** 2026-12-07 · **Scope:** (a) comparison probe plus an exact bound; nothing wired. Owner card 14:42:20Z, "Both, cells first". Committed before any number was computed.

## Setting
On the one-density + octahedra + TF base, the bulk strong count at N = Z is 14.8 MeV per nucleon (`../strong_ground_state_placement/bulk_terms.out.txt`): edges 6.3 MeV, uncapped (share 1/2 in the bulk), and cells 8.5 MeV (faces 5.34, tetrahedra 1.62, hinges 0.50, octahedra 1.08), each cell weighted by the geometric mean of its vertex caps c_v = min(1, 3/deg v), which is 1/4 in the bulk (deg = 12).

What is derived (`docs/audits/2026-12-07-port-cap-spectral-measure.md`, `QOU/Nuclear/ThreeStrandPortCapDerivation.lean`): under P1 (one strand pair per bond), P2 (saturation) and P3 (permutation invariance), each vertex's per-bond occupancy is c_v; for two ends the joint occupancy of any placement is at most min(c_u, c_v) (`joint_le_left`, `joint_le_right`), the geometric mean is not a joint occupancy when caps differ (`geomean_not_joint`), and independent ends give the product.

## Bound stated before the run
The same argument holds for a k-vertex cell: the event "the cell is occupied at every vertex" is contained in each vertex's own event, so its probability is at most min over the cell's vertices of c_v. In the bulk every c_v = 1/4, so **no cell rule allowed by the placement can weigh a bulk cell above 1/4**, which is what the geometric mean already gives there. Prediction from this alone: no cap rule within P1–P3 closes any part of the bulk deficit.

## Arms (row base: `p_pref` placement, site-sum Coulomb, shell, minus the Pauli ladder; only the cell caps change)
* GM: geometric mean (production).
* MIN: min of vertex caps (the largest joint occupancy any placement allows).
* PROD: product of vertex caps (independent vertices).
* NONE: cap 1 on every cell. Diagnostic only: it breaks P1–P3, so it is not a candidate.

## Predictions
* P1: MIN ≤ GM for every nuclide; equal for nuclides whose cells all have equal caps.
* P2: MIN and GM have the same bulk coefficient (fit of strong/A on A^{−1/3}, N = Z, A = 120..428) to 0.01 MeV.
* P3: PROD binds far less than GM (bulk cells at (1/4)^k).
* P4: NONE over-binds the heavy band by more than +20 %.

## Bar
* **Pass** if MIN or PROD raises the heavy band (A ≥ 151) signed mean by at least 1 point over GM. Expected: fail, which closes the cell-cap route inside P1–P3.
