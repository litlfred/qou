import QOU.Transcendental.MassTheory.ThreeDividesKBreaks.CosOfThreeMulAddTwo

/-!
# `ThreeDividesKBreaks`, step 4 of 8: `cos_of_three_mul_add_one`

Split from `QOU.Transcendental.MassTheory.ThreeDividesKBreaks` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ThreeDividesKBreaks.lean`.

Archimedean step: T1 cos_of_three_mul_add_one
-/

namespace QOU.Mass.ThreeDividesKBreaks

open Real

/-- **`k = 3m+1`: offset `2π/3`.** Included so the three classes are visibly a
partition and a reader is not left wondering whether this one behaves
differently. It does not — it has the largest threshold, `5π/6`, which is why
the probe finds its first feasible member at `k = 103` rather than 23. -/
theorem cos_of_three_mul_add_one (m : ℕ) (δ : ℝ) :
    cos ((3 * m + 1 : ℕ) * (2 * π / 3 + δ))
      = cos (2 * π / 3 + (3 * m + 1 : ℕ) * δ) := by
  have h : ((3 * m + 1 : ℕ) : ℝ) * (2 * π / 3 + δ)
      = (2 * π / 3 + ((3 * m + 1 : ℕ) : ℝ) * δ) + (m : ℤ) * (2 * π) := by
    push_cast; ring
  rw [h, Real.cos_add_int_mul_two_pi]

/-! ### 3. The refutation -/

end QOU.Mass.ThreeDividesKBreaks
