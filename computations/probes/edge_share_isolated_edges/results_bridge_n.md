# Results: bridge share against tetrahedra joined (scope a, nothing wired)
Preregistration: PREREG_BRIDGE_N.md. Baseline S0 (share 1/2), corpus coulomb_energy_mev, folded-Yukawa shell. Probe: bridge_n_probe.py; witness bridge-n-test.witness.json.

| nucleus | bridge edges | mean n_b | D(S0) MeV | D(AME) MeV | solved s_b | s_b / (1/2) |
|---|---|---|---|---|---|---|
| 8Be | 7 | 1.14 | 4.39 | -0.09 | 0.201 | 0.40 |
| 12C | 11 | 1.64 | 12.88 | 7.27 | 0.263 | 0.53 |
| 16O | 12 | 2.00 | 37.03 | 14.44 | -0.305 | -0.61 |
| 20Ne | 8 | 2.75 | 40.72 | 19.17 | -0.739 | -1.48 |

H1 (flat s_b/(1/2) near 3/8) is FALSIFIED as the whole story: the ratio falls monotonically with n_b and becomes negative at 16O and 20Ne. 8Be alone is near 3/8 (0.40), so a 3/8-type reduction fits the first multiple only.
Reading: for 16O and 20Ne no non-negative bridge share reaches AME, so the excess there is not mainly on the bridges. Edges inside and shared between tetrahedra and the cells must also be reduced. s_b is solved against AME, so it is a diagnostic, not a rule. Not tested: n_b defined another way; the ladder baseline (PR 12275).

## Re-run on the best baseline (uncapped triangle-count share z_D^(n_t/n_e), PR 12238 class, plus Pauli ladder, PR 12275)
Probe: bridge_n_probe_le.py; witness bridge-n-test-LE.witness.json. Same corpus coulomb_energy_mev column. Non-bridge edges at z_D^(n_t/n_e); bridge edges solved.

| nucleus | D(LE) MeV | D(AME) MeV | solved s_b | s_b / z_D |
|---|---|---|---|---|
| 8Be | 5.74 | -0.09 | 0.294 | 0.48 |
| 12C | 15.44 | 7.27 | 0.316 | 0.52 |
| 16O | 41.14 | 14.44 | -0.320 | -0.52 |
| 20Ne | 44.18 | 19.17 | -0.815 | -1.33 |

The ladder cancels in D(n alpha) (N = Z, same shift per alpha), so D(LE) equals the S6 values of results_alpha.md; the ladder changes B(4He) and the whole table, not the multiples. Conclusion unchanged: flat ratio falsified, sign change at 16O. Against PR 12306 (cell-level bridge shares): its lone-edge z_D and clamped charge raise bridge shares and raise the 8Be overbinding (6.07, 9.60), while lowering table error 4.56 to 4.08 percent. This test says 8Be wants bridge share near 0.5 z_D (lower), so bridge multiples and surface edges want opposite-sign corrections, as that thread suspected. Scope (a), nothing wired.
