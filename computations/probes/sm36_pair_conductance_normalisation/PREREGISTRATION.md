# Preregistration: finite-size FCC pair conductance and the 1/A normalisation (written before any run)

2026-12-12. Owner question: pair conductance rises and saturates; divide by A, or take ln? Scope (a); no fit; pairing target (G*A flat, level 29.4 eps) is NOT used as an input.

Setup: corpus `cond_pair(N)` (repulsive_strength_from_network/network_conductance_probe.py): FCC ball of N sites, unit conductance on nearest neighbours, effective conductance between the innermost site and its first neighbour. mpmath, 20 dps. A in {17, 56, 57, 150, 151, 300}.

Readings (fixed now):
- R1 (divide by A): G = c(A)/A, so G*A = c(A). Flat criterion: max c / min c < 1.10 over the six A.
- R2 (ln): G = c(A)/ln A, so G*A = c(A) A / ln A, criterion same 1.10. (Included only to show the trend; it grows ~A / ln A and cannot be flat.)
- R3 (saturation limit): G = 6/A, flat by construction (tautology; no test).

Predictions: P1 c(A) is non-decreasing in A. P2 R1 fails the 1.10 flatness criterion (c still rising toward 6 at A = 17..300). P3 R2 fails by orders of magnitude. If P2 fails, R1 is flat at that tolerance and 1/A follows from finite-size conductance up to the level.

Not tested: the level (29.4 * eps), the +25 % bump at A 100-150, the 18 -> 34 -> 22 bin swing. Free choices: none beyond the ball ordering fixed by the corpus function and the 1.10 threshold. Empirical input: none.
