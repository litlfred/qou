# Halogen-split rule: preregistration (issue #13793, PR #13794)

Owner choice on the decision card, 2026-12-12: "Preregister a halogen-split rule".

## Problem
The bond-order rule kappa = n kappa(H2) fails for F2 (+22%) and Cl2 (+78%). Measured kappa ratios to H2: HCl 0.899, F2 0.818, Cl2 0.561 (kappa in E_h/a0^2, rho = r_e/a0: H2 1.401, HCl 2.409, F2 2.668, Cl2 3.757).

## Contamination, declared before scoring
All F2, Cl2, HCl, O2, N2, CO, NO numbers above and in earlier findings were seen before this rule was written. No rule here is out of sample on those molecules. The only genuinely held-out tests are molecules not yet in library/ (Br2, I2, which need a NIST upload). Every result below is a consistency check, scope (a), and cannot support a Conditional row.

## Rules (fixed now, no fitted constants except the stated anchor)
- S0 (null): kappa = n kappa(H2). Already fails; kept as baseline.
- S1: kappa = n kappa_ref rho_ref / rho, anchor F2 (n=1, one free choice: the anchor molecule).
- S2: same with anchor Cl2 (second free choice, to show anchor dependence).
- S3: kappa = n kappa_ref (rho_ref/rho)^2, anchor F2.
- S4: kappa = n kappa_ref (rho_ref/rho)^3, anchor F2 (Coulomb-like).
Free choices counted: anchor (2 options) x exponent (3 options) = 5 rules tried, and the order n comes from the InChI-thread ansatz (PR 13822).

## Predictions written before running
P1: S1 predicts Cl2 from F2 within 10% (ratio of rho is 0.710 vs measured kappa ratio 0.686, seen).
P2: S1 predicts HCl within 5% (seen to be near-exact for the same reason).
P3: S1 fails for H2 (predicts +56%) because H2 has no inner shell; so S1 is a heavy-atom rule only.
P4: S3 and S4 are worse than S1 for Cl2 and N2.
P5: S1 underpredicts N2 by about 20% (measured N2 is 33% above bond order 3 in the earlier rule).
Pass threshold 15% per molecule. Result reported whatever it is, with the unit kappa_ref still underived (the rule only moves the question from H2 to F2).
