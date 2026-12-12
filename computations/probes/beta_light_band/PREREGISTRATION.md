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
