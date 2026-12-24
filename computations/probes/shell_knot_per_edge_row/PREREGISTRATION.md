# Preregistration: a knot per edge row, chosen by the cell geometry (qou-jn4w, issue 12124)

Committed and pushed BEFORE any run. Nothing here is compared to a measured gap before the
rules are fixed. No fitting; CAL-1/2/3 only. Scope (a)/(b) negatives only.

## Part A. Choice rule from cell geometry

Ordering: `build_fcc_shell_ordering(max_a=260, layers=False)`, the radial production default.
(The earlier shell_knot_volume audit called its complex "layer fold, F1"; the evaluator in
that probe used the default radial ordering. That label is corrected in the same push.)

For a nucleus of A = 4n sites, the edge row is the last 6 sites placed (indices A-6..A-1).
For each of them, g_i = number of earlier sites at squared distance 2 (FCC nearest neighbours,
the contacts counted by the evaluator's placement rule). Contact gain, capped to 1..3 as
exponent e_i = min(max(g_i,1),3).

- R1: word = s1^{e1} s2^{-e2} s1^{e3} s2^{-e4} s1^{e5} s2^{-e6} on 3 strands, closed.
- R2: same word, but e_i = min(max(d_i,1),3) with d_i the site degree of the i-th last site
  in the final cluster (all contacts, not only earlier ones).

The rule is fixed by the cell geometry alone: no volume, no gap, no census enters. A rule
output that is not hyperbolic (SnapPy all-positive solution) is recorded as such, volume 0.

Knot identity: SnapPy `exterior().identify()` names, plus volume at 50 digits. The reference
set is the 14 hyperbolic knots of PR 12129 (8_5, 8_9, 8_10, 8_16, 8_17, 10_64, 10_79, 10_91,
10_94, 10_99, 10_100, 10_104, 10_106, 10_109) plus 4_1 and the Borromean rings, matched by
volume to 1e-20.

Trials (2, fixed): V-R1 and V-R2. Statistic: closures C' = n in {4,10,14,20,25,35,41,63}
(erratum of the shell_knot_volume prereg). A trial PASSES if the knot identity (volume) at
at least 5 of the 8 closures differs from the identity at BOTH n-1 and n+1. Control: the same
statistic at 8 randomly fixed non-closure n (seed 0, n in 2..63 outside C' and its neighbours)
must be reported next to it; a pass counts only if the control is at most 3 of 8.
Descriptive, not trials: which reference knots appear at which n; this is reported with n=8
and no p-value claimed.

Any later comparison to observed gaps (N=50, 82, 126 and the S2n gaps) is descriptive only
(5 data points) and is not used to choose between R1 and R2.

## Part B. Clifford/Lichnerowicz l.s route

Exact sympy check that the Dirac oscillator D = alpha.(a p - i b m beta r) + beta m satisfies
D^2 = a^2 p^2 + b^2 m^2 r^2 + m^2 - a b m beta (3 + 2 sigma.L), so l.s/(hbar Omega) = -2 with
hbar Omega = a b hbar, independent of q (a=q^-1, b=hbar_q lambda). Tabulate the reduction
factor needed to reach the Nilsson window (2 kappa 0.10-0.16) and compare to the corpus
premise (q0-1)/2 = 0.055 (a premise of RadialSpinOrbitReductionHypothesis, not derived here).
Scope (b) if the algebra confirms q-independence: the Lichnerowicz route cannot supply a
q-dependent strength; scope (a) for the corpus premise.
