import QOU.Transcendental.MathlibExt.TwoLevelSummation.Transform.AvoidsTotalAsymptotic

/-!
# The sum of the square, for a general kernel: `norm_one_sub_le`

A step of `Transform`.

Archimedean step: T2 norm_one_sub_le
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology MeasureTheory

/-- A ray of argument `≠ 0` stays away from `1`. -/
theorem norm_one_sub_le {c : ℂ} (hc : ‖c‖ = 1) {r : ℝ} (hr : 0 ≤ r) : ‖1 - c‖ / 2 ≤ ‖1 - r *
    c‖ := by
  have h1 : ‖(r : ℂ) * c - c‖ = |r - 1| := by
    rw [← sub_one_mul, norm_mul, hc, mul_one, ← Complex.ofReal_one, ← Complex.ofReal_sub,
        Complex.norm_real,
      Real.norm_eq_abs]
  have h2 : |r - 1| ≤ ‖1 - r * c‖ := by
    have := abs_norm_sub_norm_le ((r : ℂ) * c) 1
    rwa [norm_mul, hc, mul_one, Complex.norm_real, Real.norm_of_nonneg hr, norm_one,
        norm_sub_rev] at this
  have h3 : ‖1 - c‖ ≤ ‖1 - r * c‖ + ‖(r : ℂ) * c - c‖ := by
    refine le_trans (le_of_eq ?_) (norm_add_le _ _); congr 1; ring
  linarith

end MathlibExt.TwoLevel
