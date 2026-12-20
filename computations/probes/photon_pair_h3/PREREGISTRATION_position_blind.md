# Preregistration: which vertex gives a position-blind -h^2 on the loop? (2026-12-12, before running)

Setup: irreps of H3 as in `four_signs_probe.py` (2-dim, 1-dim sigma=q, 1-dim sigma=-1/q). Odd join of vertices u, w with the TRUE inverse (whole-word inverse, not letterwise bar): J(u,w) = -(u - u^-1)(w - w^-1). Words are all words of length <= 3 in sigma0^±1, sigma1^±1.

Predictions
- Q1: for the photon vertex v = s0 s1^-1 and w = s1 s0^-1, J(v,v) and J(v,w) with true inverse are NOT equal to -h^2 times the identity on the 2-dim irrep.
- Q2: the words u with u - u^-1 = +-h * Identity on all three irreps are exactly the single generators s0^±1, s1^±1 (u = s^-1 gives -h).
- Q3: hence the only vertices for which the join is the position-blind -h^2 on all irreps are single generators; no word of length 2 or 3 qualifies.
Negatives are reported. A Lean class is written only if a word other than a single generator qualifies.
