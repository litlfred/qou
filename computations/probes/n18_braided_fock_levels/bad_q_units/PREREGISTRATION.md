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
