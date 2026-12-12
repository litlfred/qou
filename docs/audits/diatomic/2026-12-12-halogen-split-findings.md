# Halogen-split rule: findings (issue #13793, PR #13794)

Scope (a) negative-to-neutral. Nothing wired, no ACCURACY row, no Lean class. All molecules were seen before the rules were written (see preregistration), so these are consistency checks, not tests. Probe: computations/probes/diatomic_halogen_split_probe.py; output: 2026-12-12-halogen-split-output.json.

Percent error of predicted kappa against NIST-derived kappa (15% pass):

| rule | H2 | HCl | N2 | CO | O2 | NO(2.5) | F2 | Cl2 | pass |
|---|---|---|---|---|---|---|---|---|---|
| S0 n kappa(H2) | 0 | 11.4 | -24.8 | -9.3 | -2.2 | -9.9 | 22.3 | 78.2 | 5/8 |
| S1 anchor F2, 1/rho | 55.7 | 0.9 | -20.9 | -7.2 | -6.5 | -9.6 | 0 | 3.5 | 6/8 |
| S1 anchor Cl2, 1/rho | 50.5 | -2.5 | -23.6 | -10.3 | -9.7 | -12.6 | -3.4 | 0 | 6/8 |
| S3 anchor F2, 1/rho^2 | 196.5 | 11.8 | 1.7 | 16.2 | 9.3 | 11.0 | 0 | -26.5 | 5/8 |
| S4 anchor F2, 1/rho^3 | 464.7 | 23.8 | 30.8 | 45.4 | 27.8 | 36.1 | 0 | -47.8 | 1/8 |

Preregistered predictions: P1 (Cl2 from F2 within 10%) held, 3.5%. P2 (HCl within 5%) held, 0.9%. P3 (fails for H2) held, +55.7%. P5 (N2 underpredicted about 20%) held, -20.9%. P4 was half wrong: S3 and S4 are worse for Cl2 as predicted, but S3 is better than S1 for N2 (1.7% against -20.9%).

Reading: kappa = n kappa_unit rho_ref/rho, anchored on F2, describes the heavy-atom diatomics and HCl to 3.5% (halogens and HCl), 7-10% (CO, O2, NO), but not N2 (-21%) and not H2 (+56%). Cl2 and F2 are then one family with unit 0.302 E_h/a0^2 scaled by 1/rho. Two honest limits: the anchor (F2 or Cl2) is a measured input, so the unit kappa_unit remains underived, and 1/rho is a choice among three exponents tried, chosen on seen data. No exponent fits N2 and the halogens together (S3 fits N2 and breaks Cl2). Genuine test needs Br2 and I2 (not in library/): S1 predicts kappa from rho alone.
