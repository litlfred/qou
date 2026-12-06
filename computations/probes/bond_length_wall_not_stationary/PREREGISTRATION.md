# Preregistration: three-body / strand-crossing repulsion and the contact-plus-range split of d (bean qou-mbfv)
Committed before code. Scope (a), probe only, nothing wired, nothing Derived. Follows PR 12349. AME/charge-radius values are comparison columns only.

## Literature first
Lindemann-Weierstrass (Baker's form): for distinct algebraic b_i the numbers e^{b_i} are linearly independent over the algebraic numbers. Mayer/Ursell cluster expansions give n-body terms with alternating sign (corpus UrsellPartitionFunctionB3, audit 2026-12-05-bond-cluster-expansion-minimum). Skyrme t3 and Brueckner three-body forces: a rho^2 repulsion is the standard saturation mechanism; hard-core (Reid, AV18) fitted. Held-paper corpus audits report no source deriving a nuclear contact length. Hard-sphere (wall) minima: for E(d) = +inf at d < d_w and monotone below zero above, the minimum is at the wall, not a stationary point.

## Question
(1) Can a three-body or strand-crossing repulsion, built from the strand structure (exponentials in d times polynomials in d, algebraic coefficients, e.g. ball-overlap volumes), give a stationary point at an algebraic d such as 3/2? (2) What does d = 1 + 1/2 (contact + range) then mean, and what is its single open datum?

## Predictions (fixed now)
- L1 (exact, cited theorem): for algebraic d != 0 and E(d) = sum_i P_i(d) e^{a_i d} (distinct algebraic a_i, algebraic polynomials P_i, one a_i may be 0), E'(d) = 0 forces every coefficient P_i'(d) + a_i P_i(d) to vanish separately. So no repulsion of this class, at any body order, gives a stationary point at algebraic d unless it cancels one exponential identically (no balance).
- L2: hence an algebraic d can be an equilibrium only as a WALL (hard constraint) minimum, not a stationary one. d = 3/2 then asks for a wall at the nucleon diameter 2 R_N, R_N = 3/4 lambda-bar_pi (in the corpus contact-ball geometry, NucleonContactGeometry).
- L3: ball-overlap repulsion (polynomial in d, FCC contact balls radius R): the exact stationary d of -eps e^{-2d} + overlap(d) is not 3/2 for a candidate-unit grid; nothing coincides (numeric, no root-find: closed-form residual at d = 3/2).
- L4 (comparison, not evidence): R_N = 3/4 lambda gives a uniform-ball rms radius sqrt(3/5) R_N, within 5 % of the proton 0.841 fm.
- L5 (chance calibration): among corpus-natural numbers q0^a * p/r (a in -8..8, 1 <= p, r <= 6), at least 10 % lie within 1.7 % of 3/2, so a single near-hit for d (or d*) is not evidence.

## Disposition
If L1-L5 hold: the repulsive-scale question collapses to one datum, the wall position (nucleon diameter in pion units), for which no derivation exists; d = 3/2 is not a variational equilibrium of any algebraic strand-expansion energy.
