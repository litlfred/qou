# Preregistration: period-dependent Morse width, arithmetic vs q-mean period (scope a)

Follows 2026-12-12-morse-width-findings.md (all constant-kappa rules failed, errors monotone in period).
HONESTY FLAG: these candidates were chosen AFTER seeing that trend, so they are trend-informed, not clean predictions. Any pass is in-sample. Committed before scoring.

## Rule
a = kappa / r_e, kappa = k0 * (1 + (pbar - 1)/r), r = sqrt(q+1+1/q), periods as in the r_e rule (H 1; C,N,O,F 2; Cl 3; Br 4; I 5).
- Means of the two atoms' periods (owner question "mean or q-mean?"):
  - AM: pbar = (pA+pB)/2 (the corpus K0-linear mean, 2026-12-12-n15-average-is-k0-additivity.md).
  - QM: pbar_q solving [pbar_q]_q = ([pA]_q+[pB]_q)/2, [n]_q = (q^n - q^-n)/(q - q^-1)... frozen as the plain q-number (q^n - 1)/(q - 1).
  Only HCl (periods 1,3) differs between AM and QM; the other 11 have equal periods or equal-period atoms, so the two arms agree there. Report both.
- k0 candidates (frozen): k0 = ln q/hbar_q (1.0555) and k0 = 1.
Pass 15% (also 30%) on w_e x_e, same 12 molecules and inputs as the previous test.
Predictions: P1 at least one rule passes 6+ of 12 at 30% but few at 15%; P2 AM and QM differ only on HCl; P3 H2-family (period 1) stays too low for k0=1 (needed kappa ~1.4).
