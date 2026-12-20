# Morse width from the Reeb amplitude: findings (scope a, negative)

Prereg a0b7a50bb (before scoring). Probe computations/probes/diatomic_morse_width_probe.py; output 2026-12-12-morse-width-output.json. Nothing wired.

12 molecules with w_e x_e on NIST sheets; inputs r_e and reduced mass only; w_e x_e = hbar^2 a^2/(2 mu h c).

| width rule | pass 15% | pass 30% | worst error |
|---|---|---|---|
| K0 a = ln q r/u (one spiral step) | 0 | 0 | -99% (about -98% everywhere: a is ~0.23 per A, far too small) |
| K1 a r_e = ln q/hbar_q = 1.0555 | 0 | 0 | -93% |
| K2 a r_e = r = 1.7352 | 0 | 0 | -82% (H2 family +50%, heavy molecules -60 to -82%) |
| best single constant kappa (a FIT, kappa=1.886) | 0 | 1 | 78% |

Predictions P1-P4 all held (K1 fails, K0 fails everywhere, K2 passes 0 not at most 5, fit passes 0 not at most 7).

Reading. Even the best constant fails: the errors run monotonically from H2 (+78%) to I2 (-78%), so the Morse width a r_e is not a constant but grows with the heavier or higher-period atoms (the same direction as the period-dependent step in the r_e rule). The form a = kappa/r_e with one kappa is excluded for this set, scope (a): it says one pure number cannot be the width, not that the Reeb exponential is wrong. The third-difference ratio q-1 = 0.110 is the same identity as for any exponential and gave no test power. Next honest step: let kappa depend on mean period p (as the length rule does) and preregister that as a new reading; this would be a two-parameter-like choice and is not done here.
