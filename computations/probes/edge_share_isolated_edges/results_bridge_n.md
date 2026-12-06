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
