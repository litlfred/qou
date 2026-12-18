# Br2 and I2 held-out test of the halogen 1/rho rule: preregistration (issue #13793)

Written and committed before the Br2 and I2 NIST PDFs were opened. Br2/I2 are the only molecules not seen before the rule S1 was written.

Rule S1 (fixed, from the halogen-split preregistration): kappa = n kappa_ref rho_ref / rho, n = 1 for single bonds, anchor F2 (kappa 0.302 E_h/a0^2, rho 2.668), with the Cl2-anchored version as comparison. Inputs per molecule: r_e only (to get rho); omega_e then gives the measured kappa = mu omega_e^2 for scoring. Atomic masses: Br 78.9183376 (79Br79Br; the isotopologue 79Br81Br is the common NIST row if given, use the row the page lists and say which), I 126.904473.

Predictions fixed now:
- Q1: S1(F2 anchor) predicts kappa(Br2) and kappa(I2) each within 15%. Prior expectation: Br2 passes, I2 is the likely fail; P(both pass) about 0.4.
- Q2: errors have the same sign as Cl2's (+3.5%), i.e. overprediction, growing with ρ.
- Q3: S3 (1/rho^2) underpredicts both by more than 25%.
Transcription of the constants is by hand from the PDFs; if the layout is garbled, flag it. Result reported either way; scope (a), nothing wired.
