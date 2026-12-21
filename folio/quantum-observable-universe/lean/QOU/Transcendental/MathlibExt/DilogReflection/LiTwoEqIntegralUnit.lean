import QOU.Transcendental.MathlibExt.DilogReflection.LiTwoEqIntegral
import QOU.Transcendental.MathlibExt.DilogReflection

/-! Chain step of `QOU.Transcendental.MathlibExt.DilogReflection`: `LiTwo_eq_integral_unit`. Statement and proof unchanged. -/

namespace DilogReflection
open scoped Topology
open _root_.QPochhammer
open Filter Set

open MeasureTheory in
/-- **Unit-interval integral representation**: `Li₂(y) = −∫₀¹ log(1 − yz)/z dz`
for `0 < y < 1`. The substitution `t = y·z` in `LiTwo_eq_integral`. -/
theorem LiTwo_eq_integral_unit {y : ℝ} (hy0 : 0 < y) (hy1 : y < 1) :
    LiTwo y = -∫ z in (0 : ℝ)..1, Real.log (1 - y * z) / z := by
  have hy : y ≠ 0 := ne_of_gt hy0
  -- the substitution `t = y·z`
  have hcomp : (∫ z in (0 : ℝ)..1, -Real.log (1 - y * z) / (y * z))
      = y⁻¹ • ∫ t in (y * 0 : ℝ)..(y * 1), -Real.log (1 - t) / t :=
    intervalIntegral.integral_comp_mul_left (fun t : ℝ => -Real.log (1 - t) / t) hy
  -- pull the constant `y⁻¹` out of the integrand
  have hpt : ∀ z : ℝ, -Real.log (1 - y * z) / (y * z)
      = y⁻¹ * (-Real.log (1 - y * z) / z) := by
    intro z
    rcases eq_or_ne z 0 with rfl | hz
    · simp
    · field_simp
  have hleft : (∫ z in (0 : ℝ)..1, -Real.log (1 - y * z) / (y * z))
      = y⁻¹ * ∫ z in (0 : ℝ)..1, -Real.log (1 - y * z) / z := by
    rw [← intervalIntegral.integral_const_mul]
    exact intervalIntegral.integral_congr fun z _ => hpt z
  rw [hleft, mul_zero, mul_one, ← LiTwo_eq_integral hy0 hy1, smul_eq_mul] at hcomp
  have hcancel : (∫ z in (0 : ℝ)..1, -Real.log (1 - y * z) / z) = LiTwo y :=
    mul_left_cancel₀ (inv_ne_zero hy) hcomp
  rw [← hcancel, ← intervalIntegral.integral_neg]
  exact intervalIntegral.integral_congr fun z _ => by rw [neg_div]

end DilogReflection
