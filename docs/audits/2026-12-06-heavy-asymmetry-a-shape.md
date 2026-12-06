# Which term carries the heavy asymmetry A-shape error (scope a, probe only)

Preregistration (committed first): `computations/probes/heavy_asymmetry_a_shape/PREREGISTRATION.md`. Probe and witness in the same directory
(mpmath 30 dps, no float64). Nothing wired, no Lean class, nothing Derived. AME2020 is the comparison side only.
**Coulomb column: corpus `coulomb_energy_mev` at c = q0^2 (production), added back to AME for the strong-part comparison, unless a cell is named.**
**Ladder: production `binding_pauli_ladder`, eps_F = 35.0196 MeV, a_kin = 11.6732 MeV, shift -4 a_kin = -46.69 in c2*A** (the earlier audit used a_kin = 8.025, so its leftovers of about -38 are now about -20 to -25).
Rows: 121 odd-A isobar chains (A >= 16, >= 4 members), free-linear fit in T_z, c2*A per chain, median per band; 30 straddling chains for the cusp.

## Literature
Weizsaecker 1935; Bethe-Bacher 1936; Wigner 1937; Myers-Swiatecki 1966; Jensen-Hansen-Jonson 1984; Danielewicz-Lee 2009 (a_A(A) = a_V/(1 + k A^(-1/3))); Weyl level law with a surface correction (Baltes-Hilf). Context only; no number from them enters.

## Result 1: the A-shape error sits in the cell terms, tetrahedra first (D1)
Median c2*A by term (MeV), strong part S = edge/2 + face + tet + hinge:

| band | edge | face | tet | hinge | S | AME strong |
|---|---|---|---|---|---|---|
| 16-40 | -3.03 | -21.3 | -18.3 | -3.87 | -44.2 | -75.2 |
| 41-90 | -3.27 | -18.4 | -9.05 | -1.75 | -30.3 | -78.8 |
| 91-150 | -1.10 | -6.51 | -2.23 | -0.13 | -13.2 | -86.6 |
| 151-250 | -0.78 | -9.65 | -1.10 | -1.12 | -16.1 | -102.7 |

From A 16-40 to 151-250 the model curvature loses 28.1 MeV while AME gains 27.5. Per term the loss is tetrahedra 17.2, faces 11.7, hinges 2.7, edges 2.3 (sum 33.9, partly offset by faces at 151-250). **Tetrahedra carry about half, faces about a third, edges about 7 %.** The edge weights do not carry the A-shape (prediction P1 held). Tetrahedra with exactly two protons (mixed type) all but vanish at A >= 91: a counting statement about the contact complex at fixed T_z, not a scale.

## Result 2: the cusp is also cell-made (D2)
Median |T_z| coefficient on straddling chains: model -11.37 (face -4.77, tet -4.39, hinge -1.13, edge -0.71), AME -1.78 (ratio 6.4). The Coulomb term has no |T_z| part at all (Z^2 is a polynomial in T_z; measured 4e-70), so it cannot be the cusp (P3 held, trivially).

## Result 3: Coulomb radius explains part of the heavy leftover, not most (D3; P2 failed)
Leftover = AME strong - (S + ladder), medians:

| band | c = q0^2 | c = 1 | c = 0.829 (FCC packing, cited in `coulomb_energy.py`, not fitted) | share removed by 0.829 |
|---|---|---|---|---|
| 16-40 | +20.9 | | +22.6 | |
| 41-90 | -9.54 | -7.49 | -5.25 | 45 % |
| 91-150 | -24.5 | -22.0 | -19.2 | 22 % |
| 151-250 | -22.9 | -19.1 | -15.0 | 34 % |

P2 predicted under 20 %, so it failed at 41-90 and 151-250. A smaller Coulomb radius makes the AME strong curvature less negative, so it removes 22 to 45 % of the leftover. 0.829 is the heavy-A asymptote the corpus cites for c(A); the A-law is still open (qou-usft, PR 11819 site sum), so this is a bracket on how much a heavier-A Coulomb could take, not a derivation.

## Result 4: a derived Weyl surface term has the right sign for Dirichlet and the wrong shape (D4; P4 failed)
Finite-size level law for neutrons and protons (g = 2) in an FCC-density ball (same density as the ladder), surface S = 4 pi R^2, E'' = d eps_F/dN. Ratio g(A) = E''(surface)/E''(volume): Dirichlet 1.216 (A=30), 1.162 (90), 1.139 (150), 1.119 (250); Neumann 0.769, 0.834, 0.859, 0.880. I predicted Dirichlet below 1; **it is above 1**, because the surface removes levels and so raises the spacing. Extra curvature delta = -4 a_kin (g - 1):

| band | leftover | Dirichlet delta (share) | Neumann delta (share) |
|---|---|---|---|
| 41-90 | -9.54 | -8.29 (87 %) | +8.57 (wrong sign) |
| 91-150 | -24.5 | -6.94 (28 %) | +7.07 |
| 151-250 | -22.9 | -5.95 (26 %) | +6.02 |

Dirichlet has the right sign and closes 26 to 28 % of the heavy leftover, falling as 1/R with A, while the leftover is flat or rising from A 41-90 to 91-150 (P5 held: no derived symmetry-surface term closes it; the shape disagrees). **The sign of the boundary condition is not derived** (same warning as PR 12314/12323), so Dirichlet is a bracket end, not a result. Combined Dirichlet plus c = 0.829 would leave about -12 (91-150) and -9 (151-250), roughly half of the leftover, still not closed and not additive-proved.

## Prediction scorecard
P1 held; P2 failed (22-45 % rather than under 20 %); P3 held (trivially); P4 failed (Dirichlet sign above 1, right sign); P5 held (no closure; shape mismatch).
Also read: A 16-40 is over-captured (+20.9) so any A-independent added coefficient breaks it.

## Reading and next steps
The heavy A-shape error is the cells' fixed-T_z curvature collapsing at heavy A (tetrahedra, then faces), not the edge share, not the Coulomb coefficient alone. Remaining about -15 to -20 MeV after generous Coulomb and Dirichlet brackets needs a cell-counting derivation: why mixed 2-proton tetrahedra/faces disappear at fixed T_z for A >= 91 in the radial FCC complex (the placement, bean qou-o16c), and whether the complex's own surface restores them. Not started. Coordinate: Weyl surface size thread, asymmetry thread (PR 12323), edge-share thread.
Caveats: medians of band chains; model Coulomb column is a Conditional choice; Weyl uses a sphere (the radial FCC complex is not exactly one); shell and pairing excluded.
