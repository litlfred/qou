import QOU.MassTheory.GrowingWidthCutShapeExclusion
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# `GrowingWidthCutShapeExclusionReal`, step 1 of 2: `sqrt_mul_le_max`

Split from `QOU.Transcendental.MassTheory.GrowingWidthCutShapeExclusionReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GrowingWidthCutShapeExclusionReal.lean`.

Archimedean step: T3 sqrt_mul_le_max
-/

set_option autoImplicit false
namespace QOU.MassTheory

/-- The geometric mean never exceeds the max, at `ℝ`. -/
theorem sqrt_mul_le_max {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    Real.sqrt (x * y) ≤ max x y :=
  le_max_of_sq_eq_mul hx hy (Real.sqrt_nonneg _) (Real.sq_sqrt (mul_nonneg hx hy))

end QOU.MassTheory
