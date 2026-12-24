# d*(A) under the production placements: still not constant (2026-12-05)

Bean `qou-mbfv`; PR 12131 branch. Preregistration (pushed first, 6 primary tests): `computations/probes/bond_length_placement_all_a/PREREGISTRATION.md`. Probe `placement_probe.py`, witness `placement.witness.json` (mpmath, proton pin, no nuclear datum). Nothing wired.
Follows `2026-12-05-bond-length-cell-consistency-all-a.md`.

## Literature and relay inputs
Cook (FCC oscillator closures), Davies-Nix, Bohr-Mottelson vol. 1. Edge-share note (PR 12113, `2026-12-05-tetra-stokes-edge-share-lone-vs-cycle.md`), lone-edge rules z_D / R3 / R4 = min(1, 2/t_e) (PR 12136), alignment counts (PR 12137), layer fold (`build_fcc_shell_ordering`, PR 11289 lineage).

## Structural point (scope b, from the operator)
Edge-share and cell-share rules weight contact bonds of the strong budget. The Coulomb pair operator acts on every proton pair through a distance kernel, no contact budget multiplies it, and by the Markov property (PR 12113 P1, P2) an edge's trace share does not depend on the other edges. So no share rule re-weights the Coulomb pair sum; only the placement can change d*(A). The share rules are therefore not tested against d*(A) — there is no place in the Coulomb sum where they enter.

## Result
d* in units of lambda_pi; same definition as the previous audit.

| placement / arm | 3 | 4 | 7 | 12 | 16 | 24 | 40 | 60 | spread A=11..59 |
|---|---|---|---|---|---|---|---|---|---|
| site-centred ball, point | 1.323 | 1.386 | 1.558 | 1.692 | 1.758 | 1.944 | 2.012 | 2.072 | 24.9 % |
| site-centred ball, Yukawa | 0.920 | 1.068 | 1.356 | 1.564 | 1.653 | 1.882 | 1.970 | 2.041 | 34.2 % |
| radial about the hole, point | 1.323 | 1.457 | 1.558 | 1.683 | 1.745 | 1.967 | 2.018 | 2.072 | 24.8 % |
| radial about the hole, Yukawa | 0.920 | 1.136 | 1.356 | 1.550 | 1.640 | 1.906 | 1.974 | 2.040 | 34.4 % |
| layer fold F1, point and Yukawa | identical to the radial rows at every A sampled | | | | | | | | 24.8 % / 34.4 % |

* T1 (spread below 5 %) **fails in all six**. E1 holds, E3 holds.
* E2 (closure steps, non-monotone) **fails**: all three placements are monotone with no visible shell steps. The layer fold gives the same d* as the radial ordering at every A tabulated; Checked at every A = 3..60: the two orderings give the identical site SET at all 58 values (`set(radial[:A]) == set(layers[:A])`), so the layer fold and the radial ordering cannot differ in any set-based quantity here, d* included.

## Reading (scope a)
The A-dependence of d* is not a placement artifact: three compact placements, including the production ones, give the same 25 to 34 % rise. It is the difference between a discrete cluster at fixed spacing and the production ball at fixed c = q0^2, as the previous audit said. A derived c(A) from walk geometry is therefore not available from placement or from the share rules; the corpus still has no derived A-dependent cell. d remains asserted (bean `qou-mbfv` open).
Not tested: an A-dependent cell built from the alignment-count reading (PR 12137), which I read only by its file list.
