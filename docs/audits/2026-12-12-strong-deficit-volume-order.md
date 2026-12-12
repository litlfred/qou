# Volume-order part of the strong deficit (ACCURACY.md §5.1 row 1)

**Date:** 2026-12-12. **Scope (a):** nothing wired, no Conditional row, no Lean. Preregistration committed before the run: `computations/probes/strong_deficit_volume_order/PREREGISTRATION.md`. Probe: `volume_deficit_probe.py` (mpmath 40 dps, reads `binding_error_budget/rows_cache.json`, 2484 AME2020 rows with A >= 16). Literature: held audits only (per-contact shape, octahedral cavities and cells; Goldstone 1957, Coester 1970, Hafstad-Teller 1938); PRs 13738 and 13739 cover the Z-step part and were not repeated.

## Result
| band | n | median delta/A (MeV) | median delta/A^(2/3) | median R | OLS slope on I^2 | intercept |
|---|---|---|---|---|---|---|
| 16-40 | 192 | 0.797 | 2.481 | 1.0931 | -9.79 | 1.122 |
| 41-90 | 478 | 0.763 | 3.097 | 1.0803 | -5.33 | 0.930 |
| 91-150 | 747 | 0.516 | 2.558 | 1.0508 | -5.39 | 0.648 |
| 151-250 | 1015 | 0.276 | 1.566 | 1.0264 | -4.47 | 0.406 |

delta = B_AME - B_production (the Coulomb column cancels); R = (B_AME + Cc)/(B_production + Cc), the ratio on the strong part.

Preregistered predictions:
* **P1 (volume order, delta/A flat for A >= 41): FAILS.** Spread 2.77; delta/A^(2/3) spread 1.98 is also not flat. The additive per-nucleon deficit is not a constant.
* **P2 (R flat, spread < 1.10 for A >= 41): HOLDS.** Spread 1.052 (1.065 over all four bands). The deficit is multiplicative on the strong part, as a per-contact term predicts.
* **P3 (asymmetry removed, intercept spread < 1.5): FAILS.** Slope sign is negative in every band (consistent), but the I^2-free intercept still varies by 2.29.
* **P4 (one factor f takes mean error below 4 %): HOLDS as a diagnostic.** f = median R (A >= 41) = 1.0418; mean error on A >= 16 falls from 5.83 % to 3.15 % (bands 10.8/9.5/6.0/3.3 -> 8.0/5.0/1.5/2.4). f is a size, not a model.

## Reading
The deficit is a roughly constant fraction (2.6 to 9.3 %) of the strong part, drifting monotonically down with A (R: 1.093, 1.080, 1.051, 1.026). "Flat" holds only for A >= 41 (spread 1.052; 1.065 over all four bands, R drifting 1.093 to 1.026), and even there it is not exactly flat: the drift is a real A-dependence, so a single scalar is a first-order description only. The "factor 1.29" in ACCURACY row 1 is not reproduced with the strong part defined as B + Cc on this table (it gives 1.04); the row's definition of the strong part should be checked by its owner. Because the shell term stays in R, and light bands (16-40) are the worst, part of the band-1 excess is the shell/alpha problem rather than the extensive term.

## What this does and does not say
Open object: a derivation of one dimensionless per-contact factor near 1.04 with a slow A decline (derives bond weight and shell weight, row 1). No corpus object supplies it; this probe does not either. Nothing here uses the factor in the model. Caveats: the corpus Coulomb column is itself 0.71 of liquid-drop and enters R; deficit includes pairing, asymmetry and shell remainders; the I^2 slopes are descriptive OLS, not predictions.

## Addendum: corpus origin of the scalar, one or two (preregistered in `PREREGISTRATION_ORIGIN.md`, scope a)
Implied edge share s_b (production 1/2) by band: 0.6068, 0.5889, 0.5554, 0.5285 (declines with A). Candidates fixed before the run, relative deviation from s_b per band (16-40, 41-90, 91-150, 151-250):
| candidate | value | deviations | verdict |
|---|---|---|---|
| C1 z_D constant | 0.6127 | +1.0, +4.0, +10.3, +15.9 % | fails (no decline) |
| C2 z_D^(n_t/n_e) per row | 0.6127 to 0.564 | +1.0, -1.0, +2.8, +6.8 % | matches two bands within 2 %, drifts high on heavy |
| C3 1/2 + (1/2)(2NZ/A^2) (beta unlike-share lever) | ~0.745 | +23 to +40 % | fails |
| C4 [3]/[2]^2 (pairing weight) | 0.7527 | +24 to +42 % | fails |
The unlike-pair fraction 2NZ/A^2 is flat in A (0.490, 0.493, 0.488, 0.484), so the beta thread's lever cannot supply the A decline, and both it and [3]/[2]^2 overshoot the level. The only candidate with the right decline is the triangle-to-edge count exponent (C2), which is the already-known count choice (n_t/n_e not derived, PR 12136 family). Reading: **two objects**, not one: an A-independent isospin/unlike-bond part (beta and pairing threads) and an A-declining cell-count part (exponent n_t/n_e). Neither is derived; C2 is a Reading, not a result, and the heavy-band 6.8 % residual stays open.

## Addendum 2: heavy-band residual of the z_D^(n_t/n_e) route (`PREREGISTRATION_HEAVY.md`, scope a)
Residual e = B_AME - B_C2, route C2 = z_D^(n_t/n_e)*edge + cells - Cc + shell. Mean |error| by band, production -> C2: 16-40 10.79 -> 6.54 %; 41-90 9.55 -> 2.20 %; 91-150 5.98 -> 2.13 %; **151-250 3.32 -> 4.61 % (worse)**. Median e/A: -0.017, +0.038, -0.152, -0.345 MeV (C2 overbinds heavy nuclei and the overbinding grows with A).
Spearman of e/A with listed terms (shell, cells, Cc, I^2, edge): heavy bands 91-150: I^2 -0.70, cells +0.49, Cc +0.42; 151-250: edge -0.76, I^2 -0.50, shell -0.31.
* P1 holds (C2 beats production in the first three bands, loses only in 151-250, as allowed).
* P2 (exactly one carrier, same sign in both heavy bands) **fails as stated**: I^2 is negative and above 0.5 in magnitude in both bands, but in 151-250 edge_unc/A (-0.76) carries equally, and the two are collinear in heavy nuclei. Reading: the heavy-band overbinding of C2 grows with neutron excess (more negative with larger I^2); the shell term is not the carrier (|rho| <= 0.31), cells only weakly (0.49 in one band). C2 is a Reading, not a model; no factor adopted, nothing wired.

## Addendum 3: do the beta thread's corpus bond-class shares close the heavy-A isospin residual? (`PREREGISTRATION_ISOSPIN.md`, scope a)
Data: beta thread's per-nuclide counts (PR 13738 commit 0af18081a81; verified edge_unc = b_u*n_pn + b_l*n_like), 870 nuclides with A >= 91 (442 in 91-150, 417 in 151-250 after the table join; 11 outside the counted set dropped). Mean |error| % / median e/A (MeV) / Spearman(e/A, I^2):
| arm | 91-150 | 151-250 |
|---|---|---|
| M0 (1/2,1/2) | 5.42 / +0.46 / -0.84 | 2.89 / +0.23 / -0.60 |
| M1 (1,1/2) | 31.1 / -2.63 / -0.50 | 37.5 / -2.97 / -0.45 |
| M2 (1,1) | 49.2 / -4.16 / -0.64 | 58.3 / -4.59 / -0.54 |
| M3 (1/2,1) | 12.6 / -1.07 / -0.86 | 18.0 / -1.40 / -0.72 |
| M4 (1/2,0) | 23.5 / +1.98 / -0.63 | 23.7 / +1.85 / -0.44 |
| M5 (0,1/2) | 41.9 / +3.55 / -0.97 | 43.1 / +3.41 / -0.87 |
| C2 z_D^(n_t/n_e) | 2.61 / -0.20 / -0.87 | 5.00 / -0.39 / -0.61 |
* P1 holds: no constant share pair brings |rho(e/A, I^2)| below 0.3; the lowest is M4/M1 at 0.44 to 0.50. The isospin residual survives every corpus share choice.
* P2 fails: M1 does not lower the absolute error, it raises it from 5.4 / 2.9 % to 31 / 37 %. Raising the unlike share to 1 overbinds every nucleus by 2.6 to 3.0 MeV per nucleon; it only helps in a Z-step difference (beta thread), where the common overbinding cancels. So the lever is not an absolute-binding correction.
* P3 half holds: C2 is the lowest-error arm in 91-150, but in 151-250 M0 (2.89 %) beats C2 (5.00 %), and M1 is far worse.
Reading: the heavy-A isospin residual is not closed by any corpus bond-class share; the beta lever fixes a difference and breaks the level. The heavy-A isospin piece (symmetry-energy order, sign: model overbinds neutron-rich heavy nuclei under C2) stays open. Nothing wired.

## Addendum 4: is the heavy-A isospin residual the symmetry-energy order? (`PREREGISTRATION_SYM.md`, scope a)
Constants exactly as in the beta thread's witness (a_kin 13.142577 MeV, kappa 2.0270661; D^2 half S2 derived, kappa a Reading). All 1762 rows with A >= 91. Mean |error| % / median e/A (MeV) / Spearman(e/A, I^2):
| arm | 91-150 | 151-250 |
|---|---|---|
| M0 (production) | 5.98 / +0.52 / -0.69 | 3.32 / +0.28 / -0.51 |
| M0 + S2 | 9.00 / +0.76 / +0.66 | 7.31 / +0.58 / +0.58 |
| M0 + S1 | 12.6 / +1.05 / +0.95 | 11.8 / +0.94 / +0.91 |
| C2 | 2.13 / -0.15 / -0.70 | 4.61 / -0.35 / -0.50 |
| C2 + S2 | **1.44** / +0.10 / +0.75 | **1.34** / -0.04 / +0.64 |
| C2 + S1 | 4.77 / +0.38 / +0.97 | 4.27 / +0.32 / +0.92 |
* P1 fails as stated: with S2 the I^2 correlation does not vanish; it flips sign (-0.70 to +0.75, -0.50 to +0.64), so S2 overcorrects the isospin trend even though the median residual goes to about zero.
* P2 holds: S2 added to production raises mean error in both bands (5.98 to 9.00, 3.32 to 7.31). This is the beta thread's double counting seen in absolute binding: with the committed 1/2 share the edge budget already carries the isospin gain, so S2 overbinds the loss.
* P3 holds: C2 + S2 gives 1.34 % in 151-250.
Reading (comparison only, nothing wired): the heavy-A isospin residual of the C2 route is of symmetry-energy order and sign: C2 overbinds neutron-rich heavy nuclei and the derived D^2 kinetic half removes about 0.3 MeV per nucleon of it, taking the A >= 91 mean error to 1.44 / 1.34 %. It is the lowest-error arm in the table. Cautions: (i) the C2 exponent n_t/n_e is a count choice (Reading), kappa in S2 is a Reading, so a two-Reading composite cannot be adopted on its score (selection against the target, AGENTS.md ranking rule); (ii) the sign flip of the I^2 correlation shows the shape is not matched; (iii) the production share 1/2 plus S2 is worse, so the beta thread's double count is real for the committed edge budget and absent for C2 only because C2's own isospin trend has the opposite sign. This agrees with the beta thread that the heavy-A isospin piece is the symmetry-energy order, and says its sign relative to the edge budget depends on the edge-share rule. Not derived.

## Addendum 5: is R a function of A^(-1/3)? (beta-thread question)
Diagnostic, scope (a), `r_vs_surface_probe.py`. Band-median A are 29, 67, 121, 191 (A^(-1/3) = 0.326, 0.246, 0.202, 0.174), so the endpoints differ by a factor 6.6 in A, not 46, and by 1.9 in A^(-1/3). Per-nuclide fit R = 0.940 + 0.520 A^(-1/3) (A ≥ 16, n = 2484), R² = 0.37. Band medians against the fit: 1.093/1.110, 1.080/1.069, 1.051/1.046, 1.026/1.031 (residual −0.017, +0.012, +0.005, −0.005). So R falls with A in the surface direction and a linear A^(-1/3) form describes the band medians to about 0.02, but the intercept 0.94 means R − 1 is not proportional to A^(-1/3), and per nuclide it explains only 37 % of the variance. The counts available here are the committed `rows_cache.json` fields (`n_t`, `n_e`, and the face/tet/hinge energies), not separate boundary counts per cell type; those would need to come from the beta thread's per-nuclide counts witness. The 0.52 slope is close to the beta thread's 0.52 of the edge surface deficit, which is consistent with, but does not prove, one mismatch measured twice.
