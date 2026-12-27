import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics.IntegrableResc

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics`: `abs_sub_gauss_le`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)
variable {W} (F : W.Frame)

namespace Frame

/-- **Local limit theorem**, uniform in the direction of `x`. -/
theorem abs_sub_gauss_le [DecidableEq ι] {s : ℝ} (hs : 0 < s) (x : ι → ℤ) (hx : 0 < F.rad x) :
    |F.rad x ^ Fintype.card ι * W.heat (s * F.rad x ^ 2) x - F.gauss s| ≤
      ((2 * π) ^ Fintype.card ι)⁻¹ *
        ∫ u, |W.resc s (F.rad x) u - exp (-(s / 2 * W.quad u))| := by
  have h1 : sq (F.B ((F.rad x)⁻¹ • castVec x)) = 1 := by
    rw [map_smul, sq_smul, ← rad_sq, ← mul_pow, inv_mul_cancel₀ hx.ne', one_pow]
  have h2 := F.integral_quad_cos hs ((F.rad x)⁻¹ • castVec x)
  rw [h1] at h2
  have hq : Integrable fun u => exp (-(s / 2 * W.quad u)) := W.integrable_quad hs
  have hr := integrable_resc W hs hx
  have hcos {f : (ι → ℝ) → ℝ} (hf : Integrable f) :
      Integrable fun u => f u * cos (pair ((F.rad x)⁻¹ • castVec x) u) :=
    hf.mono (hf.aestronglyMeasurable.mul (Continuous.aestronglyMeasurable
      (f := fun u => cos (pair ((F.rad x)⁻¹ • castVec x) u)) (by fun_prop)))
      (ae_of_all _ fun u => by
        rw [Pi.mul_apply, norm_mul]
        exact mul_le_of_le_one_right (norm_nonneg _) (abs_cos_le_one _))
  rw [rad_pow_mul_heat F x hx, gauss, ← h2, ← mul_sub, abs_mul, abs_of_pos (by positivity),
    ← integral_sub (hcos hr) (hcos hq)]
  refine mul_le_mul_of_nonneg_left (abs_integral_le_integral_abs.trans ?_) (by positivity)
  refine integral_mono ((hcos hr).sub (hcos hq)).norm (hr.sub hq).norm fun u => ?_
  beta_reduce
  rw [← sub_mul, abs_mul]
  exact mul_le_of_le_one_right (abs_nonneg _) (abs_cos_le_one _)

end Frame

end Walk

end LatticeWalk.Decay
