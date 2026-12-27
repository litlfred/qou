# Can the binding scale `α = m_e · 8G` be derived?

Bean `qou-asae`, block `conj:binding-scale-catalan`. `G` is Catalan's constant, `B = (σ₀σ₁⁻¹)³` the Borromean braid.

**Answer.**

1. The volume is a theorem: the complement of the Borromean rings has volume `8G`. On main, Lean has it as `borromean_linkVol`, divided by the volume of the regular ideal tetrahedron.
2. The equation in the conjecture, `m_e |Vol_q(B)| = m_e · 8G` at the physical `q`, is **false**. This is proved for every `q` from 1/2 to 2.
3. That `8G` is the unit of the binding energy is not derived. No postulate gives it, and in the paper's own binding formula no unit fits the light nuclei.

Lean: `folio/quantum-observable-universe/lean/QOU/MassTheory/BorromeanVolumeScale.lean`, over an ordered commutative ring. No scored value depends on this and none was changed.

## 1. The equation is false

`def:algebraic-quantum-volume` makes `Vol_q(B)` the Markov trace `V` of `B`. With `h = q - 1/q` its closed form, already on main as `trMBorromeanR`, is

    V (h² + 4) = 4 + h² - 3h⁴ - h⁶,   so   (1 - V)(h² + 4) = h⁴ (h² + 3).

- `V ≤ 1` for every real `q ≠ 0`, with equality only at `h = 0` (`trace_le_one`, `trace_eq_one_iff`).
- `|V| ≤ 4` for `1/2 ≤ q ≤ 2` (`abs_trace_le_four`), and `8G` lies within 2/5 of 7.3277 (`abs_Vol_Borromean_sub_lt`). So `m_e |V| ≠ m_e · 8G` (`scale_ne`).
- Reading the volume as `ln |V|` does not help. That is at most `ln 4` on the same range.
- For large `q`, `V` is large and negative. So `|V| = 8G` does have a solution, but it lies above `q = 2`.

The physical `q` is about 1.11. That number comes from a measurement, so it is not in the Lean statement; the statement covers the whole range.

The block also places the algebraic scale in `ℤ[q^(1/2), q^(-1/2)]`. The trace has the denominator `(q² + 1)²`, so it is not there.

## 2. Where `8G` does come from, and why that is not an energy

The volume conjecture is proved for the Borromean rings (Garoufalidis and Lê, arXiv:math/0508100, Theorem A.1, as recorded in the audit of 3 December). The colored Jones polynomial at the root of unity `e^(2πi/n)` grows like `exp(n · 8G / 2π)`.

- This is a limit in the color `n` at roots of unity. It is not a value at a real `q`, where the paper evaluates energies.
- It is a growth rate for each unit of color. To turn it into an energy one must say which energy one unit of color costs. That is the same missing unit as before, so nothing is gained.

The unit is also not free. The paper reads an energy as `-E ln V` of a braid's trace, and `cal1_unique` fixes `E` from the electron alone. That `E` depends on `q`. So a second unit `8G` for the same kind of energy is a choice, and it conflicts with the first: with it, the electron's own word would have the energy `2.7 m_e`, not `m_e` (computed at the physical `q`).

Earlier rounds (`2026-12-03-c9-lambda-8g-derivation-findings.md`) searched for a reason to drop the factor `1/ℏ_q²` from the paper's rule for the muon. They found none.

## 3. Comparison with measured values

This section is not part of any proof. It uses the stored witness `catalan-binding.witness.json`. Ratios of binding energies do not depend on the unit `α`:

| Ratio of binding energies | The paper's formula | Measured |
|---|---|---|
| tritium / deuteron | 2.34 | 3.81 |
| helium-3 / deuteron | 1.72 | 3.47 |
| helium-4 / deuteron | 3.06 | 12.72 |

So the fault is in the formula, not in the unit: `8G` cannot make it right, and no other number can.

## 4. Proposed text, for the owner's approval

Make the block a definition, and say what is chosen. The caveat about the tail prefactor stays.

> Let `B` be the Borromean braid and `G = Σ (-1)^k/(2k+1)²` Catalan's constant. The **Borromean energy scale** is `α = m_e Vol(B) = 8G m_e`, where `Vol(B)` is the hyperbolic volume of the complement of the Borromean rings.
>
> The equality `Vol(B) = 8G` is a theorem. The use of `α` as the unit of a binding energy is a choice, and no argument derives it. The volume is not the value of the algebraic quantum volume at the physical `q`: for `1/2 ≤ q ≤ 2` that value is at most 4 in absolute value, while `8G > 6`.

What follows from this:

- `rem:binding-scale-catalan-argument` goes to fsh-guts. Its content is the volume statement and the claim that is now a choice.
- `conj:gravity-spectral-prefactor` is stated only under the hypothesis `α = m_e · 8G`. With a definition in its place, the hypothesis becomes "the prefactor is this scale". It stays a conjecture.
- Three blocks use `α` in a formula: the reading of the Wedderburn functional as an atomic mass, the mass formula for light isotopes, and the six-term binding formula. They should say "with the chosen scale `α`". The last two stay as they are otherwise.

The alternative is to retire the block and these formulas with it, since section 3 shows that the formula fails for light nuclei whatever the unit. That is a larger change.
