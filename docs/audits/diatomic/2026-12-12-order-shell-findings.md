# Bond order and shell depth as observables: findings (issue #13793, PR #13794)

Scope (a). Nothing wired, no ACCURACY row, no Lean class. Preregistration committed first (59f3dddbb). Probe: computations/probes/diatomic_order_shell_probe.py; output 2026-12-12-order-shell-output.json. All 16 length forms and 3 stiffness forms are reported in the output; table below shows the ones passing 8/10 or the nearest comparisons.

Units of each observable: bond order n, dimensionless (integer or half-integer; NO at 2.5 is a diagnostic); shell depth p_bar, dimensionless count (mean period, principal quantum number of the valence shell); r_e in A, a0 (0.529177 A) or lambda_C = a0 alpha (3.8616e-3 A); kappa in E_h/a0^2 (SI scaling unit 15.57 N/m); mu in m_e.

Length rho = (hbar_q^2/alpha) p_bar^a n^(-b), percent error, 15% pass (pass counts out of 10 molecules):

| a, b | H2 | HCl | N2 | CO | O2 | NO | F2 | Cl2 | Br2 | I2 | pass |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 3/4, 0 | -4 | -6 | +9 | +6 | -1 | +4 | -15 | -18 | -12 | -11 | 8 |
| 1, 1/4 | -4 | +12 | -1 | -4 | -1 | -2 | +1 | +7 | +25 | +34 | 8 |
| 1, 1/3 | -4 | +12 | -10 | -13 | -6 | -9 | +1 | +7 | +25 | +34 | 8 |
| 1, 0 | -4 | +12 | +30 | +26 | +18 | +24 | +1 | +7 | +25 | +34 | 4 |
| 2/3, 0 | -4 | -11 | +3 | 0 | -6 | -2 | -20 | -26 | -21 | -22 | 6 |
Stiffness kappa = n kappa_H2 p_bar^(-c): c = 2/3 passes 4/10 (best), c = 1/2 3/10, c = 1 1/10. Needed c from the measured halogens differs: F2 0.29, Cl2 0.52 (P3).

Preregistered predictions: P1 held (no form passes all ten; the best pass 8/10, three forms tie). P2 half wrong: forms with b = 0 and a = 1 fail N2, CO, O2 as predicted (+18 to +30%), but a = 3/4, b = 0 passes them (and 8/10 overall) with no bond-order dependence at all, because the second-row diatomics all have p_bar = 2 and the same a puts them in range. P3 held (best kappa form 4/10, needed exponent drifts). P4 failed for the length (8/10 against the plain bond-order rule 5/10 on kappa, a different observable but the margin is +3): best length forms beat the plain rule; stiffness forms do not (max 4 against 5).

Reading: shell depth does more than bond order for r_e: a depth-only power a = 3/4 (8/10, no b) or a = 1, b = 1/4 to 1/3 (8/10) reproduce 8 of 10 bond lengths from hbar_q^2/alpha with no per-molecule fit. Caveats: 16 forms against 10 molecules is chance-level for one pass; the contaminating H2 anchor and the exponent grid were chosen after a look at the ratios; the exponents 3/4, 1/4 and 1/3 have no QOU derivation; Br2/I2 are no longer held out; and the length still depends on alpha for the unit. The two 8/10 families disagree (b = 0 versus 1/4), so bond order is not separately identified. Stiffness is not repaired: no form beats 4/10, so a length does not give kappa.


## Units erratum (2026-12-12, PR 13879)
The unit written "lambda_C" here, with r_e/lambda_C = rho alpha = 0.0102, is l_E = hbar c/E_h = lambda_C/alpha^2 (r_e/lambda_C = rho/alpha = 192). Numbers and rankings are unchanged; see `UNITS.md`.
