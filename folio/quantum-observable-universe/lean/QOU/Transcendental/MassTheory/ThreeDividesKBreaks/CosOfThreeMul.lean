import QOU.Transcendental.MassTheory.ThreeDividesKBreaks.TwoCosRecursion

/-!
# `ThreeDividesKBreaks`, step 2 of 8: `cos_of_three_mul`

Split from `QOU.Transcendental.MassTheory.ThreeDividesKBreaks` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ThreeDividesKBreaks.lean`.

Archimedean step: T1 cos_of_three_mul
-/

namespace QOU.Mass.ThreeDividesKBreaks

open Real

/-- **`k = 3m`: the `2π/3` part is whole turns, so only the accumulated phase
survives.**

This is why the multiples of 3 are the feasible ones at `δ = 0` (`cos 0 = 1`),
and equally why they STOP being feasible once `k·δ` passes `π/2`. -/
theorem cos_of_three_mul (m : ℕ) (δ : ℝ) :
    cos ((3 * m : ℕ) * (2 * π / 3 + δ)) = cos ((3 * m : ℕ) * δ) := by
  have h : ((3 * m : ℕ) : ℝ) * (2 * π / 3 + δ)
      = ((3 * m : ℕ) : ℝ) * δ + (m : ℤ) * (2 * π) := by
    push_cast; ring
  rw [h, Real.cos_add_int_mul_two_pi]

end QOU.Mass.ThreeDividesKBreaks
