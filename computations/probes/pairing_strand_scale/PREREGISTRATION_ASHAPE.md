# Preregistration 20 — A-shape of the odd-even filter across the three A bands

Refs #12121 (qou-r6r0). Scope (a), nothing wired. Committed before the probe runs.

## Literature (comparison only, not inputs)
Bohr-Mottelson Vol. I (1969): Delta ~ 12/sqrt(A) MeV. Madland-Nix (1988) and Jensen et al. (1984) discuss sqrt(A) vs A^(-1/3) forms and shell-dependent Fermi-surface level density; Dobaczewski et al. (1988) A^(-1/3) fits. Observed Delta3 band medians are data (AME2020, bands 17-56, 57-150, 151-400), used only as the comparison target.

## Trials (5, exact, zero-fit shapes; only band ratios to band 1 are compared)
Observed ratios r2 = D(band2)/D(band1), r3 = D(band3)/D(band1) from AME medians at band-median A. Pass: both predicted ratios within 10 % of observed.
- S1 A^(-1/2).
- S2 A^(-1/3).
- S3 flat (corpus G*A = dim_q(27)*eps with Omega ~ A).
- S4 seniority gap G*Omega/2 with G*A const and HO shell capacity omega(A) (corpus probe function): Delta ~ omega(A)/A.
- S5 g-thread pure numbers (700, 660, 450, 260 m_e units at A = 28, 65, 120, 200), log-log interpolated, Delta ~ g(A). (g is an asymmetry coupling; included because the coordinator asked, scope-limited.)
Prediction: S1, S2, S5 fail; S3 and S4 may land near but the observed exponent (about -0.1 between bands 1-2, -0.23 overall) is between flat and A^(-1/3); S4 is the only structure-derived candidate expected close. No shape is tuned.
