# Preregistration: is the repulsive strength c an electrical-network conductance ratio? (bean qou-mbfv)
Committed before code. Scope (a). Nothing wired. Follows PR 12069 (needed c: k'=4: 10.04 at d=3/2, 9.546 at d*=1.4746; k'=3: 2.988, 2.913). Owner question 2026-12-05: does the strength come from the electrical network?
## Literature (text only)
Rayleigh monotonicity; effective resistance (Klein-Randic 1993); corpus ElectricalFoldingRebound: pleating raises conductance (K3 3/2 -> 2, unit K4 hinge 2 -> 8/3), turnaround y^2 ratio C/C_fold = 3/4.
## Candidate set (fixed now; N is the trial count)
Unit-conductance graphs, nearest pair effective conductance:
- K_n, n = 2..6 (n/2): 5 values.
- Corpus pleating ratios: 4/3, 3/4, 8/3, 2/(3/2)=4/3 (same), K4 hinge 2 -> 8/3: values {4/3, 3/4, 8/3}: 3 values.
- Site-centred FCC ball cluster (the corpus sequence of PR 11819), conductance between the two innermost nearest sites, A = 2..13: 12 values; plus infinite FCC (z/2 = 6): 1 value.
N = 21 candidates, tested against 4 targets (k' in {3,4} x d in {3/2, d*}) with a +-3 % window; also the reciprocals of each candidate: N_total = 42 values x 4 targets.
## Predictions
- N1: the chance expectation is about 42 x 4 x (window fraction); the number of hits equals chance within a factor 3 (no network signal) -- stated now so a positive can be judged against it.
- N2: no candidate hits both targets of one k' (3/2 and d* windows overlap, so a real signal would hit both; one hit near either is reported but flagged).
- N3: conductance ratios from the corpus pleating (4/3, 8/3, 3/4) do not hit any target.
- N4: the FCC cluster conductances grow towards 6 with A and never reach 10.04, so k'=4 gets no network candidate.
## Disposition
Negative if N1 holds; any hit reported with the chance level, not as a derivation.
