# What an operator that commutes with braids sees of the lepton generation (2026-12-26)

Follows `2026-12-24-third-lepton-from-the-mass-definition.md`. Bean `qou-kbeq`. Taken as given: N5 and N26 (the lepton
words), the calibrations, and the frame-coaction operator of the first-principles chain. No term is added. No paper text,
scored number or label changes. Lean: `QOU/MassTheory/NaturalOperatorGeneration.lean`, no `sorry`; the word results are over a
commutative ring, the two inequalities over an ordered one. Checked: the file compiles on its own; the full library was not built.

**Result.** An operator that commutes with every braid can tell the electron, muon and tau apart, but only through one number.
So its values on the three words satisfy one relation that does not depend on the operator. Read linearly, or as a square, that
relation excludes the measured masses for every real `q > 0`, `q ≠ 1`, when the values are expectation values.

## Setting

`H` acts on the strands and commutes with every braid. The word `β` enters through a number that is linear in `β`, such as
`tr_q(β H)`. Then `φ(β) = tr_q(β H)` is linear and `φ(xy) = φ(yx)`. The strands act through the Temperley–Lieb relations of the
paper's rank-two fibre. The operators `P`, `D`, `D²` and `N` with its spinor strand closed are all of this kind. The words are
`σ₀σ₁σ₀`, `σ₀⁴σ₁⁻¹`, `σ₀⁶σ₁⁻¹`, and `p = q⁻¹`.

| Statement | Lean |
|---|---|
| For **any** linear `φ` and any rest `y`: `M_{g+2} = (q² + q⁻²) M_{g+1} − M_g`, with `M_g = φ(σ₀^{2g} y)`. `H` need not commute with braids | `twist_step` |
| `φ(μ) = φ(e) − (q − p)(q⁴ + 1 + p⁴) c` and `φ(τ) = q² φ(e) − (q − p)(q⁶ + q² + p² + p⁶) c`, with `c = φ(e₀e₁)` | `muon_eq`, `tau_eq` |
| `[6] (φ(τ) − q² φ(e)) = [8] (φ(μ) − φ(e))`, for every such `φ` (stated after division by `[2]`) | `one_relation` |
| The same for expectation values `E = φ/ψ`, cleared of denominators | `normalised_relation` |
| With the Markov trace as `ψ`: `(E_μ − E_e)/(E_τ − E_e) = [6] t₃ / ([8] t₂) > 1/2` for every `q > 0`, `q ≠ 1`, when `E_τ ≠ E_e` | `ratio_gt_half` |

## The closed strand around the word

This is the candidate of section 5c of the chain: `⟨P⟩ = tr_q(βP)/tr_q(β) = f(1) + w (f(3) − f(1))`.

1. **Closed form** (`ladder_value`). For `σ₀^{2g}σ₁⁻¹`,
   `w_g = (q^{2g+2} + q^{2g} + q^{2g−2} + q^{2g−4}) / (q^{2g} + q^{2g−2} + q^{2g−4} + q^{−2g−2})`.
   As `g → ∞` it tends to `q [4]/[3]` for `q > 1` and to 0 for `0 < q < 1` (by hand). The electron word has `w = 1`.
2. **Leading term.** The numerator is `(q − 1)²` times a factor that equals 15 times the trace at `q = 1`, for every `g`
   (`axis_leading`, `axis_leading_at_one`). The electron's value is `f(3)`, also with 15. So the ratios tend to 1 as `q → 1`.
3. **Adding a strand changes the value** (`strand_changes`): for `q > 1`, `σ₀²` on two strands stays below `σ₀σ₁σ₀` on three.
4. **No repair by another function.**
   - *Another natural operator.* Let `T` be natural, the cup included, and let its closed value on every braid be unchanged under
     both stabilisations. Then on `n` strands it equals the operator on `n − 1` strands with a free strand added, so it is a constant
     (`stable_is_constant`). This uses that `q − p` is regular and that a value for every braid fixes the operator (generic `q`).
     With only the positive stabilisation the argument does not apply.
   - *A polynomial in `⟨P⟩`.* The unknot as `σ₁⋯σ_{n−1}` has `⟨P⟩ + [2] = ([3] q^n + q^{−3n})/[2]`. For real `q > 1` these are infinitely
     many different values, so a polynomial in `⟨P⟩` that is the same for all of them is constant. By hand; the formula was checked
     exactly for `n ≤ 6` at two values of `q`. Closing the spinor strand of `N` gives `P` back, so `⟨N⟩` adds nothing.

So an energy of this kind belongs to a class at fixed `n`. It cannot also be invariant under both Markov moves.

## Comparison, made once, with nothing adjusted

| Reading of the operator's value | Consequence | Measured |
|---|---|---|
| Expectation value is the mass | `(m_μ − m_e)/(m_τ − m_e) = 0.842` at `q₀`, and above `1/2` for every `q` | 0.0592 |
| Expectation value is the squared mass | the same number for the squares | 0.0035 |
| Expectation value is the logarithm of the mass | the same number for the logarithms | 0.654 |
| Unnormalised value is the mass | `m_τ = 289 m_e` at `q₀` from `m_e` and `m_μ`, or 191 with the framing factor | 3477 |

- The proved bound `1/2` does not exclude the logarithmic reading. On a grid of `q` from 0.05 to 10 the ratio stays above 0.708, which
  does exclude it. That is a computation, not a proof.
- The unnormalised relation excludes the measured masses at `q₀`, not at every `q`.

## What this means for K-b

An energy operator that commutes with braids does not give Koide's relation or the volume rule under these readings. What is left:

1. an operator that does not commute with braids. It then gives different values on conjugate words, while N5 names a class;
2. a number that is not linear in the word, such as the volume of a complement or a leading exponent. The paper's muon rule is of
   this kind;
3. an operator that itself changes with the generation. That would be an added statement.

None is chosen here. For quarks `twist_step` applies as soon as three generations differ only by full twists in the same word.

## Literature

The recurrence is the skein relation of the Jones polynomial for two parallel strands, and the count of class functions on three
strands is standard Temperley–Lieb representation theory. In the corpus, `prop:lepton-ladder-relation` has the ladder recurrence for
the words. The value with an encircling strand is the invariant of the closed braid with its axis, a conjugacy invariant. I did not
find `one_relation` or its use as a test of an energy operator in the corpus or in a short web search.
