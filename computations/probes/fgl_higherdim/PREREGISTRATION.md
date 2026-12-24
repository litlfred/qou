# Preregistration T5-T8: higher-dimensional candidates from the 2026-12-06 FGL audit

Written 2026-12-06 BEFORE any probe in this directory was run. Parent: `docs/audits/2026-12-06-quantum-hyperbolic-functions-and-formal-group-laws.md` sections 3 and 4.

Rules for all four: exact arithmetic only (sympy `Rational`, polynomials, rational functions, integers). No float computing anywhere. No measured, CODATA or fitted input, no target value, so nothing can be selected against anything. Exact rational specialisations of a symbolic parameter (for example `s = 2`) are allowed as test points and are not data. A pass means the claim as written holds exactly; a fail is a scope-(a) negative and is reported as such. Decoys are controls that must come out the other way; if a decoy does not, the detector is broken and the test is void, not passed.

Source of the N30 collision (read before writing this): `docs/audits/2026-12-05-colour-flavour-spectral-labels.md` line 29. A quark strand is a Deligne product `W x V`; one braid generator acts as `R_W(a) (x) R_V(b)` with eigenvalues `{ab, -a/b, -b/a, 1/(ab)}`; the two mixed channels `-a/b`, `-b/a` coincide iff `a^2 = b^2`, in particular at `a = b` (both `-1`). Colour has `q = t^3`; the weak parameter is not stated in the corpus. T5 therefore has two readings, both tested.

## T5 two-parameter Hecke

Reading A, one algebra with relation `(sigma - t1)(sigma - t2) = 0`, `H_3(t1, t2)`, Ocneanu trace `tr(x sigma_2 y) = z tr(xy)`, Markov numerator `Y(beta) = tr(beta) z^{-(n-1+e)/2} w^{-(n-1-e)/2}` with `w = ((t1+t2) - z)/(t1 t2)`, `e` the writhe, `n = 3`.

Predictions (stated before running):
* A1 `tr` is a trace (cyclic) and braid/Hecke relations hold in my implementation (implementation check, no decoy needed).
* A2 `Y` is invariant under the Markov stabilisation `Y_3(beta sigma_2^{+-1}) = Y_2(beta)` for `beta` in `B_2` (exact).
* A3 `Y` is homogeneous of degree 0 under `(t1, t2, z) -> (l t1, l t2, l z)`. Decoy: the raw `tr(beta)` has degree `e`, so is NOT degree 0 for `e != 0`.
* A4 The TL-type tie `z = z*(t1, t2)` (the value that kills the `(1,1,1)` central idempotent, solved exactly) is homogeneous of degree 1, hence `Y(z*)` depends on `(t1, t2)` ONLY through `r = t1/t2` (one combination; the scale `mu^2 = -t1 t2` drops out). Decoys (must show two-parameter dependence, `t2` surviving after `t1 = r t2`): `z = 2`, and `z = t1 + t2 + 1`.
* A5 Two parameters (a quadratic relation for sigma_1 and a different one for sigma_2) are NOT available in `H_3`: the braid relation forces equal relations. Derive the consequence `(a - b) sigma1 sigma2 sigma1 = (c - d) sigma2 sigma1` symbolically; claim: any mismatch collapses the 6-dimensional algebra. Pass: the identity is derived exactly by rewriting.

Reading B, Deligne product `W(a) x V(b)`, `T_beta(a, b) = Y_a(beta) Y_b(beta)`, each factor at its own TL tie `z*(a, -1/a)`.
* B1 `T` is symmetric under `a <-> b`. Decoy: `Y_a(beta1) Y_b(beta2)` with `beta1 != beta2` is not.
* B2 The mixed eigenvalues of `sigma (x) sigma` coincide iff `a^2 = b^2` (discriminant `(b^2 - a^2)/(ab)`, exact), the pure channels `ab, 1/(ab)` do not coincide generically.
* B3 With `a = s(1+e)`, `b = s(1-e)` (exact, `s` symbolic) `T` is even in `e`: the first derivative at `e = 0` vanishes for every tested word, the second does not vanish for at least one word. Decoy: the asymmetric `Y_a(beta1) Y_b(beta2)` has a nonzero first derivative.
* B4 `T` is NOT a function of `ab` alone and NOT a function of `a/b` alone for the words tested (so there are two independent coordinates in the colour times weak product; the collision at `a = b` removes the transverse dependence only to first order, not entirely). Decoy: a function of `ab` alone (for example `Y_c(beta)` with `c = ab`, symbolic) must pass the "function of ab alone" detector.

Verdict rule T5: the audit prediction ("depends on both only through one combination iff the mixed channels coincide") holds in reading A for one algebra (always one combination r, the second parameter is a gauge scale), and in reading B holds only to first order at a^2 = b^2; a real second parameter exists only in the Deligne product. If B4 fails (T is a function of one combination) the audit's "two-dimensional torus" evidence is void.

## T6 A2 / sl_3

Definitions (fixed now): torus coordinates `x = (A, B, 1/(AB))`, `chi_1 = x1+x2+x3`, `chi_2 = 1/x1+1/x2+1/x3`, Weyl denominator `Delta = (x1/x3)(1 - x2/x1)(1 - x3/x2)(1 - x3/x1)`. The rank-2 analogue of `o = tanh lambda` is `O_i = Delta / chi_i` (the sl_2 case of the same formula is `(q - 1/q)/(q + 1/q) = tanh lambda`; control). This equals `A_rho / dim_nu(V_{omega_i})`, a ratio of the Weyl denominator to the fundamental quantum dimension at the torus element `nu`.

Predictions:
* C0 Control: the same formula in sl_2 gives `o(q q') = (o + o')/(1 + o o')` exactly and `o` is injective.
* C1 `O` is dominant (Jacobian rank 2 at a generic rational point).
* C2 NOT componentwise: `O_1(nu nu')` is not a function of `(O_1(nu), O_1(nu'))` alone (Jacobian of `(F1, O1, O1')` w.r.t. `(A, B, A', B')` has rank 3 at an exact rational point). Decoy (must be componentwise, rank 2 everywhere): the naive Cayley `c_i = (y_i - 1)/(y_i + 1)`, `y_1 = x1/x2`, `y_2 = x2/x3`.
* C3 Single-valuedness fails: the cyclic permutation `g` of `(x1,x2,x3)` satisfies `O(g nu) = O(nu)` exactly while `O_1(g nu . nu') != O_1(nu nu')` at an exact rational point, so the addition law is a correspondence, not a rational map. Decoy: Cayley coordinates and sl_2 `o` have no such deck transformation (`o` injective, check by solving `o(q) = o(q0)`).
* C4 Reported without a prediction: degree of the map `O` (fibre size at a rational point), and the behaviour restricted to the principal sl_2 subtorus `x = (q^2, 1, q^-2)`.
Verdict rule: "not componentwise" confirmed iff C2 shows rank 3 and the decoy shows rank 2. A componentwise success would be a test bug and is reported as such.

## T7 Drinfeld twist of U_q(sl_2)

Conventions fixed: `q = s^2`, `K = q^H`, `Delta(E) = E (x) K + 1 (x) E`, `Delta(F) = F (x) 1 + K^-1 (x) F`, `Delta(K) = K (x) K`, `R = q^{H(x)H/2} sum_n (q - q^-1)^n / [n]! q^{n(n-1)/2} E^n (x) F^n` (verify intertwining and Yang-Baxter first; adjust only by a documented convention change). Reps `V_2` (dim 2) and `V_3` (dim 3). Quantum trace functional `Tr(K^{(x)n} . )`.

Twists: (i) Reshetikhin Cartan twist `J = kappa^{H (x) H}` (cocycle, checked); (ii) coboundary twist `J = (u (x) u) Delta(u)^-1` with `u = exp(c E)`; (iii) coboundary twist with `u = exp(c E) exp(d F)`.
Predictions:
* D0 `[n]_q` equals `Tr_{V_n}(K)` and is a function of the algebra only, hence identical for every twist (exact; note this is by construction since the algebra is unchanged, stated as a consistency check, not a discovery).
* D1 For (i), (ii), (iii): the twisted coproduct `Delta_J(E) != Delta(E)` as an operator on `V_2 (x) V_2` (the twist is not trivial on the coproduct).
* D2 For (i) and (ii): braid-word quantum traces on `V_2^{(x)2}, V_2^{(x)3}, V_3^{(x)2}` (and `V_3^{(x)3}` at exact rational `s`) with the plain `K` pivotal element are UNCHANGED. Reason I expect for (ii): weight argument (the conjugated pivotal element differs from `K` only by weight-raising terms, which have zero trace against weight-preserving braid words).
* D3 For (iii) with the plain `K` the traces CHANGE for at least one word (prediction made without running; if they do not change I report that). With the transported pivotal element `g_J = u K u^-1` they are unchanged. So the correct statement is "invariant under the twisted pivotal element", not "invariant with the same K".
* D4 `R_J = J_21 R J^-1` satisfies the Yang-Baxter equation on `V_2^{(x)3}` and intertwines `Delta_J` with `Delta_J^op` (non-tautological checks).
Decoys (must change the traces): pivotal element `K^2`; `q -> q'` in the braiding only; a non-cocycle `J' = 1 + c E (x) F` conjugation (reported whichever way it falls, as a decoy for the cocycle check: the cocycle residual must be nonzero).

## T8 elliptic curve 50a1, `y^2 + xy + y = x^3 - x - 2`

Predictions:
* E1 Discriminant factors only over primes 2 and 5 (bad primes). For good primes `p <= 60`, `#E(F_p)` by brute force exactly, `a_p = p + 1 - #E`, Hasse bound `|a_p| <= 2 sqrt(p)` checked in integers (`a_p^2 <= 4p`).
* E2 Independent cross-check: for odd good `p`, `a_p = coefficient of x^{p-1} in f(x)^{(p-1)/2} (mod p)` where `Y^2 = f(x)` is the completed-square model (exact rational coefficients reduced mod p). Must agree at every odd good prime.
* E3 Classification: supersingular iff `p | a_p`. I make no prediction of which primes; I predict at least one ordinary good prime and report all.
* E4 Implication (stated, derived from classical height theory, recalled not fetched): height of the formal group over `Z_p` = 1 iff ordinary, 2 iff supersingular. A supersingular prime rules out `G_m-hat` even over `Z_p^{ur}`. For an ordinary prime the formal group is isomorphic to `G_m-hat` over `Z_p^{ur}` but over `Z_p` only if the unit root `u` of `x^2 - a_p x + p` equals 1, which is impossible because `u = 1` forces `a_p = p + 1`, violating `a_p^2 <= 4p` for `p >= 2`... (checked in integers). So no good prime gives `G_m-hat` over `Z_p`.
Decoys: `y^2 = x^3 - x` must be supersingular exactly at `p = 3 mod 4` (p odd), `y^2 = x^3 + 1` exactly at `p = 2 mod 3`; these must come out supersingular, and the same code on 50a1 is not allowed to be tuned.

No measured values, no fits: nothing here compares to data. No sorry, no axioms.
