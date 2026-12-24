# Preregistration addendum: mirror test with strand weights and framing (2026-12-05)
Setting: Jimbo R on (C^2)^3 (as in computations/probes/flavour/c1_labelled_trace_probe.py), Cartan K = diag(q, 1/q) per strand,
weight sectors by number of u strands nu (nu = 2: proton uud, nu = 1: neutron udd). Framing correction derived, not chosen:
a', b' = scalars of the K-partial trace of R and R^-1 (Markov stabilisation), f = tr (a'/b')^(-e/2) (a' b')^(-(n-1)/2).
Predictions (exact sympy):
Q1. Electron s1 s2 s1 and trefoil s1^3 s2 differ from their mirrors in the total weighted trace (not only in the bare trace).
Q2. V^3 total is mirror-even; but the sectors nu=2 and nu=1 are individually NOT mirror-even, and the mirror swaps them
    up to the bar involution (p <-> n label bit): f_p(mirror V^3) != f_p(V^3).
Q3. Every sector difference vanishes at q = 1.
Falsifiers: Q1 if either word is mirror-equal; Q2 if sector values are mirror-equal; Q3 if any difference is nonzero at q = 1.
