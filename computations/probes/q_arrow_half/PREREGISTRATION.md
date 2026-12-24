# Preregistration: does the arrow from real q != 1 pick forward-only and give the 1/2? (2026-12-05)

Pushed before running q_arrow_probe.py. Scope (a). Nothing wired. Owner hint (relayed 21:06Z): "Positive real q not 1 gives direction."

## Definitions (exact, sympy; numbers at q0 = 1.10997858275138, 60 dps)
- Hecke eigenvalues q and -1/q; h = q - 1/q = 2 sinh(lambda), q = e^lambda.
- Forward step D+ = q-1; backward step D- = 1-1/q; coupling F(q) = q-1 on the forward letter, F(1/q) on the bar-image (backward) letter.
- Orientation-odd part O = (F(q)-F(1/q))/2, even part E = (F(q)+F(1/q))/2 (bar involution q -> 1/q with sigma <-> sigma^-1).
- premise P = (q-1)/2; T = tanh(lambda/2) = (q-1)/(q+1).

## H1: does q != 1 select forward as the natural orientation?
Three asymmetry indicators at q0: (a) D+ > D-; (b) |q| > |-1/q| (forward channel eigenvalue dominates); (c) the convention-D trace cost prefers forward (from the H3/H4/H5 ILP witnesses: min E over A+ vs A-, forward cheaper?). SUPPORTED iff all three select forward. Otherwise REFUTED as a unique selector (the arrow exists, its direction depends on which quantity is asked). All three vanish at q=1 (checked symbolically: D+ - D- = (q-1)^2/q, q - 1/q, and the A+ vs A- cost gap at q=1).

## H2: does the orientation-odd part give the 1/2?
Candidates: O, E, O-E, E/O, D+ * O/(O+E), D+ * E/O. Test each for identity with P in q (sympy simplify of difference) and report the ratio to P at q0 and the limit of ratio as q -> 1.
- "Gives the 1/2": a candidate is identically P.
- "Gives only a (q-1)/(q+1)-type factor": a candidate is identically T times a function with limit 1 at q=1, or P/T = (q+1)/2 is the only relation found.
- Also report P vs T at q0 (P = T (q+1)/2) and whether T lies in the Nilsson window kappa 0.05-0.08.

Not covered: any derivation of which function F the corpus coupling actually uses beyond q-1; only the algebra of the proposed decomposition.

## Addendum (coordinator relay 21:07Z, written before the scan is run): q -> 1 scan
For H3 (blocks (3), (2,1), weights y at the convention-D Jones parameter, same ILP, lengths 2-4, same feasibility and O'Hara cost as forward_only_ilp_probe.py), recompute min E over A+ (forward) and A- (backward) at q = q0, then q = 1 + t (q0 - 1) for t = 0.5, 0.25, 0.1, 0.05, 0.01, and at q = 1/q0. Report gap G(q) = minE(A+) - minE(A-) per length and the ratio G/h with h = q - 1/q. Rules:
- LINEAR IN h iff G/h varies by less than 10% across t <= 0.25 (reported per length).
- SIGN FIXED iff G has the same sign for every q > 1 tested and the opposite sign at 1/q0 (the bar-image) at the same length; backward preference is then fixed by sign(h) for real q.
- If the optimal word at a length changes with q (a different feasible set), report it and do not claim linearity for that length.
