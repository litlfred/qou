# Preregistration: real bad q of the lambda = -1 cube block, by depth (2027-01-01)

Object: B_n(q) = C[even, odd] block of the q-Racah recoupling matrix at lambda = -1 (as in
fixed_q_block_det.py, alpha=beta=gamma=delta=b^{-n-1}, b=q^2). Odd n: B_n is square, bad q = roots of det B_n.
Even n: bad q = common real zeros of all maximal minors (det of Gram B^T B = sum of squares of minors).

Method: evaluate det B_n (odd n) in mpmath at 60 digits on a grid of 4000 points of q in (1, 3],
locate sign changes, refine by bisection. Even n: minimum over the grid of det(B^T B) / scale, as a
screen only (it cannot certify absence). No measured value enters; q0 is NOT used in this probe.

Questions fixed before running:
 Q1. For odd n = 5..21, the smallest real root r_n > 1 of det B_n. Does r_n stay above a fixed bound, or tend to 1?
 Q2. Largest real root R_n. Is the real bad set inside a fixed interval?
 Q3. Count of real roots in (1,3] per odd n.
Decision: if r_n decreases toward 1, no uniform interval argument settles whether a given q avoids Z,
and the item stays open with that recorded. If r_n is bounded below by some c > 1, the next step is a proof of that bound.
Sign changes miss even-multiplicity roots; that limitation is recorded with the result.

## Addendum, 2027-01-01 (written before the exact run): exact isolation

The float screen above is not admitted as compute. This addendum repeats Q1 to Q3 exactly.

Method: the numerator N_n(q) in Z[q] of det B_n (odd n) or det(B_n^T B_n) (even n), built over Q(q) as in
fixed_q_block_det.py; factored over Z (python-flint); each irreducible factor's real roots in (1, oo)
isolated in rational intervals (sympy Poly.intervals, Vincent-Akritas-Strzebonski), refined to width 1e-6.
No floating point enters the decision; decimals are printed only as labels of rational intervals.

 Q4. For each odd n reached (target 5..17) and each even n reached (target 4..12): the real roots of N_n in (1, oo),
     with multiplicity, and the smallest one r_n.
 Q5. Does the exact r_n agree with the float screen at n = 5..13 (to 1e-5)?
Decision: if r_n decreases with n (exact), record "Z accumulates toward 1 on the data" and attempt a proof
that inf Z ∩ (1, oo) = 1; if r_n does not decrease, record the exact lower bound seen and attempt a proof of it.

## Addendum 2, 2027-01-01 (written before the run past depth 17): exact sign scan

sign_scan_exact.py evaluates det B_n exactly at rational q on a grid in (1.001, 2) (odd n only); a sign change
between neighbouring grid points certifies a real bad q there. It cannot see double roots or roots closer than the grid.
 Q6. For odd n up to 41 (as far as time allows), the first certified sign change, and the count.
 Q7. Does n * log(r_n) (r_n the first certified root) stay bounded, grow, or shrink? A bounded value would suggest
     r_n - 1 ~ c/n and a scaling limit q = e^{s/n}; that is a lead for a proof, not a proof.
Decision: if r_n keeps falling, record it and look for a scaling-limit proof; if r_n stops falling past some n,
record the exact lower value seen and look for a proof of a lower bound.
