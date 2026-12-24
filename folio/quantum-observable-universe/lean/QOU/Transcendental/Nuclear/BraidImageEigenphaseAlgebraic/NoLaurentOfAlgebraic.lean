import QOU.Transcendental.Nuclear.BraidImageEigenphaseAlgebraic
import QOU.Transcendental.Nuclear.BraidImageEigenphaseExclusion
import QOU.Transcendental.Nuclear.BraidImageEigenphaseExclusion.NoBraidCharacterD
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import QOU.Core.BraidImageEigenphaseAlgebraic

/-!
# `BraidImageEigenphaseAlgebraic`, step 2 of 4: `no_laurent_of_algebraic`

Split from `QOU.Transcendental.Nuclear.BraidImageEigenphaseAlgebraic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 no_laurent_of_algebraic
-/

set_option autoImplicit false


namespace QOU.QBeta.BraidImageEigenphase

open Real Polynomial


/-! ### The Laurent case really is a special case

The module docstring claims this statement **subsumes**
`no_laurent_of_surjective_nonpos`.  That is a claim about the two theorems, so
it is checked here rather than asserted: the Laurent relation is the case
`d = 1`, `p₀ = −P`, `p₁ = X^N`, and re-deriving the predecessor from the new
statement is a two-line proof. -/

/-- **Subsumption, verified.**  `no_laurent_of_surjective_nonpos` re-derived as
the `d = 1` case of `coeffs_zero_of_surjective_nonpos`. -/
theorem no_laurent_of_algebraic
    (α : ℝ → ℝ)
    (hsurj : ∀ y : ℝ, y ≤ 0 → ∃ s : ℝ, 1 ≤ s ∧ α s = y)
    (P : ℝ[X]) (N : ℕ)
    (heq : ∀ s : ℝ, 1 ≤ s → 2 * Real.cos (α s) = P.eval s / s ^ N) :
    False := by
  set p : ℕ → ℝ[X] := fun j => if j = 0 then -P else (X : ℝ[X]) ^ N with hp
  have hne : p 1 ≠ 0 := by
    simp only [hp, if_neg (one_ne_zero)]
    exact pow_ne_zero _ Polynomial.X_ne_zero
  refine hne (coeffs_zero_of_surjective_nonpos α hsurj p 1 ?_ 1 le_rfl)
  intro s hs
  have hs0 : (0 : ℝ) < s := lt_of_lt_of_le zero_lt_one hs
  have hpow : (s : ℝ) ^ N ≠ 0 := pow_ne_zero _ (ne_of_gt hs0)
  have hval : 2 * Real.cos (α s) = P.eval s / s ^ N := heq s hs
  simp only [hp, Finset.sum_range_succ, Finset.sum_range_zero,
    if_neg (one_ne_zero), Polynomial.eval_pow,
    Polynomial.eval_X, pow_zero, pow_one, zero_add, mul_one]
  rw [hval]
  field_simp
  simp


end QOU.QBeta.BraidImageEigenphase
