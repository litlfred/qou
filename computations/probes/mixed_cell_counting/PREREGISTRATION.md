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
