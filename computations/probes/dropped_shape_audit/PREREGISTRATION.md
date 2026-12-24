# Dropped-shape audit: preregistration (written before any number was computed, 2026-12-05)

Question. The production binding evaluator (`tetrahedral_3d_simplicial_binding.py`, `eval_word_m1`) builds b_pair from a
Markov trace on a U_q(sl2) path space with weight [j+1]_q. Which Young shapes of S_n (n = 3A strands) does that trace
keep, which does it drop, and what classical (q = 1 Plancherel) weight sits on the dropped ones?

Read in advance (code reading, no numbers): the path space has steps of one spin-1/2, so only shapes with at most
two rows appear. Convention D also gives y_lambda = 0 for three or more rows (Lean `ocneanuWeight_conventionD_eq_zero_of_three_rows`).

Predictions, fixed now.
P1. For every n = 3A the dropped shapes are exactly those with >= 3 rows; kept = <= 2 rows.
P2. The classical dropped fraction D(n) = sum over dropped shapes of (f^lambda)^2 / n! is increasing in n and tends to 1.
P3. Therefore a single dropped-shape correction cannot be a uniform factor like 1.29 across A; any apparent match at one A
    is numerology unless it is predicted at the others.
P4. At n = 3 the only dropped shape is (1,1,1) with classical weight 1/6 (the colour Lambda^3 channel).

Decision rule. Report D(n) for n = 3, 6, 9, 12, 15, 18, 21, 24. Do not compare with any binding number. The link to
the x1.29 strong deficit is "not supported" if P2 and P3 hold. Any wiring would be a Conditional row behind a compiled
Lean class, not Derived.
