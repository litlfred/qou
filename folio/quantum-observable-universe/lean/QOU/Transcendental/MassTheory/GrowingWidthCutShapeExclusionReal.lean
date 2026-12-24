import QOU.Transcendental.MassTheory.GrowingWidthCutShapeExclusionReal.SqrtMulLeMax

/-!
# Growing-width cut: the `Real.sqrt` forms (Transcendental companion)

Split from `QOU.MassTheory.GrowingWidthCutShapeExclusion` (bean `qou-dk7p`). That
file states the bounds with the square root as a symbol `s`, `0 ≤ s`, `s² = x`.
This file instantiates `s := Real.sqrt x` and keeps the original names.

The earlier steps of this file are a chain of modules under `GrowingWidthCutShapeExclusionReal/`, one
archimedean step each (issue #12834).

Archimedean step: T3 best_constant_error_lower_bound
-/
set_option autoImplicit false

namespace QOU.MassTheory

/-- The quantitative form at `ℝ`: the worst multiplicative error is at least
`√(rmax / rmin)`. -/
theorem best_constant_error_lower_bound
    {rmin rmax c : ℝ} (hmin : 0 < rmin) (hle : rmin ≤ rmax) (hc : 0 < c) :
    Real.sqrt (rmax / rmin) ≤ max (rmax / c) (c / rmin) :=
  best_constant_error_lower_bound_of_sq hmin hle hc (div_mul_cancel₀ _ hc.ne')
    (div_mul_cancel₀ _ hmin.ne')
    (by rw [Real.sq_sqrt (div_nonneg (le_trans hmin.le hle) hmin.le), div_mul_cancel₀ _ hmin.ne'])

end QOU.MassTheory
