# Can the weak doublet rank be derived instead of assumed? (2026-12-06)

Scope (a), Conditional only. Nothing wired, nothing Derived, no Lean added, no scorecard change. No measured value enters any check (q0 below is an evaluation point, not a comparison).
Preregistration (committed before the run): `computations/probes/rank_two_derivation/PREREGISTRATION.md`. Probe and exact output: same directory (`probe.py`, `probe_out.json`; sympy exact for the symbolic identity, mpmath 50 dps for numbers).
Owner question: "Can we prove rank so not axiom?" then "Chip away. Narrow surface area unknown. Find attack vectors."

## What the axiom is
The weak doublet is `V` with `Lambda^2 V = 1` (axiom 5 of the quantum observable universe; `def:quantum-observable-universe`). The colour fundamental `W` is the separate rank-3 datum N34 (`Lambda^3 W = 1`, `Hom(1, W x W) = 0`). The Gibbs audit (PR 12546) says the "2-dimensional representation" premise restates the V axiom. The corpus rank argument (`volume-from-rigidity`, `su2-emergence`) is: `Lambda^2 V = 1`, and `rank(Lambda^2 V) = C(rank V, 2)`, so `rank V = 2`.

## Literature first
Jones 1987 (Hecke algebra representations, TL), Kauffman, Kassel (TL and Rep U_q(sl2), ch. XII), Turaev, Reshetikhin–Turaev, Ocneanu, Wenzl 1988 (positive Markov traces on Hecke towers, z in {q^N/[N]}), Bichon 2003 (fibre functors of Rep SU_q(2) of every dimension n >= 2; Dubois-Violette–Launer algebras B(E)). `library/INDEX.md` holds none of Bichon, Wenzl or Ocneanu (grep, 2026-12-06): listed as uploads needed. The corpus already records "dimension is not categorical" (`QOU/EightfoldWay/FibreFunctorDimensionNotCategorical.lean`). Results below are standard TL algebra; the new content is where they bite on the corpus's rank argument.

## Results (exact)
| Test | Result |
|---|---|
| **T10** self-dual V, End(V x V) = span(1, e), sigma = a + b e, Hecke eigenvalues q, -1/q, braid relation | The braid difference is `b (e1 - e2)(a^2 + a b delta + b^2 tau)`. With `tau = 1` (snake) and the Hecke eigenvalues, `b^2 = 1` and `delta = (lam1 - lam2)/b`, so `delta^2 = (q + 1/q)^2` for **either** channel assignment. The loop value is forced: TL with `|d| = [2]_q`. No free rank. |
| **T11** non-self-dual Hecke fundamentals | `d = [N]`, `z_N = q^N/[N]`: N = 2, 3, 4 give 0.612688, 0.449305, 0.369360 at q0. `Hom(1, V x V) = 0` for N >= 3. So within the Hecke quadratic the rank is a free datum for non-self-dual V and is **fixed at 2 by self-duality** for V. This is why V (self-dual, rank 2) and W (non-self-dual, rank 3) are different objects. |
| **T12** explicit n = 3 fibre | `E = E2(s) + [1]` with `s + 1/s = q + 1/q + 1`, `coev`, `ev = E^-1`, `e = coev ev`, `sigma = q + e`. Snake error 0, braid error 4e-50, Hecke error 1e-50, `delta = -(q + 1/q)` exactly, **antisymmetric channel rank 1** (so `Lambda^2 V = 1` as the braided quotient) at fibre dimension **n = 3**. |
| **T13** flat limit | The classical limit needs `sigma|_{q=1} = flip`, so `tr sigma = n`. With antisymmetric rank r, `tr sigma = n^2 - 2r`; r = 1 gives `n^2 - n - 2 = 0`, n = 2. The n = 3 model has `tr sigma = 7` at q = 1, not 3: it has no classical limit. |
| **T14** rank-3 weak world | `z_3 = 0.449305` against `z_D = 0.612688` (ratio 0.7333). The three-row residual `z (q + 1/q) - q^2` is 0 at `z_D` and -0.3285 at `z_3`, so `y_(1^3) != 0` and the two-row truncation (D7, convention D) is lost. |

## What this shrinks, and what it exposes
1. **The rank step is reduced.** Rank 2 (categorical) follows from: V simple and self-dual, V x V has only the two braid channels (End(V x V) two-dimensional), Hecke quadratic, braid relation. Rank 3 weak is excluded by self-duality, not by a count.
2. **A defect in the stated argument.** `rank(Lambda^2 V) = C(rank V, 2)` (used in `volume-from-rigidity-proof` and `su2-emergence`) is the classical exterior-square count. For the braided antisymmetric quotient at q != 1 it is false: T12 has rank 1 at n = 3. So axiom 5 alone gives the categorical rank 2 and does **not** give fibre dimension 2. The n = 2 step needs the extra input in T13: the fibre braiding deforms the flip (a classical limit with flat antisymmetric rank). The corpus has a classical-limit functor (`classical-limit-functor`), so this is a nameable hypothesis, not a new axiom, but it is currently unstated in the rank proofs. Scope (a); no block edited here (ask-owner rule).
3. **Rank 2 is equivalent to convention D.** `y_(1^3) = 0` iff `z (q + 1/q) = q^2` is proved both ways in the corpus (`threeRow_eq_zero_of_jones_ocneanu` and its converse). So deriving the TL quotient and deriving the owner's D7 ruling are one problem.
4. **Gibbs-thread consequence.** The `(1+o)^-2` one-sided factor uses the pivotal weights q, 1/q on a 2-dim fibre. In the n = 3 model the pivotal element has three eigenvalues summing to `-(q + 1/q)`, so the Gibbs weights, and the factor, are fibre-dependent. The two-leg premise holds only with the n = 2 flat-limit fibre.

## Unknown surface now (done / open)
| # | Unknown | Status |
|---|---|---|
| U1 | loop value from Hecke + braid relation | **done** (T10) |
| U2 | free rank for non-self-dual | **done** (T11) |
| U3 | fibre dimension from `Lambda^2 V = 1` | **done, negative**: does not follow (T12) |
| U4 | what restores n = 2 | **done, conditional**: flat classical limit (T13) |
| U5 | rank-3 weak consequences | **partly done**: z and D7 (T14); the Q_beta factor needs the element and Markov step count |
| U6 | why V is self-dual | **open** (the real axiom now) |
| U7 | why V x V has only two channels | **open** (same content as D7) |
| U8 | flat classical limit | **open** (corpus has the functor; no flatness statement) |

## Attack vectors not yet tried (ranked by judgement, not a finding)
| # | Vector | Shrinks | Cost |
|---|---|---|---|
| 1 | Lean statement of T13: flat Hecke family with `sigma(1) = flip` and antisymmetric rank 1 gives n = 2 | U8, the n = 2 gap | one small Lean class, generic ring; needs the Lean cache |
| 2 | Lean statement of T10 (braid identity over a ring with `X^2 = d X`, `X Y X = tau X`) | U1 | small, `noncomm_ring` |
| 3 | Test axioms 2–4 on the n = 3 model (Haar pairing, observability, Chern vanishing): does any of them exclude it | U6, U7 | exact linear algebra |
| 4 | Self-duality from the Frobenius/Haar axiom: SU(3) is a counterexample for A alone, so test whether axiom 3 (no invariants in the reduced adjoint) separates self-dual from non-self-dual V | U6 | exact, one probe |
| 5 | Count Markov steps of the ruled Q_beta element and score `z_3` against `z_D` (comparison column only) | U5 | neutron thread owns the element |
| 6 | Wenzl positivity: Markov trace positive at real q forces `z = q^N/[N]`, N integer; fixes integrality, not N | integrality | needs Wenzl upload |
| 7 | Bichon fibre functors: confirm n >= 2 for every q, with the pivotal spectrum | T12 literature check | needs Bichon upload |
| 8 | Minimality: N = 1 is excluded by chirality, so N = 2 is the smallest chiral object | parsimony only, not a derivation | none |

Recommended order: 3, 1, 2, 5, then the uploads (6, 7). Vector 3 is cheapest and decides whether U6/U7 can be derived at all.

## Round 2 (owner: "Fix the issues that you found and work on the open unknowns")
**Fixed.** The classical count `rank(Lambda^2 V) = C(rank V, 2)` is now stated with its hypothesis in three blocks: `volume-from-rigidity.md`, `volume-from-rigidity-proof.md`, `su2-emergence.md` (the fibre braiding deforms the flip flatly; otherwise only the categorical dimension `q + 1/q` is fixed and fibres of every dimension n >= 2 occur). Derived from the corpus artifact `FibreFunctorDimensionNotCategorical.lean` plus T12 and T15 below, so it falls under the corpus-derived exemption; no number, no Lean statement and no theorem conclusion beyond that qualification changes.

**T15 (new).** A symplectic-type fibre, `E = E2(q) + E2(i)`, n = 4: snake error 0, braid error 4e-51, Hecke error 8e-51, `delta = -(q + 1/q)`, antisymmetric channel rank 1, `tr sigma = 15.75` (flip would give 4). So the `volume-from-rigidity` remark that symplectic self-dual simple objects exist in every even rank is realised inside the same TL category with `Lambda^2 V = 1` throughout; parity of n does not decide it.

**U6, U7 (self-duality, two channels): reduced, not closed.**
- Axioms 1 to 4 are statements in the category (Hom spaces of the Hopf-Haar object); every fibre functor of the TL category gives the same Hom spaces. So they cannot distinguish the n = 2, 3, 4 fibres above, and cannot be what fixes n. They could still decide self-duality of V versus the non-self-dual W, but see the next point.
- Axiom 3 read literally (`Hom(1, Ad(A)) = 0` on the reduced adjoint) looks unsatisfiable for any nontrivial coend, because the characters `chi_V - dim V` are conjugation invariants in `ker(epsilon)`. I did not settle which reading the block intends (an adjoint of the Lie-algebra type would differ), so this is **not** a finding that the axiom is wrong. It means axiom 3 cannot be used as a self-duality selector until its reading is fixed. Question for the owner thread that wrote it.
- U7 is the same content as convention D (rank 2 equals `y_(1^3) = 0`), so it is derived exactly when D7 is.

**U8 (flatness): reduced to one statement, Lean not yet written.** Statement: a family `sigma(q)` of Hecke braidings on `R^n x R^n` with `sigma(1) = flip` has antisymmetric rank `n(n-1)/2` for all q (trace is continuous and the rank is an integer). Needs the Lean olean cache, which this container does not have (no `lean`, no cache); listed for a container that restores it.

**Still open:** why V is self-dual rather than W-like; why V x V has only two channels; the reading of axiom 3; Lean for U8 and for the T10 braid identity; scoring `z_3` against `z_D` (neutron thread's element).
