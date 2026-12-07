# Findings T5-T8 (2026-12-06), exact arithmetic, no float, no measured input

Preregistration: `PREREGISTRATION.md` (written before any run). Scripts and raw outputs: `t5_*_probe.py` + `t5_out.txt`, `t6_*` + `t6_out.txt`, `t7_*` + `t7_out.txt`, `t8_*` + `t8_out.txt`. All four end `ALL PASS` (every preregistered prediction and every decoy came out as stated). Nothing here is wired, nothing is claimed Derived, no sorry, no axiom. Nothing was committed.

## Deviations from the preregistration (honest log)
* T5: the first run used the wrong root of `tr(p)=0`: the equation has two roots, `z = t1` (the trivial-character trace, all closures give Y = 1) and `z = t1^2/(t1 - t2)` (faithful). I had written "the" root; the preregistration should have said "the faithful root". Also two odd-writhe words gave half-integer exponents and were dropped. Both fixes are implementation fixes, not result-driven.
* T7: first run had a bug in how a negative generator was twisted (conjugated the inverse twice); the failure was in `Cartan` twist plain-K traces for words containing sigma^-1 and disappeared after the fix. 3-dim traces were run at exact `s = 2` only and with a shorter word list, because the symbolic `exp`/inverse is slow; EF (non-diagonal) twist was run at exact `s = 2` and `s = 3/2` on V_2, not symbolically.
* The N30 collision was located in `docs/audits/2026-12-05-colour-flavour-spectral-labels.md` line 29 (Deligne product `R_W(a) (x) R_V(b)`); T5 therefore has reading A (one algebra, two eigenvalues) and reading B (the Deligne product).

## T5 two-parameter Hecke
| item | result |
|---|---|
| A1 `H_3(t1,t2)` relations, braid relation, Ocneanu trace cyclic on all 36 basis pairs | pass |
| A2 Markov stabilisation `Y_3(beta s_2^{+-1}) = Y_2(beta)` | pass |
| A3 `Y` homogeneous of degree 0 in `(t1,t2,z)`; decoy raw `tr` scales as `lambda^e` | pass / pass |
| A4 faithful TL tie `z* = t1^2/(t1 - t2)` (kills the `(1^3)` idempotent) is degree 1; `Y(z*)` depends on `(t1,t2)` only via `r = t1/t2` | pass |
| A4 decoys `z = 2`, `z = t1+t2+1`: `t2` survives | both show two-parameter dependence (as required) |
| A5 two different quadratic relations on `s1`, `s2` | derived exactly `(A-B) s1s2s1 = (C-D) s2s1`; vanishes iff `A=B, C=D` |

Exact values of `Y(z*)` in `r` (r = -q^2 for `t = (q, -1/q)`): `s1^3 s2^-1` gives `-(r^3+r+1)/r^4`; `s1^2 s2^-2` gives `(r^2+1)^2/r^2`; `(s1 s2)^3` gives `(r^4+r^2+2)/r^6`; the words `s1s2^-1`, `s1s2`, `s1s2s1^-1s2^-1` give `1` (unknot closures, which is a correct sanity result).
A side result: at `t = (q, -1/q)`, `z* = q^2/(q + 1/q) = q^3/(q^2+1) = z_D`. Convention D is exactly the TL tie of the Hecke algebra (hand-checked from the exact formula, consistent with the corpus).

Reading B (Deligne product, `T = Y_a(beta) Y_b(beta)`, each at its own TL tie):
| item | result |
|---|---|
| B1 symmetric under `a <-> b`; decoy asymmetric product is not | pass / pass |
| B2 mixed eigenvalues `-a/b`, `-b/a` differ by `(b^2-a^2)/(ab)` exactly; pure channels `ab`, `1/(ab)` distinct generically; verified against `kron` spectrum | pass |
| B3 with `a = s(1+e)`, `b = s(1-e)`: first derivative at `e=0` is 0 for all 5 words; second derivative nonzero for 3 of 5 (e.g. `s1^2 s2^-2`: `-8(s^4+1)^2(s^8-8s^4-1)/s^8`); asymmetric decoy has nonzero first derivative | pass |
| B4 `T` is NOT a function of `ab` alone and NOT of `a/b` alone; decoy `Y_{ab}` passes the "function of ab alone" detector | pass |

Verdict T5: **Reading A: yes, one combination.** A two-eigenvalue Hecke relation is one parameter `r = t1/t2` plus a gauge scale `mu^2 = -t1 t2` that cancels in `Y` when `z` is tied homogeneously; and two *different* relations on the two generators do not exist in type A_2 (A5). **Reading B: a genuine two-dimensional dependence exists** (B4), so the second torus coordinate is real in the Deligne product; the N30 collision `a^2 = b^2` removes only the first-order transverse dependence (B3: even in `e`), it does not make `T` a function of one combination. So "depends on both only via one combination iff the mixed channels coincide" is **false as stated** (scope-(a)): at the coincidence point the dependence is quadratic in the splitting, not absent. Not tested: whether the corpus's weak parameter equals `t^3` (the corpus does not state it).

## T6 A2 / sl_3
Definition (fixed in advance): `O_i = Delta/chi_i`, `x = (A, B, 1/(AB))`, `Delta = (x1/x3)(1-x2/x1)(1-x3/x2)(1-x3/x1)`; the sl_2 case is exactly `tanh` (control passes: `o(qq') = (o+o')/(1+oo')`, `o` injective).
| item | result |
|---|---|
| C1 `O` dominant (Jacobian rank 2, two exact points) | pass |
| C2 `(O_1(nu nu'), O_1(nu), O_1(nu'))` Jacobian rank at two exact rational points; same for `O_2` | **3, 3, 3, 3 (not componentwise)** |
| C2 decoy: naive Cayley `(y_i-1)/(y_i+1)` on simple-root values | rank 2 at both points, and satisfies the hyperbolic law exactly (componentwise, as required) |
| C3 cyclic permutation `g` of `(x1,x2,x3)`: `O(g nu) = O(nu)` exactly | pass; yet `O_1(nu nu') = -2310947/904470` while `O_1(g nu . nu') = 17756201/2769060` (point `A,B,A',B' = 2,3,5,7/2`) |
| C3 decoy: Cayley distinguishes `g nu` from `nu` | pass |
| C4 (no prediction) fibre size of `O` at `nu_0 = (2,3)`: quotient dimension 12 counted with multiplicity; last lex polynomial `(B-3)(B-2)(6B-1)(deg 9)`, so the 3 rational fibre points are `nu_0` and its 2 cyclic images plus a degree-9 block | reported |
| O_1 on the principal sl_2 line `x = (q^2,1,q^-2)` | `(q^2-1)^3 (q^2+1)/(q^2 (q^4+q^2+1))`, not `tanh`; reported |

Verdict T6: **not componentwise, and not even single-valued.** `O` is a 12-to-1 (with multiplicity) map from the torus, so its addition law is an algebraic correspondence, not a rational map. Caveat: the multivaluedness is partly an artefact of my definition (`Delta` is Weyl-antisymmetric, so the cyclic subgroup of the Weyl group lies in every fibre). The non-componentwise result (rank 3) does not depend on that. A different rank-2 analogue (e.g. a Weyl-invariant ratio) is not excluded and was not tested.

## T7 Drinfeld twist, U_q(sl_2)
Conventions verified exactly first (R intertwines Delta and Delta^op, braid relation, [E,F] = [H], on V_2 symbolic and V_3 at s=2). Pivotal element chosen by the exact test that the partial trace of `Rcheck` is a scalar: `K` gives `s^3 * 1`, `K^-1` does not.
| item | result |
|---|---|
| D0 `[n] = Tr_{V_n}(K)`, n = 1..5, and `[3] = s^4+1+s^-4` | pass (by construction, the algebra is untouched) |
| D1 `Delta_J(E) != Delta(E)` for Cartan, `exp(cE)` coboundary, `exp(cE)exp(dF)` coboundary (V_2 and V_3) | pass |
| D4 `R_J = J_21 R J^-1` intertwines `Delta_J`, `Delta_J^op` and satisfies YBE on V_2^3, all three twists | pass |
| cocycle of the Cartan twist; decoy `J' = 1 + c E(x)F` has nonzero cocycle residual | pass / pass |
| D2 Cartan and `exp(cE)` twists: braid-word quantum traces with plain `K` unchanged (V_2 symbolic in s, 12 words; V_3 at s=2) | pass, 0 changed |
| D3a `exp(cE)exp(dF)` twist, plain `K`: traces change (prediction) | pass: changed at s=2 and s=3/2 on V_2; 6 of 6 words changed on V_3 at s=2 (e.g. `sigma` on V_2^2, s=2: 4368 becomes 1164651070035063/40282095616) |
| D3b same twist with transported pivotal element `g_J = u K u^-1` | unchanged (this is equality by construction, `F rho F^-1` is conjugation by `u^(x)n`; not independent evidence) |
| decoys: pivot `K^2`; braiding at `s+1` | both change `Tr(sigma)` (as required) |

Verdict T7: **the audit's sentence is right only with a qualifier.** Twists change the coproduct; `[n]_q` (algebra only) and braid-word quantum traces are unchanged for Cartan and Borel (`E`-only) twists with the plain pivotal `K`, and for a twist involving both `E` and `F` only if the pivotal element is transported with the twist. "Trace gauge invariant" must say "with the twisted pivotal element". Untested: non-coboundary (genuinely non-trivial cohomology) twists such as Jordanian/extended Jordanian; quantum traces at generic non-rational `q` for V_3 (V_3 done at s=2 only).

## T8 elliptic curve 50a1, `y^2+xy+y = x^3-x-2`
Discriminant of the model `-1250 = -2 * 5^4`, `c4 = 25`: bad primes 2 (multiplicative, non-split, naive `a_2 = -1`) and 5 (additive, `5 | c4`).
| p | #E(F_p) | a_p | class | | p | #E(F_p) | a_p | class |
|---|---|---|---|---|---|---|---|---|
| 3 | 3 | 1 | ordinary | | 31 | 30 | 2 | ordinary |
| 7 | 6 | 2 | ordinary | | 37 | 36 | 2 | ordinary |
| 11 | 15 | -3 | ordinary | | 41 | 45 | -3 | ordinary |
| 13 | 18 | -4 | ordinary | | 43 | 48 | -4 | ordinary |
| 17 | 21 | -3 | ordinary | | 47 | 36 | 12 | ordinary |
| 19 | 15 | 5 | ordinary | | 53 | 48 | 6 | ordinary |
| 23 | 18 | 6 | ordinary | | **29** | 30 | **0** | **supersingular** |
| | | | | | **59** | 60 | **0** | **supersingular** |

* E1 Hasse bound `a_p^2 <= 4p` holds in integers at every good prime; E2 the independent Hasse invariant (coefficient of `x^(p-1)` in `f^((p-1)/2)` mod p, exact `f = x^3 + x^2/4 - x/2 - 7/4`) equals `a_p mod p` at all 15 odd good primes. Decoys `y^2 = x^3 - x` (supersingular iff p = 3 mod 4) and `y^2 = x^3 + 1` (iff p = 2 mod 3) reproduce their known patterns exactly for 5 <= p <= 59.
* Good primes <= 60: ordinary 3, 7, 11, 13, 17, 19, 23, 31, 37, 41, 43, 47, 53; supersingular 29 and 59 (a_p = 0, height 2).
* Implication (classical height theory, recalled not fetched): at 29 and 59 the formal group has height 2, so it is not isomorphic to `G_m-hat` over `Z_p`, nor over `Z_p^ur`. At the ordinary primes the height is 1, so it is a form of `G_m-hat` (iso over `Z_p^ur`); over `Z_p` itself an iso needs the unit root `u` of `x^2 - a_p x + p` to equal 1, which forces `a_p = p+1`, impossible by Hasse (`(p+1)^2 > 4p`, checked for all p <= 60). So **for no good prime <= 60 is the formal group of 50a1 isomorphic to `G_m-hat` over `Z_p`**; it is height 1 and `Z_p^ur`-isomorphic at 13 of them, and height 2 (excluded outright) at 29 and 59. At the multiplicative prime 2 (non-split) the formal group would be the unramified quadratic twist of `G_m-hat` (recalled, not computed); the additive prime 5 is not covered (its naive Hasse coefficient is 0, which says nothing about the Neron model).
Verdict T8: **negative for "the colour cubic is a G_m in disguise"**: 50a1 is supersingular at p = 29 and 59, and never `G_m-hat` over `Z_p` at a good prime. Which primes "the corpus uses" is not stated in the files I read, so I tabulated all p <= 60. Whether the corpus's cubic really is isogenous to 50a1 was not re-checked (taken from the audit).

## One-line verdicts
* T5: one algebra gives one combination `r = t1/t2` (z* at `(q,-1/q)` equals `z_D`); the Deligne product has a real second coordinate, and the `a^2=b^2` collision kills only the first-order dependence, so the audit prediction is false as written.
* T6: the Weyl-denominator analogue of tanh is not componentwise (Jacobian rank 3 vs 2 for the decoy) and its addition law is multivalued (12 to 1).
* T7: twists change the coproduct and leave `[n]_q` and traces fixed, with the plain `K` for Cartan/Borel twists and only with the transported pivotal element for an `E`-and-`F` twist.
* T8: 50a1 is supersingular at 29 and 59 and never `G_m-hat` over `Z_p` at a good prime <= 60.
