# Is a gravity vertex operator expected? (bean qou-sof5, 2026-12-19)

Scope (a): a decision test on one named object. Nothing is wired, no row changes, no Derived claim, no measured value enters. The owner is a mathematician, so physics terms are explained in words.

## Answer first

1. **On the object the corpus actually names (the Higgs vacuum object `A^(H)` with its residual `r = id - e`), no gravity vertex operator is expected.** The graviton candidate is a nonzero idempotent in the traceless symmetric square of `r (x) r`. With `dim_q r = [2] - 1`, which is exactly `1` at `q = 1`, the residual is rank one, a rank-one symmetric square is only its own trace part, and so the traceless channel is zero. A vertex operator needs a channel to act on; there is none.
2. **A channel appears only if the residual contains the spin-one object `V_1`.** Then `Sym^2 V_1 = V_2 + V_0` and the traceless part is the five-dimensional spin-two object `V_2`. Scan over residual spins 0, 1/2, 1, 3/2, 2: spin two first appears at spin one.
3. **The corpus residual is not spin one.** `[3] - ([2] - 1) = (q^2+1)(q^2-q+1)/q^2`, nonzero for every real `q`; it vanishes only at roots of `q^2+1` or `q^2-q+1`. And `([2] - 1) - 1 = (q-1)^2/q`, so the residual is the trivial rank-one object exactly at `q = 1` and deviates from it by that bar-even amount for `q != 1`.
4. **Recommendation (my judgement, not a finding):** do not build a gravity vertex operator now. First construct an object whose residual contains `V_1` (the custodial real four-dimensional doublet named in `higgs-vacuum-residual-graviton`, item 1) and a symmetric trace channel `P_0` from evaluation and coevaluation. Until then keep the catalogue cell as Gap and keep gravity on the Fefferman-metric route, where gravity is the metric and not an exchanged particle.

## Literature first

Corpus paths read: the catalogue `2026-12-12-forces-and-vertex-operators-catalogue.md` (section 0 and 0b: "decide first whether a vertex operator is expected at all"), `def:graviton` (`graviton.md`: existence is a conjecture), `higgs-vacuum-residual-graviton.md` (graviton candidate 3 and its four open requirements), `sym2-adjoint-spin-two-gauge-not-lorentz.md` (gauge spin two is not Lorentz spin two), `gravitational-coupling-conjecture.md` and `-routes.md` (gravity as an Einstein equation on a Fefferman lift, three routes, none fixes the coupling), `gibbs-vertex-state.md` (what a vertex factor is here), kinematic-inertia equivalence (inertia class). Standard references for the representation theory: Kassel, *Quantum Groups*, and Chari and Pressley, *A Guide to Quantum Groups*, for the fusion `V_j (x) V_j = sum V_J` and the sign of the braiding eigenvalue on each summand. Recalled from memory, not re-fetched.

## What was tested

Preregistered in the probe header, before running: [`gravity_vertex_expectation_probe.py`](../../computations/eightfold/gravity_vertex_expectation_probe.py). Exact sympy. Four claims, five spins scanned; the search space contains no gravitational coupling, so no fit is possible.

| Claim | Result |
|---|---|
| P1 traceless `Sym^2 V_0 = 0` | true |
| P2 `V_2` first lies in `Sym^2 V_j` at `j = 1` | true (spins 0, 1/2, 1, 3/2, 2 scanned) |
| P3 `[2]-1` differs from `[2j+1]` as a function of `q`, all five | true |
| P4 `[3]-([2]-1) = (q^2+1)(q^2-q+1)/q^2` | true |

Traceless symmetric dimensions at `q = 1`: spin 0 gives 0, spin 1/2 gives 3, spin 1 gives 5, spin 3/2 gives 10, spin 2 gives 14.

Lean, sorry-free, generic over a commutative ring, lean-direct exit 0: [`GravityVertexExpectation.lean`](../../folio/quantum-observable-universe/lean/QOU/EightfoldWay/GravityVertexExpectation.lean). It proves the classical count (`2(t+1) = d(d+1)`: `t = 0` iff `d = 1`, and `t = 5` iff `d = 3`) and the two quantum identities above with `q * qi = 1`.

## What this does not show

- The model of the residual as a simple `U_q(sl_2)` object is a stand-in. The corpus residual `r` is an idempotent in `End(A^(H))` with trace `[2]-1`, not shown to be a simple object. The conclusion is therefore about the dimension count and holds for the corpus residual only through that count.
- Whether `P_0` is the trace channel is the open premise of the graviton candidate. The count assumes it. If `P_0` were something else, the rank-one argument would need redoing.
- Gravity as a vertex operator is a separate question from gravity as the Einstein equation on the Fefferman lift. This audit says nothing against the second.
- A vertex operator that exists but acts on a different object than `A^(H)` is not excluded.

## Consequences for the catalogue

The gravity row stays Gap. Its "first test" (decide whether a vertex operator is expected) is answered as above for `A^(H)`. A new first test replaces it: construct the rank-three residual (custodial doublet) and the trace idempotent `P_0`, then check that the traceless symmetric channel has dimension five. Free choices needed: the custodial group identification, which is not constructed in the corpus.

## Addendum: looking for a rank-three residual (owner, 2026-12-19 15:03Z)

**Found: the bidoublet `V (x) V*`, not `A^(H)`.** Its dimension is `[2]^2`, and `[2]^2 - 1 = [3]` exactly (Lean `bidoublet_minus_singlet`, probe P5a). So with the singlet (trace line) as the vacuum, the residual is the adjoint `V_1`, rank three at `q = 1` and of dimension `[3]` for every `q`. This is the same object as the custodial bidoublet `1 + Ad` of Furey and Hughes (held in `library/furey-hughes-2022-plb-831-137186/`; the Lean file `T2N12BidoubletConjugation.lean` proves the `1 + Ad` split) and the weak label `V (x) V*` of the merged PR 15663. Rank-three residual from a single doublet needs no second Higgs doublet, so the open 2026-12-13 question about a second doublet does not block it.

**Two cautions.**
- The `q`-deformed involutive `1 + Ad` split exists only at `q^2 = 1` (`T2N12`, section 4). The dimension count above is for the fusion decomposition, which holds for all `q`; the conjugation that selects the vacuum direction does not.
- This is a different object from the corpus Higgs vacuum object `A^(H)` of dimension `[2]`. Taking the bidoublet as the graviton's base object is a choice, not adopted here; it would go to the owner as a card.

**What the channel is.** Traceless `Sym^2 V_1 = V_2`, dimension `[5]` (probe scan, `j = 1`; P5b only restates that scan). So the traceless symmetric channel exists on the bidoublet residual. But it is the gauge spin-two object of `sym2-adjoint-spin-two-gauge-not-lorentz`: the same group theory holds for every SU(2) gauge theory, and in the electroweak SU(2)_L it is a weak-isospin quintet, not a graviton. A vertex operator on it would be a gauge-spin-two vertex until a homomorphism to a Lorentz group and a reason for the metric role are supplied (the two requirements already listed in that remark).

**Updated recommendation (judgement).** The rank-three residual exists, so the gravity cell moves from "no object" to "object exists, identification missing". The next test is the Lorentz identification, not more representation theory.
