# Preregistration: alpha-multiple ratios in the production binding (Elhatisari 1602.04539 lens)

Written 2026-12-05 before running. Comparison-boundary test only; no measured value enters any proof. Source of the question: PR 12225 audit, test stated there.

Quantity: Delta_n = B_pred(A = 4n) - n B_pred(4He) for the alpha-like nuclei 8Be, 12C, 16O, 20Ne, from the production path of `mass_table_comprehensive.py` (strong part `strong_contact_budget_mev`, minus corpus `coulomb_energy_mev`, plus `ShellTerm.delta_b` as the script does), at the script's q0 and masses. Comparison: AME2020 values in `ame_2020_binding_energies.py` (B(8Be) = 56.4995, B(4He) = 28.2957; Delta_2 = -0.0918 MeV, 8Be unbound by 92 keV). Coulomb column labelled separately.
Predictions:
P1. The model's Delta_2 has the measured sign (negative) and |Delta_2 - (-0.0918)| <= 1 MeV. Expected FAIL: the committed 8Be row is 44.72 MeV against 56.50 (about 21 % under), and 4He is not in the committed rows, so 2 B(4He) must be about 56 MeV only if 4He is also about 21 percent under, which is not expected to cancel to 1 MeV.
P2. Delta_n for n = 3, 4, 5 against AME (7.27, 14.44, 19.17 MeV from the paper's values; recomputed from AME2020 values in the probe): model within 25 % of each. Expected FAIL at n = 2 scale, undetermined above.
Falsified by any miss as stated. Not tested: why a 4He cluster should exist in the braid word; the model has no cluster degrees of freedom.
