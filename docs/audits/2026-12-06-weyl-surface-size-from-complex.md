# Weyl surface size from the FCC complex (scope (a), probe only, nothing wired)

Follow-up of PR 12314 (heavy drift of the discrete ladder) and PR 12323 (Neumann sign from the cochain Laplacian). Preregistration: `computations/probes/weyl_surface_size/PREREGISTRATION.md` (committed before any S1..S6 number). Probes: `weyl_surface_probe.py`, `edge_term_probe.py`; witnesses `weyl-surface.witness.json`, `edge-term.witness.json`. mpmath and arb only, `set_compute_dps(30)`, no float64, no root-find (tables inverted by bisect-interpolation). No measured value enters a derivation; AME2020 appears only in the score (comparison boundary).

## Literature section
Held library has no Weyl-law document (grep of `library/INDEX.md`, `ocr/` tier not applicable). Standard facts used, not held: Weyl 1911 and Baltes-Hilf 1976 for N(k) = V k^3/(6 pi^2) -/+ S k^2/(16 pi); Balian-Bloch open-channel form for a general dispersion (each open channel adds +/- 1/4 per wall); the wedge (edge) term from the 2D corner heat-trace constant. The lattice use of these is mine, not a held reference.

## What was derived (from the complex, no free coefficient)
* Exposed area of the first A sites of the FCC shell ordering: S_exp = (12A - 2 n_e) F, F = b^2 sqrt2 / 4 per rhombic-dodecahedron face. It is 1.42 to 1.51 times the smooth sphere area 4 pi R_eq^2 (A = 20..270), rising with A.
* Band shadow measure W(mu) = 1/2 of the integral of |n . nu| over the constant-energy surface (n a <110> normal), for mu(k) = 12 - 4(cx cy + cy cz + cx cz). The z-integrals are exact because mu is linear in cos z. Parabolic limit checked.
* Edge term N_edge = k L (pi^2 - alpha^2)/(24 pi^2 alpha), alpha = m 2pi/3, edges shared by m = 1 or 2 cells of the jagged boundary (`edge_term_probe.py`), and the sphere curvature term k R_eq/(3 pi). Both are labelled post-hoc below (they were not preregistered).
* Non-parabolicity as an effective mass: m*_DOS/m = 1/rho = 2.4366 at filling 1/4 (the 0.41 of PR 12314), delta-weighted k-mass 2.406. A property of the nearest-neighbour operator; not compared with nuclear effective masses.

## Scored predictions (preregistered)
| | prediction | result |
|---|---|---|
| S0 (ii) | W grid convergence within 3 % | 3.07 %: marginally failed, declared |
| P1 | rho_S in [1.15, 1.45], decreasing | 1.42 to 1.51, rising: failed |
| P2 | band sigma-hat(GN) in [0.75, 1.35], parabolic above 1.5 | band 1.81 to 2.27, parabolic 2.2 to 2.7: failed. The excess is NOT the dispersion |
| P3 | B2 error at least 2x below W2, below 0.12 at A=270 | B2 0.268 vs W2 0.490 (1.8x), 0.268 > 0.12: failed |
| P4 | GD band sigma-hat in [-0.6, 0] | -0.11 to -0.18: held |
| P5 | exposed area beats smooth area | held at every A |
| P6 | m*_DOS/m = 2.44 +/- 0.05 | 2.4366 held. The k-mass interval was ill-posed and was redefined (delta-weighted 2.406) |
| P7 | B2/B0 < 1, B1/B0 > 1 | B2/B0 = 1.07, 1.12, 1.15, 1.09; B1/B0 = 0.35 to 0.49: failed, sign reversed. GN/B0 and GD/B0 < 1 at A >= 60 held |
| P8 | B2 reproduces GN ladder within 0.30; does not dominate LE | B2 weighted 2.183 vs GN 2.655 (0.47), mean 2.392 vs 2.770 (0.38): first clause failed; not dominating LE held |
| P9 | B2 light error 8 to 14 % | 8.66 %: held |

## Post-hoc arms (labelled, not predictions)
Adding the smooth-sphere curvature term moves sigma-hat by only 0.03 to 0.15. Adding the exact wedge terms of the jagged boundary lowers GN sigma-hat to 1.25 to 1.7 (band) and the level error of GN to 9 to 24 % of its W0 value. So the fitted excess (1.8 to 2.0) is mostly edges and corners of the jagged complex, with about 0.4 to 0.7 unexplained. GD behaves as sigma about -0.17 (not a hard wall).

## Score against AME2020 (mean / weighted % error, all rows)
LE 3.432 / 1.975; W2 2.164 / 1.623 (heavy 1.571 / 1.482); B2 2.392 / 2.183 (heavy 1.847 / 2.087); BE2 2.366 / 2.134; exact GN 2.77 / 2.655. The band-correct derived ladder is not better than LE on the weighted bar. W2's gain is the parabolic dispersion, so it does not become a derived result. Nothing dominates or replaces; nothing is wired.

## Sign reconciliation (PR 12323 Neumann vs PR 12345 Dirichlet)
The complex has ONE boundary: the cochain Laplacian GN, sign sigma = +1, and it applies to the level channel and to the isospin channel alike, because the isospin channel is the second difference of the same level sum. S4 asymmetry coefficient a (MeV, medians per band, (N-Z)/A about 0.04):

| A band | LE | B0 (volume) | B2 (+Neumann shadow) | B1 (-) | GN exact | GD exact |
|---|---|---|---|---|---|---|
| 20-40 | 11.67 | 4.80 | 5.13 | 1.67 | 5.15 | 4.37 |
| 60-100 | 11.67 | 4.79 | 5.36 | 2.01 | 3.04 | 1.47 |
| 101-150 | 11.67 | 4.79 | 5.48 | 2.22 | 1.05 | 2.08 |
| 151-270 | 11.67 | 4.80 | 5.25 | 2.35 | 2.54 | 2.75 |

Result, opposite to my preregistered P7: the Neumann sign RAISES the band asymmetry coefficient by 7 to 15 %, the Dirichlet sign lowers it. The exact GN and GD values scatter with shell closures (1.05 to 5.15) and are not a smooth function of A at this sampling, so they confirm only that the complex's coefficient stays far below the continuum 11.67. A Dirichlet-signed bracket as in PR 12345 is not supplied by the complex's boundary.

## Can the surface/isospin term supply the leftover of PR 12367?
The leftover is -20 to -25 MeV at heavy A. The complex's own surface term changes the coefficient by +0.3 to +0.7 MeV (B2 minus B0). At (N-Z)^2/A = 9.3 (Pb-like) this is about 4 MeV and in the Neumann sign, so it cannot supply 20 to 25 MeV, and the size has the wrong order. The missing coefficient is the band deficit 4.8 vs 11.67 itself, which is a volume-channel question, not a surface one.

## Limits
Third Weyl terms beyond curvature and edges, A > 270, non-<110> facets (none exist), any Lean class for the band shadow function (existing `WeylLevelLaw` takes parabolic k), wiring. Selection hazard: the post-hoc edge arm was added after seeing the residual excess.
