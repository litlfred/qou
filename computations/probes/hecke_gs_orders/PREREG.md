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

## Addendum (before running tor.py): graded Tor vs Anick chains
Object: gr A = nilCoxeter algebra N_n (σ_i^2=0, braid, far-commutation; the word-length associated graded of H_n(q)). Tor^{N_n}_i(k,k) bigraded by internal degree, computed exactly over F_p (p=32003) from the normalized bar complex for n=3,4, homological degree i<=4 where feasible. Compare per order with Anick i-chain counts built from the minimal leading monomials of probe.py (h=3).
Predictions: Q1. Anick i-chain count >= dim Tor_i(N_n) for every order and i (upper bound). Q2. Equality holds for i=1 (generators) and i=2 only if the leading set is a minimal relation set; expect strict inequality at i=2 for orders with 8 leading monomials in n=4 (relations of N_4: 3 squares+3 braid-type = 6... ) and equality for the best order. Q3. Tor_i(N_n) is order independent (it is an invariant of N_n); the Anick counts are not. Stated decision rule: the fan-extremum "minimum Anick count over orders" equals dim Tor_i exactly when some order is perfect; report the gap.
Not tested: H_n(q) itself (semisimple at generic q, Tor_{>0}=0), h-dependence, n=5.

## Addendum 3 (2026-12-12, before `iadic.py` is run): I-adic image of the pure braid algebra in H_n(e^ħ)

Variant (a) of audit §15.1 (the (q−1)-adic filtration of the lattice) is trivial: it is scaling by (q−1)^k.
The well-posed quantity is: with q = e^ħ, the pure braid generators A_ij satisfy A_ij − 1 = O(ħ), so the
image of I^k (I = augmentation ideal of ℚ[P_n]) lies in ħ^k H_n. Let a_k = rank (mod p = 32003) of the span of
the ħ^k-coefficients of all products of k elements (A_ij − 1), acting by left multiplication on the regular
representation of H_n (basis T_w, T_s T_w = T_{sw} if length goes up, else h T_w + T_{sw}, h = q − q⁻¹).
Prediction: none. Criterion for "agrees with a GS order": the series (a_k)_k equals the Coxeter-length
Hilbert series (1,2,2,1 for n=3; 1,3,5,6,5,3,1 for n=4) of `RESULTS.md`. Any other outcome is reported as
disagreement. Scope (a); degree cap K = 6 for n = 3, 5 for n = 4; rank mod p only.
