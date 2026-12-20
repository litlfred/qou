# Causal distance as the length scale for r_e and kappa: findings (issue #13793, PR #13794)

Scope (a) negative. Nothing wired, no ACCURACY row, no Lean class. Preregistration and addendum committed first (28375b46d, 641a54f2c). Probe: computations/probes/diatomic_causal_distance_probe.py; output 2026-12-12-causal-distance-output.json. alpha enters only as the unit conversion a0 = lambda_C/alpha at the comparison boundary. 5 length numbers x 3 molecule factors = 15 maps tried, all reported (the preregistration says 12; the L5 map added by the addendum accounts for the difference).

Percent error of predicted rho = r_e/a0 (15% pass):

| map | H2 | HCl | N2 | CO | O2 | F2 | Cl2 | Br2 | I2 | pass |
|---|---|---|---|---|---|---|---|---|---|---|
| L1 hbar_q^2, g1 (same length) | -4.0 | -44 | -35 | -37 | -41 | -50 | -64 | -69 | -73 | 1/9 |
| L1 hbar_q^2, g2 (mean period) | -4.0 | +11.7 | +29.7 | +26.2 | +17.9 | +0.8 | +7.4 | +24.8 | +33.5 | 4/9 |
| L1, g3 (spiral q^(p-1)) | -4.0 | -38 | -28 | -30 | -35 | -44 | -56 | -57 | -60 | 1/9 |
| L4 abs(Q) = q hbar_q^2, g1 | +6.6 | -38 | -28 | -30 | -35 | -44 | -60 | -65 | -70 | 1/9 |
| L4 abs(Q), g2 | +6.6 | +24 | +44 | +40 | +31 | +11.9 | +19.3 | +38.6 | +48.2 | 2/9 |
| L4 abs(Q), g3 | +6.6 | -31 | -20 | -22 | -27 | -38 | -51 | -53 | -55 | 1/9 |
| L2 hbar_q, L3 (q-1), any g | +869 to +976 at H2; every molecule +170% to +1400% | | | | | | | | | 0/9 |
| L5 1/sqrt(abs Q) = 9.58 lambda_C, any g | about +9e4% at H2 (about 1000x); every molecule 3e4% to 1.3e5% | | | | | | | | | 0/9 |

Preregistered predictions: P1 held (L1, L4 land H2 within 15% at -4.0%, +6.6%; L2, L3 miss by about 10x). P2 held (g1 fails every molecule beyond H2). P3 held (g2 passes only within H2, HCl, F2, Cl2, and L1-g2 passes exactly those four; L4-g2 passes only H2 and F2; N2, CO, O2, Br2, I2 fail under both). P4 held (g3 worse than g2 for I2: -60% against +34%). P5 held (Coulomb curvature 2n/rho^3 on the mapped rho: L1-g2 gives N2 -79%, CO -75%, HCl -69%, and H2 +122%). P6 held (L5 about 1000x too large). P7 held (with lambda-bar_pi as unit the H2 length needs L = 52442, no QOU number). P8 held (L4 at H2 within 7%: +6.6%). The preregistration text contained one slip: a stray "hmm computed below" in P1, no effect on the maps.

Reading: the quantum-pressure length |Q| = q hbar_q^2, and the near relative hbar_q^2, land the H2 bond length at -4% and +6.6% with no free parameter, in units of the CAL-1 length lambda_C (r_e/lambda_C = 0.0102 against hbar_q^2 = 0.0098 and |Q| = 0.0109). Both were noticed before writing the maps (contaminated, one coincidence to 4 to 7%), and the measured r_e/lambda_C varies 3.6x across the nine molecules while |Q| is one number. A shell-depth factor g2 (mean period) takes L1 to 4/9, but fails N2, CO, O2 (the second row with bond order above 1), Br2 and I2, so r_e is not a function of q and the period alone; bond order shrinks r_e and none of the maps carries it. The Coulomb curvature on the mapped length still fails by 70 to 90%, so a length scale does not repair kappa.

Net: causal distance gives a plausible order of magnitude for H2 only (a numerical coincidence at the 4 to 7% level, not a derivation; the map from a causal distance to Angstroms needs alpha), and does not turn the molecular spectrum into a prediction. Open: the factor g(period, bond order); a nuclear-length route (lambda-bar_pi, the strand-pair range) is 3.7e4 times too small for molecules without alpha.


## Units erratum (2026-12-12, PR 13879)
The unit written "lambda_C" here, with r_e/lambda_C = rho alpha = 0.0102, is l_E = hbar c/E_h = lambda_C/alpha^2 (r_e/lambda_C = rho/alpha = 192). Numbers and rankings are unchanged; see `UNITS.md`.
