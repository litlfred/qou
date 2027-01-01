import Mathlib.MeasureTheory.Integral.Gamma

/-!
# The second moment of the unit Yukawa profile

The kernel `e^{-r/a} / (4π a² r)` puts the weight `r e^{-r/a} / a²` on the sphere of radius `r`. Its total
mass is `1` and its second moment is `6 a²`. So a folded density with this profile has radius excess
`(c² - cf²) ρ² = 10 a²` (`QOU.Nuclear.FoldedSecondMoment.radius_sq_sub_core`).

No measured value enters. Beans qou-h1e0 and qou-djv9.

Archimedean step: T3 yukawa_second_moment
-/

set_option autoImplicit false

namespace QOU.Transcendental.Nuclear.YukawaSecondMoment

open MeasureTheory Set Real

/-- **The unit Yukawa profile of range `a`** has total mass `1` and second moment `6 a²`, and a folded
density with this profile has radius excess `10 a²`. -/
theorem yukawa_second_moment {a : ℝ} (ha : 0 < a) :
    ∫ r in Ioi (0 : ℝ), r * exp (-r / a) / a ^ 2 = 1 ∧
    ∫ r in Ioi (0 : ℝ), r ^ 2 * (r * exp (-r / a) / a ^ 2) = 6 * a ^ 2 ∧
    ∀ c cf ρ : ℝ, 3 * ((c ^ 2 - cf ^ 2) * ρ ^ 2)
      = 5 * ∫ r in Ioi (0 : ℝ), r ^ 2 * (r * exp (-r / a) / a ^ 2) →
      (c ^ 2 - cf ^ 2) * ρ ^ 2 = 10 * a ^ 2 := by
  have key (n : ℕ) : ∫ r in Ioi (0 : ℝ), r ^ n * exp (-r / a) = n.factorial * a ^ (n + 1) := by
    have h := integral_rpow_mul_exp_neg_mul_Ioi (a := (n : ℝ) + 1) (r := a⁻¹) (by positivity)
      (by positivity)
    rw [Gamma_nat_eq_factorial, one_div, inv_inv] at h
    rw [mul_comm, ← rpow_natCast a (n + 1)]
    push_cast
    rw [← h]
    refine setIntegral_congr_fun measurableSet_Ioi fun r _ => ?_
    simp only [add_sub_cancel_right, rpow_natCast]
    congr 2; ring
  have h1 : ∫ r in Ioi (0 : ℝ), r * exp (-r / a) / a ^ 2 = 1 := by
    rw [integral_div]
    have := key 1
    simp only [pow_one] at this
    rw [this]; simp [ha.ne']
  have h2 : ∫ r in Ioi (0 : ℝ), r ^ 2 * (r * exp (-r / a) / a ^ 2) = 6 * a ^ 2 := by
    have e : (fun r : ℝ => r ^ 2 * (r * exp (-r / a) / a ^ 2))
        = fun r => r ^ 3 * exp (-r / a) / a ^ 2 := by funext r; ring
    rw [e, integral_div, key 3]; norm_num [Nat.factorial]; field_simp
  refine ⟨h1, h2, fun c cf ρ h => ?_⟩
  rw [h2] at h; linarith

end QOU.Transcendental.Nuclear.YukawaSecondMoment
