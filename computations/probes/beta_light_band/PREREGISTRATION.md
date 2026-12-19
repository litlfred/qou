# Beta Q error in the light band A < 40 (preregistered 2026-12-12, before any run)

Context: the group-concentration probe (PR 13772) found A < 40 carries 23.3 % of the beta squared Q error from 12.6 % of the transitions (enrichment 1.85, median signed error -8.50 MeV). This probe splits that band. Diagnostic only; model and witnesses untouched; nothing wired; zero fit.

Literature first: in the liquid-drop picture the light nuclei are where the surface term and the A^(-1/3) corrections dominate and where the symmetry coefficient is known to be reduced by the surface-symmetry term (Myers and Swiatecki 1966); the alpha-conjugate structure at N = Z = 2n is a separate feature of the light chart. Corpus side: the production symmetry term already has the surface factor 1/(1 + kappa A^(-1/3)) with kappa = 9/(4 q0) (ACCURACY.md row A16, the Q_beta arm).

Quantities (fixed now). Same 1009 transitions and signed error e = dqn + ddb as the group probe, restricted to parents with A < 40 (127 transitions). Parent and daughter binding errors dP = B_pred(A,Z) - B_AME(A,Z) and dD = B_pred(A,Z+1) - B_AME(A,Z+1), so e = dqn + dD - dP. a = |N - Z| / A of the parent.
Predictions (thresholds fixed now):
- LB1 Very light dominance: transitions with A <= 12 carry more than 50 % of the A < 40 squared error.
- LB2 Asymmetry shape: |Spearman(e, a)| within A < 40 is above 0.5 (the same isospin-slope shape as the whole table).
- LB3 Common mode: the Pearson correlation of dP with dD within A < 40 is above 0.5, so e is a small difference of two large binding errors and the Q error is not the binding error.
- LB4 Surface: the median of dP / A (the per-nucleon parent binding error) in A < 40 is larger in magnitude than the same median in A 40-99.
- LB5 Alpha-conjugate: parents with N = Z (or Z = N within 1 for the transition parent) are not special: the median e of transitions whose parent has |N - Z| <= 2 differs from the rest of A < 40 by less than 2 MeV in absolute value.
Falsified items are listed as falsified. Also reported: median dqn (a constant), median e by A band within A < 40 (<= 12, 13-24, 25-39), and the five largest squared errors by nuclide. No level constant is applied anywhere.

## Result (run 2026-12-12 after the preregistration commit 6ea0710; witness beta-light-band.witness.json)
127 transitions with A < 40, total squared error 12443 MeV^2, median signed error -8.50 MeV, median dqn -0.017 MeV (so the whole error is the binding difference).
| Prediction | Measured | Verdict |
|---|---|---|
| LB1 A <= 12 carries more than 50 % of the band's squared error | 12.2 % (A 13-24: 40.5 %; A 25-39: 47.3 %) | falsified (the band is spread over A 13-39, not the lightest nuclei) |
| LB2 abs Spearman(e, abs(N-Z)/A) above 0.5 | -0.787 | confirmed (the more asymmetric the parent, the more negative the error) |
| LB3 Pearson(dP, dD) above 0.5 | 0.948 | confirmed (Q error is a small difference of two large, nearly equal binding errors) |
| LB4 median abs parent binding error per nucleon larger than at A 40-99 | 0.608 vs 0.674 MeV | falsified (no extra per-nucleon binding error in the light band) |
| LB5 near-N=Z parents differ from the rest by under 2 MeV | +6.76 MeV (11 near, 116 far) | falsified (the 11 near-N=Z transitions are about 7 MeV less negative) |
Median signed error per sub-band: -9.82 (A <= 12), -8.13 (13-24), -8.39 (25-39) MeV. Largest individual errors (e, parent error dP, daughter error dD in MeV): (A,Z)=(20,5) -20.6, 28.2, 7.6; (29,9) -19.5, 19.2, -0.4; (28,9) -19.3, 11.0, -8.2; (15,4) -18.4, 19.8, 1.4; (13,4) -18.2, 10.3, -7.9, all very neutron-rich (Z 4-9, N 9-20).
Reading (scope a, diagnostic): the light-band excess is the same isospin-slope shape as the whole table (LB2), not a surface or per-nucleon binding effect (LB4) and not a very-light-nuclei effect (LB1): the parent binding error is common-mode with the daughter's (LB3), and what survives in Q is the difference, which grows with neutron excess (the A < 40 chart has relatively many extreme-asymmetry parents, e.g. 20B, 29F, 28F, 15Be, 13Be). So the light-band enrichment (1.85) is largely the asymmetry driver (enrichment 3.4 at |N-Z|/A >= 0.3) seen through the chart's composition, not a separate mechanism; this is a reading from correlations, not a decomposition test (it was not preregistered to condition on asymmetry). Nothing wired.
