# Findings: screening readings of the effective charge product (issue #13793)

Preregistration (with contamination disclosure) committed first: `2026-12-12-screening-preregistration.md`. Probe `computations/probes/diatomic_screening_probe.py`, output `2026-12-12-screening-output.json`. Scope (a); nothing wired.

Measured zeta = kappa rho^3/(2n) and prediction error (pass line 15 percent):
| molecule | zeta | S1 Slater product | S2 Slater reduced | S3 valence-count reduced |
|---|---|---|---|---|
| H2 | 0.508 | +96.8 % | -1.6 % | -1.6 % |
| N2 | 2.193 | +594 % | -11.1 % | +14.0 % |
| CO | 1.974 | +649 % | -3.9 % | +21.6 % |
| HCl | 2.317 | +163 % | -62.9 % | -62.2 % |

Q1 to Q4 all held as predicted: S1 fails everywhere; S2 passes H2, N2, CO and fails HCl; S3 within 25 percent on N2 and CO, fails HCl; no candidate passes all four.

Reading, with the contamination caveat: the reduced charge Z1 Z2/(Z1+Z2) matches the three molecules whose pairs have comparable charge (H2, N2, CO) and misses HCl by a factor 2.7, where one partner is hydrogen with Z = 1 against Cl at 6.1 (prediction 0.86 against 2.32). The match on H2 was built in; N2 and CO are weak evidence only because I knew the targets; the partner-asymmetric case HCl, the one genuinely informative, fails. The rule also borrows Slater screening (empirical) or bare valence counts, neither derived from the corpus. Conclusion: no screening or electron-count reading is supported; a clean test needs O2, F2, NO, Cl2 (not supplied), chosen so that homonuclear and asymmetric cases are both present.
