# Is the exponent the first term of a quadratic hyperbolic series from SU_q(2)? (preregistered, scope a)

Written before probe.py ran. Nothing Derived.

Reading: F^-1 = 1 + 2o + w*o^2 (the quadratic series whose linear term is the "2"), or
F = 1 - 2o + w'*o^2 (second order). w, w' are solved from F_req = 0.824946708 (this fixes ONE number from
the target, so any match is a selection of w, not a prediction).
Candidate w from SU_q(2) data (listed before looking): 1, [3]/[2]^2, 1/[2]^2, [2]^2/[3]... (full list in probe.py),
q^-2, q^2, 1-o^2, 1/(1+o^2), 1+o^2, 2/[2]^2.
Decoys: the same candidate list evaluated at a wrong q (q = 1.3) and ratios of random small integers.
Prediction: nothing matches w within 1 %; the integer 1 (the product reading, w = 1) misses.
A match within 1 % counts as a hit only if it also beats the decoy hit rate.
