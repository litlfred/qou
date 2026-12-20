# Ratio-only version of the step rule: preregistration

Written before scoring. Scope (a), Conditional. Owner question: do we need lengths, or only length ratios?
Rule used: one-sided profile C(p) = (q^(p+1) - 1)/(q^2 - 1), p = mean period, r_e = unit * C(p). In a ratio the unit (|Q|, the Compton length, alpha, so Reading R-C) cancels. Only ForwardHitResponse remains. Data: computations/data/nist-webbook-*/constants.json; 15% cut; alkali dimers excluded (known shell failure); no new molecules available (no HF sheet).
Tests:
- R1: r_e(AB)/r_e(H2) for the 12 non-alkali molecules (10 in-sample + HBr HI ICl held out minus H2 itself = 12).
- R2: series ratios: HBr/HCl, HI/HCl, HI/HBr, Cl2/F2, Br2/Cl2, I2/Cl2, I2/Br2.
- R3: B_e(AB)/B_e(H2) = (mu_H2/mu_AB)(r_H2/r_AB)^2 with standard main-isotope masses (mass input is data, not a prediction).
- R4: omega_e ratios: the step rule has no kappa, so not testable; recorded as untested.
Predictions: R1 passes 10 of 12; F2 and Cl2 fail (their -11% against H2's +6.6% bias gives about -17%). R2 passes all 7 (errors partly cancel). R3 passes at most 8 of 12 (the error in r doubles in B_e). The ratio test is not more discriminating than the absolute one, since H2 sets the same bias.


## Units erratum (2026-12-12, PR 13879)
The unit written "lambda_C" here, with r_e/lambda_C = rho alpha = 0.0102, is l_E = hbar c/E_h = lambda_C/alpha^2 (r_e/lambda_C = rho/alpha = 192). Numbers and rankings are unchanged; see `UNITS.md`.
