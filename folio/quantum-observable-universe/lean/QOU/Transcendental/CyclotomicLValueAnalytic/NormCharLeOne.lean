import QOU.Transcendental.CyclotomicLValueAnalytic.CharPolylogConvergesTo

/-!
# Cyclotomic L-value decomposition, analytic step: `norm_char_le_one`

One archimedean statement per module (transcendental per-theorem strangler).
The overview of the analytic step is in `QOU.Transcendental.CyclotomicLValueAnalytic`.
-/

namespace QOU.BraidKnot.CyclotomicLValueDecomposition

open Polylogarithm

section Analytic

open AddChar MulChar

variable {K : ℕ} [Fact K.Prime]

/-- A character mod a prime takes values of norm at most `1`: `0` at `0`, a root of unity
elsewhere. -/
theorem norm_char_le_one (χ : MulChar (ZMod K) ℂ) (a : ZMod K) : ‖χ a‖ ≤ 1 := by
  by_cases h : a = 0
  · rw [h, MulChar.map_nonunit χ not_isUnit_zero, norm_zero]
    exact zero_le_one
  · have hu : IsUnit a := isUnit_iff_ne_zero.mpr h
    refine le_of_eq ((pow_eq_one_iff_of_nonneg (norm_nonneg _)
      (Nat.card_pos (α := (ZMod K)ˣ)).ne').mp ?_)
    rw [← norm_pow, ← map_pow, ← hu.unit_spec, ← Units.val_pow_eq_pow_val, pow_card_eq_one',
      Units.val_one, map_one, norm_one]

end Analytic

end QOU.BraidKnot.CyclotomicLValueDecomposition
