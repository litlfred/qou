# Preregistration: SU(4) singlet reduction of a bridge contact (written before any run)

Issue 12284. Scope (a). mpmath only, precision via set_compute_dps, corpus `coulomb_energy_mev`, shell term as production, base = merged production (edge share 1/2, S0). Nothing wired, no Conditional row.

## Derivation of the factor (no fit, no AME value used)
The corpus pair operator is `V = w10 Pi(S=1,T=0) + w01 Pi(S=0,T=1)` (`2026-12-05-nucleon-su4-two-coupling.md`): a projector onto the 6 spin-isospin-antisymmetric channels of the 16-dimensional pair space.
A nucleon inside a filled SU(4) `[1^4]` cluster (an alpha) has one-body spin-isospin density I/4 (the cluster is a singlet; this is the gate `dim [1^4] = 1`, `su4_supermultiplet_dim_vanishes_iff`).
For a pair (x, i) with i in the cluster and x outside it, the pair density is rho_x tensor I/4, so
`tr(Pi_anti rho_x tensor I/4) = (1/4)(6/4) = 3/8` for ANY rho_x. Inside the cluster the pair density is Pi_anti/6, weight 1.
The ratio bridge/intra is therefore 3/8, independent of w10/w01 and of the number of clusters joined. Cross-check: the S_n content sum on `[n^4]` gives <P_{sigma tau}> = 1/4 for every n (so (1 - 1/4)/2 = 3/8).
Conditions of the argument: (i) the contact acts only in the antisymmetric channels, as the corpus pair operator does; (ii) one end sits in a disjoint filled quartet; (iii) the other end is not in the same quartet. It says nothing about a pair of unclustered nucleons (no singlet end), which keeps weight 1.

## Variants (edge share 1/2 times factor on the chosen edges)
- B1: bridge edges (in no tetrahedron) with at least one endpoint in some tetrahedron get 3/8 of 1/2; bridge edges with no endpoint in a tetrahedron keep 1/2.
- B2: all bridge edges get 3/8 of 1/2.
- B3: disjoint quartets chosen greedily from the evaluator's tetrahedron list (a tetrahedron sharing a node with one already chosen is skipped); every edge with exactly one endpoint in a chosen quartet, or endpoints in two different chosen quartets, gets 3/8 of 1/2; edges inside one quartet or between two unclustered nodes keep 1/2.
Applied in complexes with at least one tetrahedron; 2H, 3H, 3He unchanged.

## Predictions (written now)
From the PR 12280 table (A0 zero-share results) and linearity in the share: B2 D(8Be) = 4.39 - (5/8)(7.49) = -0.29 MeV; 12C about 5.5; 16O about 28; 20Ne about 35.
Expected: 8Be and 12C pass, 16O and 20Ne fail the primary; secondary (weighted error <= 4.56 %) fails.
Selection caveat: the 8Be number above is near AME (-0.09) and the factor was derived before it was computed, but I knew the A0 table when choosing the test; one trial, not evidence.
Criteria as PR 12280: primary = |D(8Be) - AME| <= 1.5 MeV and 12C, 16O, 20Ne within max(3 MeV, 25 %); secondary = 2548-nucleus weighted error <= 4.56 % and 4He error no worse.
Extra check: D(8Be) change per bridge should be flat in n (number of tetrahedra a bridge joins) if the factor is right; reported per-edge, not tested against a fit.
