import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics.TendstoRad

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics`: `tendsto_short`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)
variable {W} (F : W.Frame)

namespace Frame

/-- The contribution of short times is negligible. -/
theorem tendsto_short [DecidableEq ι] :
    Tendsto (fun x => F.rad x ^ (Fintype.card ι - 2) * ∫ t in Ioc 0 (F.rad x), W.heat t x)
      cofinite (𝓝 0) := by
  obtain ⟨ε, hε, h⟩ := F.exists_bound
  have hlim : Tendsto (fun r : ℝ => r ^ (Fintype.card ι - 2) * (r * exp (-(ε * r)))) atTop
      (𝓝 0) := by
    have h1 := ((tendsto_pow_mul_exp_neg_atTop_nhds_zero (Fintype.card ι - 2 + 1)).comp
      (tendsto_id.const_mul_atTop hε)).const_mul ((ε ^ (Fintype.card ι - 2 + 1))⁻¹)
    rw [mul_zero] at h1
    refine h1.congr fun r => ?_
    simp only [Function.comp, id]
    rw [mul_pow, ← mul_assoc, ← mul_assoc, inv_mul_cancel₀ (by positivity), one_mul]; ring
  refine squeeze_zero_norm' ?_ (hlim.comp F.tendsto_rad)
  filter_upwards [F.tendsto_rad.eventually_gt_atTop 0] with x hx
  rw [norm_mul, norm_of_nonneg (by positivity : 0 ≤ F.rad x ^ (Fintype.card ι - 2))]
  refine mul_le_mul_of_nonneg_left ?_ (by positivity)
  have h2 := norm_setIntegral_le_of_norm_le_const (μ := volume) (s := Ioc 0 (F.rad x))
    (f := fun t => W.heat t x) (C := exp (-(ε * F.rad x))) measure_Ioc_lt_top fun t ht => by
      refine (h t ht.1 x hx).trans ?_
      rw [max_eq_right ht.2, show ε * F.rad x ^ 2 / F.rad x = ε * F.rad x by field_simp]
      exact mul_le_of_le_one_right (exp_pos _).le (W.heat_zero_le_one ht.1.le)
  refine h2.trans (le_of_eq ?_)
  rw [measureReal_def, Real.volume_Ioc, sub_zero, ENNReal.toReal_ofReal hx.le, mul_comm]

end Frame

end Walk

end LatticeWalk.Decay
