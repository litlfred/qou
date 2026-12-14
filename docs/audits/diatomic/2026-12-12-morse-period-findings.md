# Period-dependent Morse width: findings (scope a, negative)

Prereg 0c3ec15bb (trend-informed, flagged). Probe computations/probes/diatomic_morse_period_probe.py; output 2026-12-12-morse-period-output.json. Nothing wired.

kappa = k0 (1+(pbar-1)/r), a = kappa/r_e, 12 NIST molecules.

| mean | k0 | pass 15% | pass 30% | worst |
|---|---|---|---|---|
| AM | ln q/hbar_q | 0 | 1 | -78% (F2) |
| AM | 1 | 0 | 0 | -80% |
| QM | ln q/hbar_q | 0 | 1 | -78% |
| QM | 1 | 0 | 0 | -80% |

Arithmetic vs q-mean: they differ only on HCl (-44.7% vs -42.6%, k0=ln q/hbar_q); no verdict changes. P2 held. P1 held (1 at 30%, 0 at 15%).
Reading: errors are all negative (width too small, w_e x_e too low by 26-78%), and they are NOT monotone in period: period 2 (N2, O2, F2, CO, NO) is worst (-60 to -78%), I2 best (-26%), period 1 -45%. So a smooth period factor does not fix it; the width needs a second variable (bond order / lone pairs, which separates period-2 molecules). The weak-vertex weighting on strands suggested by the owner is the next arm, not yet run.
