import QOU.Transcendental.MassTheory.ThreeDividesKBreaks.CosOfThreeMul

/-!
# `ThreeDividesKBreaks`, step 3 of 8: `cos_of_three_mul_add_two`

Split from `QOU.Transcendental.MassTheory.ThreeDividesKBreaks` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ThreeDividesKBreaks.lean`.

Archimedean step: T3 cos_of_three_mul_add_two
-/

namespace QOU.Mass.ThreeDividesKBreaks

open Real

/-- **`k = 3m+2`: a fixed `4π/3` offset plus the accumulated phase.**

At `δ = 0` this is `cos (4π/3) = −1/2 < 0`, which is the infeasibility of the
non-multiples. The offset is fixed; the phase is not — and §3 is what happens
when the phase catches up. -/
theorem cos_of_three_mul_add_two (m : ℕ) (δ : ℝ) :
    cos ((3 * m + 2 : ℕ) * (2 * π / 3 + δ))
      = cos (4 * π / 3 + (3 * m + 2 : ℕ) * δ) := by
  have h : ((3 * m + 2 : ℕ) : ℝ) * (2 * π / 3 + δ)
      = (4 * π / 3 + ((3 * m + 2 : ℕ) : ℝ) * δ) + (m : ℤ) * (2 * π) := by
    push_cast; ring
  rw [h, Real.cos_add_int_mul_two_pi]

end QOU.Mass.ThreeDividesKBreaks
