# Why the model's cell terms have no volume asymmetry curvature at A >= 91 (bean qou-o16c; follow-up to PR 12345)

Scope (a), model-internal counting, nothing wired, no empirical input (AME enters only as the list of Z values each isobar chain has, and in the comparison numbers quoted from PR 12345).
Preregistration (committed before each run, run-1 failures recorded in its addendum): `computations/probes/mixed_cell_counting/PREREGISTRATION.md`.
Probes and witnesses: `mixed_cell_counting_probe.py` (run 1), `mixed_cell_chains_probe.py` (run 2), mpmath 30 dps, no float64. Production radial FCC complex, w_tet = 3.393 MeV, w_face = 2.780 MeV.
**Coulomb is not involved here (strong part only).**

## Literature
Lattice-gas pair counting for the symmetry energy (random mixing gives bilinear unlike-pair counts, hence (N-Z)^2/A; ordered sublattices give linear counts), Wigner 1937 supermultiplet cusp, Ising/Heisenberg antiferromagnet ground states. Context only.

## Structure read from the code and checked
`p_pref` is the set of FCC sites with even z, so protons fill alternate (001) square layers, and every neutron-only layer is the odd z. Every FCC contact tetrahedron has two sites in one layer and two in the adjacent layer (checked: the production complex at A = 121 has all 136 tetrahedra mixed, 2 protons each, at Z = |p_pref| = 61). A tetrahedron is therefore mixed iff its even-layer edge is all-proton.

## Failed predictions (run 1)
* P1 (n_mix_tet = 2 e_pp): **failed, 0 of 145**. Boundary edges sit in one tetrahedron: at A = 121 and Z = |p_pref|, 38 of the 87 proton edges that lie in any tetrahedron lie in exactly one.
* P4 (random placement is 5x more curved): **failed**. Cap-weighted count curvature at A = 201, Z in [0.3A, A/2]: sublattice -1.08 against random -0.80 (about -3.7 and -2.7 MeV). Placement order is not what removes a volume term.
* P2 (e_pp from a surface power law) was not scored: e_pp/Z rises 1.36 to 1.53 with A, which is the surface fraction falling, not a clean exponent.

## Run 2 (Z sets of the real isobar chains; Q1-Q3)
* Q1 (validation) **held for tetrahedra**: recomputed median tetrahedron c2*A = -18.329 (A 16-40), -2.31 (91-150), -1.0969 (151-250) against PR 12345's -18.329 (16-40 same chains), -2.23, -1.0969. At 41-90 the sampled A (every eighth odd A) gives -14.0 against -9.05. The face medians are scattered (chain values from -350 to +129 around median -6 to -27) and do not reproduce PR 12345's -18.4, -6.51, -9.65 within 15 %: faces are reported as noisy, not explained.
* Q2 **held**: one-sided chains (T_z > 0 throughout) have tetrahedron c2*A = +0.87 at 41-90 and -2.31, -1.10 at 91-150, 151-250 while straddling chains give -18.3 (16-40) and -15.95 (41-90). Every A >= 81 chain is one-sided.
* Q3 **mixed**: replacing the quadratic fit by [1, T_z, T_z^2, |T_z|] leaves the quadratic coefficient at 43 % of its value at A 16-40 (fails the 30 % bar) and 2.8 % at 41-90 (passes).

## Reading
1. The model's tetrahedron curvature is a **cusp at N = Z**, not a volume asymmetry. At Z = |p_pref| every tetrahedron is mixed (the maximum); fewer protons or more protons than the sublattice size both lower the count. A quadratic fit over a chain that straddles N = Z sees a peak (c2*A about -16 to -20 MeV); a chain that stays on one side sees an almost linear count (-1 to -2 MeV).
2. AME's heavy chains never reach N = Z, so what the model offers there is the one-sided count, which is about 1 to 2 MeV against AME's 87 to 103 MeV strong curvature. The A-shape the previous PR found (falling model curvature) is the share of straddling chains falling with A, not a surface/volume effect.
3. Even a random placement gives only about -3 MeV: a single tetrahedron or face weight of 3 MeV times a count curvature of order 1 cannot make a 20 MeV volume coefficient. **No placement of the mixed cells provides volume asymmetry on this base.** The only volume-sized source in the model is the Pauli ladder (-46.7, about half of AME).
4. So the missing -20 to -25 MeV (heavy leftover, PR 12345) is not recoverable by moving protons around the contact complex; it needs a term that is not a contact-cell count (a volume pair-correlation or SU(4) Casimir with a derived scale, bean qou-o16c).

## Not claimed
Whether the sublattice order is physically right (owner call). The Weyl and Coulomb brackets of PR 12345 are unchanged. Face curvature not explained. Sample is every eighth odd A (28 chains), not all 117.
