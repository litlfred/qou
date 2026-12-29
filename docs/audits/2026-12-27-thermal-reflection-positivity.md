# Reflection positivity on the Reeb thermal circle (qou-64kc)

`conj:os-reflection-positivity-from-reeb` claims `⟨θ(φ), φ⟩_F ≥ 0` on the positive half of the Reeb
circle, with equality only when `φ` vanishes there, for `θ` the half turn `Z ↦ −Z`. Its Lean carrier
takes the statement as a free `Prop`, so it says nothing about the objects.

**Outcome.** With the half turn the claim is false. With the reflection that Osterwalder and Schrader
use, it can be stated on the objects, and it is a theorem for `O_q(SU(2))` with its Haar state. What is
left open is the step to `ℝ⁴`. The aether's own pairing is treated in
[2026-12-27-aether-form-is-haar-average.md](2026-12-27-aether-form-is-haar-average.md).

Lean: `QOU/Core/ThermalReflectionPositivity.lean`, over an ordered commutative ring in which `q` and
every `q^n − 1` (`n > 0`) are units. No fraction and no measured value.

## Why the half turn fails

The Reeb flow `φ_u` multiplies an observable of Reeb weight `n` by `uⁿ`, and `Z ↦ −Z` is `φ_{−1}`. So
`θ(φ)` has the same weight as `φ`. The Haar state is invariant under the flow, so it vanishes on every
nonzero weight, in particular on `θ(φ)φ` when `φ` is homogeneous of nonzero weight. For `φ = α` this
gives `h(φ_v(α)α) = 0` for every rotation `φ_v`, though `α ≠ 0` (`haar_rotation_form_alpha`). A reflection must send weight `n` to
weight `−n`.

The sketched argument in the block uses `ε(a S(b))` and `θ = S ∘ φ_{−1}`. At `φ = α` that expression is
`−1` (`counit_rotation_form_alpha`).

The block also calls three different maps "the same involution": `Z ↦ −Z` (a rotation), `Z ↦ Z⁻¹`, and
`φ_t ↦ φ_{−t}`. Only the last two invert the flow.

## The statement

- An insertion `(u, a)` is the observable `a` at the point `u` of the flow. A word of insertions has
  value `φ_{u₁}(a₁) ⋯ φ_{u_k}(a_k)`, and its correlation function is `h` of that value.
- `Θ` sends `(u, a)` to `(u⁻¹, a*)` and reverses the order of the word.
- The thermal circle has period `q⁻² ≤ u ≤ 1` (`σ_q = φ_{q⁻²}` is the modular automorphism of `h`), and
  the half circle is `q⁻¹ ≤ u ≤ 1`, with insertions in decreasing order of `u`.
- **Reflection positivity**: `∑_{l, l' ∈ F} h(Θ(l) l') ≥ 0` for every finite sum `F` of words in the
  half circle.

## What is proved

1. `reflectionPositive_iff`. For any algebra with a flow and a product-reversing reflection that inverts
   it, reflection positivity is equivalent to `h(x* x) ≥ 0` for all `x`. Since `(φ_u a)* = φ_{u⁻¹}(a*)`,
   the word `Θ(l)` has value the star of the value of `l`, so the double sum is `h(x* x)` with `x` the
   value of `F`. Conversely every `x` is the value of the one-letter word `(u, φ_{u⁻¹}(x))`.
2. `reflectionPositive_haar`. It holds for `O_q(SU(2))` and the Haar state, by the Peter–Weyl
   orthogonality already in the repository (`haarState_star_mul_self_pos`).
3. `reflectionForm_haar_eq_zero_iff`. The form vanishes on `F` exactly when `F` has value `0`. This is
   the correct equality case. Different sums of words can have the same value, so `F` itself need not
   be zero.
4. `haar_two_point_nonneg`, `haar_two_point_thermal`. `h(x* φ_{v²}(x)) ≥ 0`, and at the full turn
   `h(x* σ_q(x)) ≥ 0`.

By item 1 the inequality carries no more information than positivity of the state. The content is in
the Haar positivity and in having the right `Θ`.

## What stays open

- The aether's own pairing: settled in [2026-12-27-aether-form-is-haar-average.md](2026-12-27-aether-form-is-haar-average.md).
- The step to Euclidean fields on `ℝ⁴`: positions, locality, Euclidean covariance and the limit under
  `τ_arch`. The circle here carries time only.
- The star used is linear over the ordered ring. The conjugate-linear one is `starC`
  (`OqSU2ConjugateStar`); the positivity for it is not restated here.

## Proposed text change (owner's card)

- New definition: insertions, `Θ`, the half circle and reflection positivity on the thermal circle.
- New proposition: items 1 to 3, for `O_q(SU(2))` and the Haar state.
- Retire the conjecture as stated with its free-`Prop` class and its "aether `C*`-Frobenius positivity"
  axiom to fsh-guts. Keep as a conjecture only the descent to `ℝ⁴`, once it has a statement.
- Correct the sentences that identify `Z ↦ −Z` with time reflection, here and in the pointer to
  `rem:reeb-u1-five-roles`. The owner row of 2026-12-13 on N64 depends on this conjecture and should
  then point to the open part.

## Literature

- Osterwalder and Schrader, *Axioms for Euclidean Green's functions* I and II (1973, 1975): the
  reflection is `t ↦ −t` combined with complex conjugation and reversal of the arguments.
- Neeb and Ólafsson, *Reflection positivity for the circle group* and *KMS conditions, standard real
  subspaces and reflection positivity on the circle group*
  ([arXiv:1611.00080](https://arxiv.org/abs/1611.00080)): on the circle the reflection is an orientation
  reversing involution, and positivity on a half circle is tied to the KMS condition.
- Woronowicz, *Twisted SU(2) group* (1987): the Haar state and its orthogonality relations.
