# Preregistration: why the mixed-cell counts have no volume T_z^2 curvature at A >= 91 (bean qou-o16c)

Written and committed before any count is run. Scope (a); nothing wired; no empirical input (AME is never used here: this probe is model-internal counting).
Follow-up to PR 12345 (`docs/audits/2026-12-06-heavy-asymmetry-a-shape.md`), where tetrahedra carry about half and faces a third of the model's falling c2*A.

## Literature first (context only)
Lattice-gas / Ising pair-counting derivation of the symmetry energy: with pair bonds and RANDOM isospin mixing the unlike-pair count is bilinear Z*N/A, giving
the volume (N-Z)^2/A term (Bethe-Weizsaecker as a mean-field of bond counts); an ORDERED sublattice assignment (NaCl/CsCl-like) makes the unlike-bond count linear in Z until the
sublattice is exhausted (antiferro order; Ising and Heisenberg antiferromagnet ground states). Wigner 1937 supermultiplet. No number from these enters.

## Structure read from the code (to be verified, not assumed)
`p_pref` = FCC sites with parity (x%2,y%2,z%2) in {(0,0,0),(1,1,0)}, i.e. all sites in the even-z (001) square layers; `n_pref` = the odd-z layers.
For Z <= |p_pref| protons fill p_pref in radial order and every n_pref site is a neutron.
Hypothesis H: every FCC tetrahedron has two sites in an even layer (an in-plane nearest edge) and two in an adjacent odd layer, so a tetrahedron is mixed (exactly two protons)
iff its even-layer edge has both ends protons: n_mix_tet = 2 e_pp, with e_pp the number of in-plane nearest edges inside the proton set. Each such edge lies in 4 triangles, and
n_mix_face = sum over protons of (triangle degree) - 4 e_pp (faces with 2 protons are double counted). Interior: e_pp ~ 2Z (square lattice 2 edges per site), so all counts are LINEAR in Z.
Curvature in T_z then only comes from the perimeter of the proton set: e_pp = 2Z - P(Z), P ~ perimeter ~ Z^(1/2) per layer, ~ Z^(2/3) summed over layers of a ball.

## Predictions (before running)
* P1 Exact identity on the production complex for A in {60, 121, 201} and all Z <= |p_pref|: n_mix_tet(Z) = 2 e_pp(Z) (cap-free counts), up to the complex's boundary cut. Held if it holds for >= 95 % of (A,Z).
* P2 e_pp(Z) = 2Z - P(Z) with P(Z) fitted to a power law in Z gives exponent in [0.5, 0.75] per A (surface-like), and the second difference in Z of n_mix_tet at fixed A is negative and falls as roughly A^(-1/3) relative to A-linear growth (c2*A ~ A^(2/3) in magnitude is NOT expected; the measured c2*A of tets falls 18.3 -> 1.1).
* P3 The cap-weighted tet curvature c2*A (as in PR 12345) is reproduced by the unweighted mixed-count curvature times a mean cap weight within 25 % in each band: caps do not create volume curvature.
* P4 For a random (not sublattice) isospin placement of the same Z at the same A, the mixed-tet count is bilinear: second difference in Z about -C(A) with a volume-sized |c2*A| (> 5x the sublattice value at A >= 91). This identifies the sublattice order, not the tetrahedron weights, as the cause of missing volume asymmetry.
* P5 Nothing is selected by closeness to AME; this is a mechanism statement. Whether random placement is physically right is a placement question for the owner, not claimed here.

## Reporting
Failures first; counts unweighted and cap-weighted both; say which placement (production radial sublattice vs random draw, fixed seed, mean over 20 draws).

## Addendum, written after run 1 (reported honestly) and before run 2
Run 1 (T_z >= 0 only, Z from 0.3A to A/2; witness `mixed-cell-counting.witness.json`) FAILED P1 (identity n_mix_tet = 2 e_pp held 0/145: boundary edges lie in 1 tet, 38 of 87 at A = 121;
at Z = |p_pref| every one of the 136 tets IS mixed, so the exact statement is "mixed iff the even-layer edge is all-proton", not 2 e_pp) and P4 (random placement is NOT 5x more curved: -2.7 vs -4.4 at A = 201).
Run 1 also did not use the real chains' Z ranges, so it cannot be compared with the PR 12345 band medians. New hypothesis H2, to be tested in run 2:
the mixed-tet and mixed-face counts are a PEAK at N = Z (Z = |p_pref|, all tets mixed) and one-sided linear away from it, so a quadratic fit sees curvature only on chains that
STRADDLE N = Z (light, T_z changes sign) and almost none on one-sided heavy chains (T_z > 0 throughout, since A >= 91 AME chains never reach N = Z): the model's curvature is the cusp, not a volume term.
Run 2 uses the Z set of every AME odd-A chain (from `binding_error_budget/rows_cache.json`), odd A sampled A = 17, 25, ..., 249, the production radial complex.
* Q1 Cap-weighted tet energy c2*A from the recomputed counts reproduces the PR 12345 per-band medians (-18.3, -9.05, -2.23, -1.10) within 15 % (a validation of the counting code, not a result).
* Q2 One-sided chains (min T_z >= 1) have |c2*A| of mixed-tet count at least 3x smaller than straddling chains of comparable A; the count c2*A falls with A because the share of straddling chains falls, not because of surface/volume.
* Q3 Within a straddling chain the count kink at Z = |p_pref| accounts for more than 70 % of the quadratic coefficient: replacing the quadratic by [1, T_z, |T_z|] fit leaves c2 under 30 % of the quadratic value.
Failure of Q2 or Q3 would send the explanation back to perimeter/surface (run 1 H).
