# Preregistration: Hecke GS bases across generator orderings (scope (a), exact arithmetic)

Written and committed BEFORE the probe first runs.

Question: for H_n(q), n=3,4,5, does the Gröbner–Shirshov leading-monomial set depend on the ordering of the generators (deglex on a permutation of σ_1..σ_{n-1})?

Setup: relations σ_i^2 = hσ_i + 1, braid, far commutation; h = 3 and h = 5 (rational, generic; Fraction arithmetic, no floats). Completion by composition (overlaps and inclusions) with a degree cap D (n=3: 8, n=4: 9, n=5: 9).

Predictions (stated now, may be wrong):
P1. H_3: both orders give 6 normal words, Hilbert series (1,2,2,1), leading sets differ.
P2. H_4, H_5: completed (capped) normal-word count equals n! for every order where the cap is large enough; if not, report "cap too small", not a result.
P3. Leading-monomial sets differ between orders (intersection over all orders is a proper subset of each); the number of minimal leading monomials is not constant across orders.
P4. Hilbert series by length of normal words is order-independent (equal to the Poincaré series of S_n by Coxeter length is NOT guaranteed; report what is measured).
P5. Anick 2-chains = minimal leading monomials, so Anick chain counts give an upper bound on Tor^A_2(k,k) with A=H_n(q), augmentation σ->q. At generic q the algebra is semisimple, k is projective, Tor_i=0 for i>0. Prediction: bound is strict (equality fails) for n>=3 in every order. Scope (a): this is about the ungraded Tor; a word-length filtered/graded version is not tested.

Not tested: Gröbner fan as a polyhedral object (only the 2^... permutation orders deglex), non-deglex orders, roots of unity, symbolic h.
Decision rule: a prediction is confirmed only if it holds for every order and both h values; otherwise report the counterexample.
