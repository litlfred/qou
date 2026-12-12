# Preregistration: Morse width from the Reeb amplitude (anharmonic ω_e x_e), scope (a)

Issue 13793 (diatomic thread). Written and committed BEFORE the probe computes any score.
Nothing wired; Conditional at most. Probe: computations/probes/diatomic_morse_width_probe.py.

## Literature first
Morse 1929 (V = D(1-e^{-a(r-r_e)})^2, E_v = hw(v+1/2) - (hw)^2/(4D)(v+1/2)^2 so w_e x_e = hbar^2 a^2/(2 mu h c) in wavenumber); Dunham 1932 (general expansion); Birge-Sponer 1929 (D_e from the vibrational ladder). Corpus: the Reeb amplitude q^x has second difference |Q| = (q-1)^2/q and third difference (q-1)^3 q^x, so cubic/quadratic = q-1 per step (an identity for any exponential, so NOT evidence by itself). Measured data not used as input anywhere below except as the scored target.

## Hypothesis
Morse shape from Reeb exponential q^{-x}: width a = kappa / r_e, with kappa a dimensionless QOU number fixed before looking at w_e x_e. Prediction: w_e x_e = hbar^2 a^2 /(2 mu h c).

## Candidate kappa (frozen, four only)
- K0: a = ln q * r / u with u = a0|Q|/alpha (one q-spiral step is the length unit; a independent of r_e).
- K1: kappa = ln q / hbar_q = 1.0555.
- K2: kappa = r = sqrt(q+1+1/q) = 1.7352 (spiral ratio).
Control (a FIT, labelled): the single constant kappa minimising the maximum error over the set. It shows whether the form a ~ 1/r_e works at all.

## Targets and pass line
12 molecules with w_e x_e on NIST sheets: H2, HD, D2, HCl, N2, O2, F2, Cl2, Br2, I2, CO, NO. (HBr, HI, ICl, Li2, Na2 sheets have no w_e x_e: not testable.) Inputs: r_e and reduced mass (isotopic atomic masses) only. Pass: |error| <= 15%; also report 30%.

## Predictions (before running)
P1: K1 fails on most (kappa ~1 below typical empirical a r_e ~1.4-2). P2: K0 fails on all (a ~0.23 per A is too small). P3: K2 passes at most 5 of 12. P4: the best-fit constant passes at most 7 of 12 at 15%, i.e. a single kappa does not cover homo- and heteronuclear light/heavy molecules. Any pass is reported as an in-sample reading, not a derivation (kappa chosen from a list of four).
