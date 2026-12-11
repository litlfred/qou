# Preregistration: FCC ball contact count against Bezdek–Reid (arXiv:1210.5756)

Written before the probe ran. Gap: bond-length/cell c(A) (qou-mbfv; PR 12152). Scope (a) only; nothing wired.

Setup: site-centred FCC ball (first n sites by squared distance, lexicographic ties, as in coulomb_alpha_one_radius/PREREGISTRATION-c-of-A.md). Contacts E(n) = number of nearest-neighbour pairs (12 per bulk site). Surface coefficient k(n) = (6n - E(n)) / n^(2/3), exact integer/rational arithmetic, no floats in the count.

Predictions (fixed now):
- P1: for every n in 2..500, 0.926 <= k(n) <= 7.862 (the Bezdek–Reid bracket on 6n - k n^(2/3)).
- P2: k(n) for the ball is above the lattice-packing value 3.665 for all n in 2..500 (a ball is not an optimal packing cluster).
- P3: k(n) is non-monotone for small n and settles within 10% of one value for n >= 200 (the surface term is a power law with a stable coefficient).
Failure of P1 would mean a counting error; failure of P2 or P3 is a recorded negative for the c(A) lattice-surface reading.

## Result (appended after the run; predictions above unchanged)
P1 FAILED (k exceeds 7.862 for n above about 50, max 8.52). Reason: the bracket bounds the best possible cluster, and a site-centred ball is not extremal, so this is a misspecified prediction rather than a counting error. P2 held. P3 FAILED (tail spread 7.52 to 8.40, 11%, shell-closing oscillation). Scope (a): the ball surface coefficient is about 7.5 to 8.4, roughly twice the lattice-packing 3.665 and not a bulk-stable constant.
