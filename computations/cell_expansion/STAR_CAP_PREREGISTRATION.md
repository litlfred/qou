# Star-cap reading of the three-strand port cap: preregistration

Written and committed before any number of this reading is computed. Owner tap 2026-12-11 16:16Z
("Derive star cap, report as reading"), following the Stokes-collapse tap of 16:14Z.

## Reading (no new constant)
Production weights every cell by the geometric mean of its sites' caps, cap_x = min(1, 3/deg_x)
(`QOU/Nuclear/ThreeStrandPortCapDerivation.lean`: the uniform average of three ports over the d faces
of x's dual cell gives occupancy 3/d, `occupancy_eq_cap3Strand`). The star-cap reading keeps the cap
and the cell weights and replaces the geometric mean by the arithmetic mean over the cell's sites:
edge (cap_u + cap_v)/2, face (cap_i + cap_j + cap_k)/3, tetrahedron (Σ cap)/4, hinge: the shared
edge's mean. Then each term is a sum of single-star terms, so every cell term lives inside one
vertex star (Lean, `cellTerm_star_local`). All caps are rationals, so the reading is exact: no
radicals. Coulomb, placement, labels and everything else are production's.

## What is reported
S1. Cell support on the ¹²C and ¹⁶O placements: the number of nonzero cell terms whose cluster is
    not inside one vertex star, for production (geometric) and for the reading (expected: 0).
S2. Binding on every AME2020 nuclide with A ≥ 2, reading vs production `b_pred_beta_MeV` (the
    tetrahedral arm): mean and median |relative error|, and the per-band (A ≤ 16, 17–56, 57–150,
    > 150) mean signed error. Reported as is. No bar; nothing is selected by the miss; nothing wired.
Inequality expectation (not a bar): arithmetic ≥ geometric mean, so the reading binds at least as
much as production cell by cell, with equality wherever all sites of a cell have the same degree.

# Amendment 1 (2026-12-11 16:17Z, before any number of this reading was computed)
The arithmetic mean above is withdrawn. `ThreeStrandPortCapDerivation.lean` proves a bond's joint
occupancy is at most each end's share (Fréchet, `joint_le_left/right`), and the geometric mean
breaks this for unequal shares (`geomean_not_joint`); the arithmetic mean is at least the geometric
mean, so it breaks it too. Owner tap 16:17Z, "Report both, choose neither": two admissible joint
rules, each applied to every cell (edge, face, tetrahedron; hinge uses its shared edge):
  R-prod  independent ends: the product of the vertices' shares (`joint_of_independent`);
  R-min   fully correlated ends: the minimum of the vertices' shares (the Fréchet maximum).
Both are rational, so exact. Each cell term then lives on the union of its vertices' stars
(`cellTerm_star_local`, indexed by cells). S1 is replaced by that statement; S2 is run for
production (geometric), R-prod and R-min, reported side by side. Nothing is chosen or wired.
