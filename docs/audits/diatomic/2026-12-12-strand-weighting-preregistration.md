# Preregistration: weak-vertex strand weighting of the mean period (scope a)

Owner prompt 2026-12-12 15:12Z: averaging over strands may need weights (weak vertex operator). Committed before scoring.

Rule: r_e = a0 (|Q|/alpha)(1+(pbar_w - 1)/r), pbar_w = (w_A p_A + w_B p_B)/(w_A + w_B). Only heteronuclear-period molecules change: HCl, HBr, HI, ICl (HD, CO, NO, homonuclear unchanged).
Weight: handed factor f = (1+o)^(-k), o = tanh(ln q), k in {1,2}. Assignments (the choice of which atom is "handed" is not derived; both reported): H = heavier (higher period) atom carries f; L = lighter atom carries f. Control: unweighted mean. Pass 15% on r_e.
Predictions: the factor f = 0.9 (k=1) / 0.81... shifts pbar by under 5% of the period gap so verdicts change for at most one molecule; no arm beats control by more than one pass. Also record changes in the error of each.
Option 2 (iterated unfolding as geometric partial sum) was already tested as the geometric-step arm of 2026-12-12-qspiral-step-findings.md: negative; not repeated. Option 4 (GS absorption count) needs a word per molecule; no corpus word exists for these, so not testable without inventing one: not run.
