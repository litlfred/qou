import QOU.Transcendental.MassTheory.CrewPartialTheta.CosineTransform.EvenPeriodicBound

/-!
# `four_bound`

A step of `CosineTransform`.

Archimedean step: T2 four_bound
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem four_bound (N : ℕ) (g : ℤ → ℂ) : ∃ C : ℝ, 0 ≤ C ∧ ∀ l, ‖four N g l‖ ≤ C := by
  refine ⟨∑ m ∈ Finset.range N, ‖g m‖, by positivity, fun l => ?_⟩
  refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun m _ => ?_)
  rw [norm_mul]
  refine mul_le_of_le_one_right (norm_nonneg _) ?_
  have : (2 * π * m * l / N : ℂ) = ((2 * π * m * l / N : ℝ) : ℂ) := by push_cast; ring
  rw [this, ← ofReal_cos, Complex.norm_real]
  exact Real.abs_cos_le_one _

end MathlibExt.PartialTheta
