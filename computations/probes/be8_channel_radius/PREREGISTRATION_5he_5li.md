# Preregistration: held-out l = 1 test of the Gamma(8Be) channel-radius rule (5He, 5Li)

Written and committed BEFORE any 5He or 5Li width is computed. Conditional only; nothing is wired into ACCURACY.

## Rule under test (fixed now, stated with all of Gamma(8Be) already known; see the audit addendum)
PRIMARY arm ("bond-diameter, 1D"):
- Channel radius R = l_bond * (A1^(1/3) + A2^(1/3)) / 4^(1/3), l_bond = (3/2) lambda_pi-bar = 2.1205 fm. For alpha+alpha this is 2 l_bond (the 8Be cell). For alpha+N: R = 3.4565 fm.
- 1D Wigner limit: gamma^2 = hbar^2 / (mu R^2), theta^2 = 1, no l-dependent change to the limit.
- Lane-Thomas formal width at the AME threshold energy E = Q: Gamma = 2 P_l gamma^2 / (1 + gamma^2 dS_l/dE), P_l = rho/(F_l^2+G_l^2), S_l = rho (F F' + G G')/(F^2+G^2), l = 1, exact Coulomb functions (mpmath), eta = Z1 Z2 alpha mu/(hbar k).
SECONDARY arm (comparison, reported not selected): the same but R = (1 + k sqrt(3/8)) l_bond with k = number of K4 clusters (alpha+alpha: 2.2247 l_bond = 4.718 fm, the "bounding spheres" cell; alpha+N: 1.612 l_bond = 3.418 fm), and the 3D limit 3 hbar^2/(2 mu R^2) with R = Wigner-Seitz sum (r0 = 1.8605 fm scale, (A1^(1/3)+A2^(1/3)) r0).
Boundary: B = S_l(Q) is NOT used; the formal width above is the whole definition.

## Data (read from the A=5 evaluations, Tilley et al. 2002 via TUNL, and ENSDF adopted)
- 5He g.s.: Gamma_cm = 648 keV (extended R-matrix, quoted as known to better than 1 %), 798 keV above n+alpha.
- 5Li g.s.: Gamma = 1.23 MeV, Q(alpha) = 1.97 MeV (ENSDF adopted; no uncertainty on the page).
- Other published values spread widely (5He 0.74 to 1.36 MeV; 5Li 1.55 to 2.6 MeV) because for widths comparable to the energy the width is analysis-dependent. A pass is therefore not read as precision.
- Q used: AME2020 masses (alpha + n, alpha + p thresholds), energy used in the formula, as for 8Be.

## Pass / fail, fixed now
- Validation V0: the l-general code at l = 0 reproduces the existing 8Be 1D value 5.63219 eV to 1e-10 relative, else the code is wrong and nothing is reported.
- PRIMARY passes if BOTH |Gamma_pred/Gamma_ref - 1| <= 25 % for 5He (ref 648 keV) and for 5Li (ref 1.23 MeV).
- Fails if either misses by more than 25 %. A fail is reported as a scope-(a) negative: the radius-by-dimension pairing for 8Be was a one-point coincidence.
- Not a derivation in either case: passing supports the consistency rule only. Sensitivity: also report the result at Q_ref (798 keV, 1.97 MeV) to show the dependence on the energy.
