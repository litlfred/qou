# Is the one-sided weak-vertex weight the Hilbert series of `Sym(V₂)`?

Bean `qou-a026`, on `conj:hilbert-series-vertex-weight`: `w(o) = Σ (-1)ⁿ [n+1]_q oⁿ`, which is `1/(1 + h + o²)` at `o = h/[2]`, with `h = q - q⁻¹`.

**Answer.** No, for the weight that the paper defines. Its first coefficient already differs.

Lean, over commutative rings, no measured value: `folio/quantum-observable-universe/lean/QOU/Nuclear/VertexFactorNotHilbertSeries.lean`. No paper text was changed.

## 1. The definition

`def:vertex-factor` is the uniform weight divided by the Gibbs weight, leg by leg. A leg up contributes `1/(1+o)` and a leg down `1/(1-o)`. The one-sided pair, both legs up, is `(1+o)⁻²`. The conjecture block never refers to this definition. Its Lean class takes the weight as a free series and assumes its coefficients.

## 2. What is proved

**The coefficients.**

- With `u` legs up and `d` legs down, the coefficient of `o` is the integer `d - u` (`coeff_one_vertexFactor`). The conjecture says `-[2]_q`. So it would make `[2]_q` an integer (`conjecture_forces_integer`).
- For the one-sided pair every coefficient is `(-1)ⁿ (n+1)` (`coeff_vertexFactor_pair`). The conjecture then forces `(q-1)² = 0` (`conjecture_forces_one`). So the defined weight has the classical coefficients, which the conjecture's own item 5 calls a decoy.

**The values.** `q` and `o` are related by `[2] o = h`, so one value can be written as different series in `o`. The comparison of values does not depend on this. For the pair the two values agree only if `q² = 1` (`values_agree_only_at_one`).

**Other finite definitions.** Clearing denominators,

`q (q²+1)² (1 + h + o²) = (q³+q²-q+1)(q³+q²+q-1)` (`den_factor`).

- At a root of `q³+q²+q = 1` the conjectured weight has no value (`no_value_at_root`). The vertex factor does. An example is `q = 2` in `ℤ/13`.
- No polynomial in `q` over powers of `2`, `q`, `[2]`, `[3]`, `[4]`, `[5]` equals the conjectured weight (`not_finite_expression`). A trace of a finite braid expression with such coefficients has that form. So no such trace is this weight, for any number of legs and any insertion of the weak vertex.
- Allowing all `[n]` as denominators does not help. The cubic changes sign between `0` and `1`, so it has a real root there (by hand), and at a positive `q` every `[n]` is positive (`quantum_integer_pos`).

## 3. What is left

The conjectured weight can only come from an infinite sum. One is known: `Σ (-h)ⁿ yₙ`, with `yₙ = [n+1]/[2]ⁿ` the Markov trace of the `q`-symmetriser on `n` strands (`HqMarkovTowerPremises.lean`). It is a sum over all strand numbers with weight `-h` for each strand. No rule in the paper makes the weak vertex such a sum. The audits of 2026-12-06 list this as an unproved premise, and it stays one.

## 4. Limits

- The refutation is for `def:vertex-factor`. That the physical vertex state is the Gibbs state is a separate conjecture (`conj:gibbs-vertex-state`) and is not touched.
- If "one-sided weight" is meant as a new, undefined quantity, the conjecture cannot be proved or refuted, because it has no content beyond naming a series.

## 5. Proposed text (needs litlfred's approval)

1. Retire `conj:hilbert-series-vertex-weight` and its class to fsh-guts.
2. Keep the proved part as a proposition on the Hilbert series of `Sym(V₂)`: the generating function, the factorisation, the classical limit and the equivalence of the two forms. Its Lean is over a field. `HilbertSeriesDerivation.lean` has the generating function over a commutative ring already.
3. Add one sentence: the vertex factor is a different function, equal to this series only at `q = 1`.

## 6. Literature

- The Hilbert series and quantum dimensions are standard: C. Kassel, *Quantum Groups*; not reread here.
- Earlier audits used: `2026-12-06-hq-derivation-attempt.md`, `2026-12-06-hq-gap-and-hecke-series.md`, `2026-12-13-weak-vertex-exponent-connected.md`. They showed that the premises are not derived. The comparison with `def:vertex-factor` and the exclusion of finite expressions are new here.
