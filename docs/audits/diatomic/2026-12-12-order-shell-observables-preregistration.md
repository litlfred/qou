# Bond order and shell depth as explicit observables in the length and kappa tests: preregistration (issue #13793, PR #13794)

Owner request via coordinator 13:51Z: add bond order and shell depth as observables, with units. Written and committed before scoring.

## Observables and units
| observable | symbol | units | source in QOU (reading) | how entered |
|---|---|---|---|---|
| bond order | n | dimensionless, integer or half-integer (NO = 2.5 diagnostic) | strand / crossing count of the bond braid (single kink, Hopf, trefoil), InChI-thread table (PR 13822, ansatz) | table value, not fitted |
| shell depth | p_bar = (p1+p2)/2 | dimensionless count (principal quantum number of the valence shell = period of each atom) | tower level / q-spiral step count (one spiral step per shell; reading, unproved) | atom table: H 1; C, N, O, F 2; Cl 3; Br 4; I 5 |
| bond length | r_e | length: a0 = 0.529177 A, or lambda_C = a0 alpha = 3.8616e-3 A | causal distance (quantum pressure |Q| = q hbar_q^2, hbar_q^2) times lambda_C; needs alpha for a0 | measured (NIST), score target |
| force constant | kappa | energy / length^2: E_h / a0^2 = 15.57 N/m in SI scaling units | second derivative of the electronic energy at r_e | measured (NIST, mu omega_e^2), score target |
| reduced mass | mu | m_e | CAL-1 unit | atomic masses |
Dimensionless forms: rho = r_e/a0 = (r_e/lambda_C)/alpha; kappa_tilde = kappa a0^2/E_h.

## Forms fixed now (no fitted constant; exponents from a declared grid)
Length: rho = rho0 p_bar^a n^(-b), with rho0 = hbar_q^2/alpha = 1.346 (the L1 length; the H2 landing -4% was seen), a in {1/2, 2/3, 3/4, 1}, b in {0, 1/4, 1/3, 1/2}: 16 forms.
Stiffness: kappa_tilde = n kappa_H2 p_bar^(-c), kappa_H2 the measured H2 value (a measured unit, as in earlier rules), c in {1/2, 2/3, 1}: 3 forms.
Pass rule: 15% per molecule, ten molecules (NO included at n = 2.5, as diagnostic).

## Contamination
All ten molecules and their r_e, kappa were seen. A quick look at the measured ratios while writing this suggests a = 0.77 and b = 0.23 for rho, so grids around those values are NOT out of sample; the grid has 16 length forms against 10 molecules, so one passing form is chance-level evidence. Held-out is not available (Br2, I2 already in). Scope (a).

## Predictions fixed now
P1: no length form passes all ten; the best form passes at most 8/10 (the exponent a needed is not in a q-spiral step form).
P2: b = 0 forms fail N2, CO, O2 beyond 15% for every a that passes the single bonds.
P3: the stiffness forms pass at most 6/10; c needed differs between F2 (0.29), Cl2 (0.52) and I2.
P4: no form is better than the plain bond-order rule (5/10) by more than 2 molecules once Br2 and I2 are included.


## Units erratum (2026-12-12, PR 13879)
The unit written "lambda_C" here, with r_e/lambda_C = rho alpha = 0.0102, is l_E = hbar c/E_h = lambda_C/alpha^2 (r_e/lambda_C = rho/alpha = 192). Numbers and rankings are unchanged; see `UNITS.md`.
Also: the line rho = (r_e/lambda_C)/alpha should read rho = (r_e/lambda_C) alpha.
