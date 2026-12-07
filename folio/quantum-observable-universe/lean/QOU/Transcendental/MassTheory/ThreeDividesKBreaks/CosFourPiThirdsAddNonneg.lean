import QOU.Transcendental.MassTheory.ThreeDividesKBreaks.CosOfThreeMulAddOne

/-!
# `ThreeDividesKBreaks`, step 5 of 8: `cos_four_pi_thirds_add_nonneg`

Split from `QOU.Transcendental.MassTheory.ThreeDividesKBreaks` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ThreeDividesKBreaks.lean`.

Archimedean step: T3 cos_four_pi_thirds_add_nonneg
-/

namespace QOU.Mass.ThreeDividesKBreaks

open Real

/-- **The feasibility window for the `2 mod 3` class.**

`cos (4π/3 + φ) ≥ 0` exactly when the total angle has come round to the fourth
quadrant, i.e. `φ ∈ [π/6, 5π/6]`: at `φ = π/6` the angle is `3π/2` and the
cosine is `0`, at `φ = 5π/6` it is `2π + π/6`. So a `2 mod 3` candidate becomes
FEASIBLE once its accumulated phase reaches `π/6` — it does not need to reach a
half turn. That small threshold is why the pattern breaks in this class first. -/
theorem cos_four_pi_thirds_add_nonneg {φ : ℝ} (h1 : π / 6 ≤ φ) (h2 : φ ≤ 5 * π / 6) :
    0 ≤ cos (4 * π / 3 + φ) := by
  have hrw : 4 * π / 3 + φ = (φ - 2 * π / 3) + (1 : ℤ) * (2 * π) := by
    push_cast; ring
  rw [hrw, Real.cos_add_int_mul_two_pi]
  apply Real.cos_nonneg_of_mem_Icc
  constructor <;> linarith

end QOU.Mass.ThreeDividesKBreaks
