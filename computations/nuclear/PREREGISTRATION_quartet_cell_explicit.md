# Preregistration: the quartet (alpha) cell term computed explicitly (target 5, step 3)

Written and pushed before `quartet_cell_explicit_probe.py` exists. Backup option from
the target-5 card (owner's standing backup rule; coordinator relay 2026-12-29 19:43Z).
Issue #21591, PR #21598. Proposal source: accuracy map 2026-12-29 §6 row "Light vs heavy":
"Light nuclei sit below saturation, where the 4-strand quartet cell dominates. Compute the
quartet-cell term explicitly; light band should improve without moving the heavy band."

## What "explicitly" means here

The producer's strong energy is a sum over FCC cells (edges, faces, tetrahedra, hinges,
octahedra) of channel counts times derived weights, but at every A ≥ 5 it uses a smooth
projection `A(c0 − c1 A^{-1/3})` of those counts fitted to closures A ≥ 68. The tetrahedron
channel `St_tot` (weight `w_tet`, isospin factor `uc²`) is the quartet cell: four sites,
two F-labels times two spins. Computing it explicitly means taking the exact count on the
A-site FCC ball, with the producer's own site ordering (`build_fcc_shell_ordering`,
radial shells, compact fill by most contacts; owner card 2026-12-04), at every A, instead
of the projection. No new weight, no new placement rule; the ordering is the producer's.

## Arms (all without recoil, i.e. on L1; heavy A ≥ 151 untouched by construction)

| arm | exact channels | range |
|---|---|---|
| E0 | none (= L1) | — |
| E1 | quartet cell `St_tot` only | 5 ≤ A ≤ 16 |
| E2 | all six channels | 5 ≤ A ≤ 16 |
| E3 | all six channels | 5 ≤ A ≤ 44 |
| E4 | quartet cell only | 5 ≤ A ≤ 44 |

## Predictions

- F1: E1–E4 heavy band (A 151–270) equals E0's exactly (structural check).
- F2: E2 light band (A 2–16 median) at least 1 pt below E0 (8.29 %).
- F3: E1 gives at least half of E2's light improvement (the quartet cell dominates).
- F4: no arm meets target 5 (heavy stays at 0.39 %).
- F5: E3 band A 17–56 below E0's (1.011 %).

If F2 and F3 hold, the explicit quartet cell is a candidate light-band term; the heavy
band still needs its own term (step 2 showed the recoil cannot be it).
