import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics.TendstoShort

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics`: `tendsto_long`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)
variable {W} (F : W.Frame)

namespace Frame

/-- The contribution of long times tends to the integral of the Gaussian. -/
theorem tendsto_long [DecidableEq ι] (hd : 3 ≤ Fintype.card ι) :
    Tendsto (fun x => ∫ s in Ioi (0 : ℝ), (Ioi (F.rad x)⁻¹).indicator
        (fun s => F.rad x ^ Fintype.card ι * W.heat (s * F.rad x ^ 2) x) s)
      cofinite (𝓝 (∫ s in Ioi (0 : ℝ), F.gauss s)) := by
  refine Tendsto.mono_left ?_ F.tendsto_rad.le_comap
  have hrad : Tendsto F.rad (comap F.rad atTop) atTop := tendsto_comap
  obtain ⟨ε, hε, h⟩ := F.exists_bound
  obtain ⟨C, hC, h0⟩ := W.heat_zero_le
  refine tendsto_integral_filter_of_dominated_convergence
    (fun s => C * (√(s⁻¹) ^ Fintype.card ι * exp (-(ε / s))))
    (Eventually.of_forall fun x => ?_) ?_ ((integral_sqrt_inv hd hε).1.const_mul C) ?_
  · exact (Measurable.indicator (Continuous.measurable (continuous_const.mul
      ((W.continuous_heat x).comp (by fun_prop)))) measurableSet_Ioi).aestronglyMeasurable
  · filter_upwards [hrad.eventually_gt_atTop 0] with x hx
    refine (ae_restrict_iff' measurableSet_Ioi).2 (ae_of_all _ fun s hs => ?_)
    have hs0 : 0 < s := hs
    rw [indicator]
    split_ifs with hsx
    · have ht : 0 < s * F.rad x ^ 2 := by positivity
      have h1 : F.rad x ≤ s * F.rad x ^ 2 := by
        have := mul_le_mul_of_nonneg_right (le_of_lt hsx) (sq_nonneg (F.rad x))
        rwa [show (F.rad x)⁻¹ * F.rad x ^ 2 = F.rad x by field_simp] at this
      have h2 := h _ ht x hx
      rw [max_eq_left h1, show ε * F.rad x ^ 2 / (s * F.rad x ^ 2) = ε / s by field_simp] at h2
      have h3 := h0 _ ht
      have e : F.rad x * √((s * F.rad x ^ 2)⁻¹) = √(s⁻¹) := by
        rw [mul_inv, sqrt_mul (inv_nonneg.2 hs0.le), sqrt_inv (F.rad x ^ 2), sqrt_sq hx.le]
        field_simp
      rw [norm_mul, norm_of_nonneg (by positivity : 0 ≤ F.rad x ^ Fintype.card ι), norm_eq_abs]
      calc _ ≤ F.rad x ^ Fintype.card ι * (exp (-(ε / s)) *
            (C * √((s * F.rad x ^ 2)⁻¹) ^ Fintype.card ι)) :=
            mul_le_mul_of_nonneg_left (h2.trans (mul_le_mul_of_nonneg_left h3 (exp_pos _).le))
              (by positivity)
        _ = C * ((F.rad x * √((s * F.rad x ^ 2)⁻¹)) ^ Fintype.card ι * exp (-(ε / s))) := by
            rw [mul_pow]; ring
        _ = _ := by rw [e]
    · rw [norm_zero]; positivity
  · refine (ae_restrict_iff' measurableSet_Ioi).2 (ae_of_all _ fun s hs => ?_)
    have hs0 : 0 < s := hs
    have h1 := ((W.tendsto_resc hs0).comp hrad).const_mul
      ((2 * π) ^ Fintype.card ι)⁻¹
    rw [mul_zero] at h1
    have h2 : Tendsto (fun x => F.rad x ^ Fintype.card ι * W.heat (s * F.rad x ^ 2) x)
        (comap F.rad atTop)
        (𝓝 (F.gauss s)) := by
      rw [tendsto_iff_norm_sub_tendsto_zero]
      refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ h1
      filter_upwards [hrad.eventually_gt_atTop 0] with x hx
      exact F.abs_sub_gauss_le hs0 x hx
    refine h2.congr' ?_
    filter_upwards [hrad.eventually_gt_atTop s⁻¹] with x hx
    rw [indicator_of_mem]
    exact inv_lt_of_inv_lt₀ hs0 hx

end Frame

end Walk

end LatticeWalk.Decay
