/-
The bilinear trace form `(x, y) ↦ τ(x y)` on Temperley–Lieb is not positive
definite (bean qou-skf0; sketch `prf:frobenius-self-duality-forces-lp-dual-extraction`).

Take two Temperley–Lieb generators `e₁, e₂` with
  `e₁² = δ e₁`, `e₂² = δ e₂`, `e₁ e₂ e₁ = e₁`, `e₂ e₁ e₂ = e₂`,
and a real-linear functional `τ` (an additive map with `τ(r x) = r τ(x)`) with the Markov-trace values
  `τ(e₁) = τ(e₂) = 1/δ`, `τ(e₁e₂) = τ(e₂e₁) = 1/δ²`.
For the commutator `x = e₁e₂ − e₂e₁` one has `x² = e₁e₂ + e₂e₁ − δ(e₁ + e₂)`,
so `τ(x²) = 2/δ² − 2`, which is negative for `δ > 1`.

So the strong-duality argument cannot use `τ(xy)` as an inner product on
`TL_n` for `n ≥ 3`. It does not need to: `dual_of_lowerBound_functional` in
`OperatorSelectionStrongDuality` works for functionals on any
finite-dimensional real space. Jones positivity of `τ(x x*)` for `δ ≥ 2`
concerns the `*`-form, a different form, and is not used. The involution `*`
reverses words and fixes each `eᵢ`, so `x* = e₂e₁ − e₁e₂ = −x`. Hence
`τ(x* x) = −τ(x²) = 2 − 2/δ² > 0`, as Jones positivity predicts. The negative
value comes from dropping `*`, not from a failure of positivity.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace QOU.MassTheory.TLTraceFormIndefinite

variable {A : Type*} [Ring A]

/-- The square of the commutator of two Temperley–Lieb generators, over any
commutative base ring `R` (the identity uses only the defining relations). -/
theorem commutator_sq {R : Type*} [CommRing R] [Algebra R A] (δ : R) (e₁ e₂ : A)
    (h₁ : e₁ * e₁ = δ • e₁) (h₂ : e₂ * e₂ = δ • e₂)
    (h₁₂₁ : e₁ * e₂ * e₁ = e₁) (h₂₁₂ : e₂ * e₁ * e₂ = e₂) :
    (e₁ * e₂ - e₂ * e₁) * (e₁ * e₂ - e₂ * e₁) =
      e₁ * e₂ + e₂ * e₁ - δ • e₁ - δ • e₂ := by
  have expand : (e₁ * e₂ - e₂ * e₁) * (e₁ * e₂ - e₂ * e₁) =
      (e₁ * e₂ * e₁) * e₂ - e₁ * (e₂ * e₂) * e₁ - e₂ * (e₁ * e₁) * e₂ +
        (e₂ * e₁ * e₂) * e₁ := by noncomm_ring
  rw [expand, h₁₂₁, h₂₁₂, h₁, h₂, mul_smul_comm, smul_mul_assoc, h₁₂₁,
    mul_smul_comm, smul_mul_assoc, h₂₁₂]
  abel

/-- **The trace form is indefinite**, over an ordered commutative ring. The hypotheses
`δ τ(e₁) = δ τ(e₂) = 1` and `τ(e₁e₂) = τ(e₂e₁) = τ(e₁)²` are the Markov-trace values above, written without
dividing. For `δ > 1` the commutator `x = e₁e₂ − e₂e₁` has `τ(x x) = 2 τ(e₁)² − 2 < 0`. The functional `τ` is
an additive map that is `K`-homogeneous (`hτ`); every `K`-linear functional is one. -/
theorem trace_commutator_sq_neg {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [Algebra K A]
    (δ : K) (hδ : 1 < δ) (e₁ e₂ : A) (τ : A →+ K)
    (hτ : ∀ (r : K) (x : A), τ (r • x) = r * τ x)
    (h₁ : e₁ * e₁ = δ • e₁) (h₂ : e₂ * e₂ = δ • e₂)
    (h₁₂₁ : e₁ * e₂ * e₁ = e₁) (h₂₁₂ : e₂ * e₁ * e₂ = e₂)
    (t₁ : δ * τ e₁ = 1) (t₂ : δ * τ e₂ = 1)
    (t₁₂ : τ (e₁ * e₂) = τ e₁ ^ 2) (t₂₁ : τ (e₂ * e₁) = τ e₁ ^ 2) :
    τ ((e₁ * e₂ - e₂ * e₁) * (e₁ * e₂ - e₂ * e₁)) = 2 * τ e₁ ^ 2 - 2 ∧
      τ ((e₁ * e₂ - e₂ * e₁) * (e₁ * e₂ - e₂ * e₁)) < 0 := by
  have hval : τ ((e₁ * e₂ - e₂ * e₁) * (e₁ * e₂ - e₂ * e₁)) = 2 * τ e₁ ^ 2 - 2 := by
    rw [commutator_sq δ e₁ e₂ h₁ h₂ h₁₂₁ h₂₁₂]
    simp only [map_sub, map_add, hτ, t₁, t₂, t₁₂, t₂₁]
    ring
  refine ⟨hval, ?_⟩
  rw [hval]
  have h0 : 0 < τ e₁ := (mul_pos_iff_of_pos_left (zero_lt_one.trans hδ)).1 (t₁ ▸ one_pos)
  have h1 : τ e₁ < 1 := by nlinarith
  nlinarith

end QOU.MassTheory.TLTraceFormIndefinite
