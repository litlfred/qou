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
The deficit is a roughly constant fraction (2.6 to 9.3 %) of the strong part, drifting monotonically down with A (R: 1.093, 1.080, 1.051, 1.026). Flat to 5 % is not exactly flat: the drift is a real A-dependence, so a single scalar is a first-order description only. The "factor 1.29" in ACCURACY row 1 is not reproduced with the strong part defined as B + Cc on this table (it gives 1.04); the row's definition of the strong part should be checked by its owner. Because the shell term stays in R, and light bands (16-40) are the worst, part of the band-1 excess is the shell/alpha problem rather than the extensive term.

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
