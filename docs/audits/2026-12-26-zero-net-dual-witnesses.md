# Why sixteen LP/SDP witnesses report a zero net-constraint dual (2026-12-26)

**Question** (bean `qou-augu`). Several committed LP/SDP witnesses report `y0* = 0` for the dual of the net constraint `Σⱼ xⱼ = n`. Is the zero a degenerate constraint, a solver artefact, or a genuine slack? Decide each witness with exact rational duals.

**Literature.** For a linear program, the dual of an equality constraint is zero on every optimal dual exactly when the constraint can be dropped without changing the optimum (complementary slackness; Schrijver, *Theory of Linear and Integer Programming*, Wiley, 1986, chapter 7 on duality). The case here is the simplest one: the cost already lies in the cone of the inequality rows, and a radical direction of the Gram makes that the only way to write it.

**Setting.** The operator-selection LP (prop:operator-selection-lp) is: minimise `tᵀx` subject to `Gx ≥ 0`, `1ᵀx = n`. A dual is a pair `(y0, y)` with `y ≥ 0` and `t = y0·1 + Gᵀy`.

## Result

On `main` at `3e111f7b263`, 51 witnesses carry a numeric `y0_star`, and 16 of them report `|y0*| ≤ 1e-12`. This is 14 of 57 in the bean, now 16 of 51. Every operator-selection LP in all 16 producers was re-run on the exact rational simplex (`backend="exact"`, with a KKT certificate) using `scripts/zero-net-dual-exact-audit.py`. Every one gives **`y0 = 0` exactly**. In no case is the zero a solver artefact. The committed values of about `1e-46` are the 50-digit MPFR backend's rounding of an exact zero.

The zero is **forced**: every dual of these LPs has `y0 = 0`. There are two mechanisms.

### Class A: the cost is the identity row of the Gram (11 witnesses)

The basis is the normal form `(1, σ₀, σ₁, σ₀σ₁, σ₁σ₀, σ₀σ₁σ₀)` of `H₃(q)`, `G_ij = tr(bᵢbⱼ)` is the convention-D Markov trace form, and the cost is `tⱼ = tr(bⱼ)`. Since `b₀ = 1`, `t` is row 0 of `G`. So `y = e₀`, `y0 = 0` is a dual, and the exact solver's active set is `[0]` in every call. The trace form has the q-antisymmetriser `v = ((−1/q)^len w)` as its radical, with `Σv = (q − 1)(q² − q + 1)/q³ ≠ 0` and `t·v = (Gv)₀ = 0`. So no dual has `y0 ≠ 0`.

Proved in Lean, `QOU/Confinement/ZeroNetDualH3.lean` (new; over any commutative ring with no zero divisors, no field, no order):

* `y_0_eq_zero_of_scaled_gram`: if `c · G = gramDScaled q` with `c ≠ 0` (in `ℚ(q)`, `c = (q² + 1)²`), `t` is row 0 of `G`, and `(q − 1)(q² − q + 1) ≠ 0`, then every dual has `y0 = 0`.
* `dual_exists_identity_row`: `y = e₀`, `y0 = 0` is a dual.

They rest on `gramDScaled_mulVec_radical_eq_zero` (NucleonConventionDPositivity.lean) and `y_0_eq_zero_of_radical` (operator_selection_lp.lean). The same identities were checked symbolically over `ℚ(q)` with sympy: `G` symmetric, `t = G e₀`, rank 5, `Gv = 0`.

| Witness | LP calls | Exact `y0` |
|---|---|---|
| a-K-via-lp-dual-hecke-basis | 2 | 0 |
| all-nuclides-sdp-admissibility | 2231 | 0 |
| binding-sdp-bondgraph-degenerate | 3 | 0 |
| he3-pairknot-composite-lp | 1 | 0 |
| nucleus-operator-selection-sdp | 4 | 0 |
| pn-alpha-lp-dual | 41 | 0 |
| qbeta/qbeta-c3-barodd-binding-sdp-dual | 1 | 0 |
| probes/qbeta-confinement-sdp-offset-homogeneity | 4 | 0 |
| qbeta/qbeta-symbolic-sdp-strict-complementarity | 3 | 0 |
| toffoli-lp-stability | 1 | 0 |
| wedderburn-pair-volumes | 1 | 0 |

Two more witnesses solve the same LP with an exact `ℚ(q)` certificate and no solver (`backend = "exact-certificate-Q(q)"`, `y* = e₀`, `y0_star_exact = "0"`). They are covered by the same theorem: **borromean-axial-coupling** and **molecular-frobenius-lp**.

A note on the 50-digit inputs. The Gram that these producers pass to the solver is a 50-digit decimal. Read as rationals it has rank 6, not 5, because truncation lifts the exact radical. The exact solver still returns `y0 = 0`, because `t = G e₀` holds digit for digit, and so the zero does not depend on the rounding.

### Class B: partition-indexed LPs with a radical orthogonal to the cost (2 witnesses)

Here `t` is not a row of `G`. The Gram is rank-deficient, and every radical vector `v` that the exact elimination finds has `Σv ≠ 0` and `t·v = 0`. So `y0 = 0` is forced by `y_0_eq_zero_of_cost_perp_radical` (operator_selection_lp.lean), with no further assumption.

| Witness | `d` (rank) of each LP | Exact `y0` |
|---|---|---|
| a-K-via-lp-dual-full | 3 (2), 3 (2), 11 (4), 30 (5), 30 (5), 77 (7) | 0 |
| habiro/habiro-correction-shadow-price-test | 30 (5) | 0 |

Their reported `y*` entries are `1 ± 1e-17`, not exact. That points to a float64 value in the inputs (the per-partition cache) and is recorded as a separate precision finding. It does not affect `y0`.

### Class C: no net constraint (1 witness)

**co-bond-order-active-set.** Its main program is a box LP solved in closed form, with no `Σⱼ xⱼ = n` row. Its `y0_star = "0"` is a placeholder (producer line 298: "no net-conservation constraint in box LP"), not a dual value. Its orthogonal-channel LPs report `y0 = 499999/500000` and `999997/1000000`, which are nonzero and not among the 16.

## What changes and what does not

No printed number changes. This adds a Lean file, a re-run script and this audit. The degeneracy is the one that `MarkovCostBlindToSignBlock.lean` already proved for braid-inserted costs (bean `qou-ndsa`). The new file states the plain-cost case directly, as the 13 class A witnesses use it.

From the bean's August list: confinement-lp, lp-duality-check and frobenius-repose have no witness file on `main`, so they are not counted.

**Still open** (separate beans): the float64 contamination in the a-K-full and habiro inputs, and a QA check that a reported `y0* = 0` is classified (A, B or C) rather than flagged.
