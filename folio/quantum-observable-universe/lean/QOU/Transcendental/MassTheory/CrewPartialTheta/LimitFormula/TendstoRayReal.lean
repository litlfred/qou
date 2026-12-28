import QOU.Transcendental.MassTheory.CrewPartialTheta.DualSeries

/-!
# Resurgence of partial theta series: the limit formula at a rational point: `tendsto_ray_real`

A step of `LimitFormula`.

Archimedean step: T2 tendsto_ray_real
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The integral along the vertical ray is continuous at a real point other than `0`. -/
theorem tendsto_ray_real {G : ℂ → ℂ} (hG : RayDecay G) (a : ℝ) {q r : ℝ} (hq : 0 ≤ q) (hr : r ≠ 0) :
    Tendsto (ray G a (-q) (π / 2)) (𝓝 (r : ℂ)) (𝓝 (ray G a (-q) (π / 2) r)) := by
  have hπ := Real.pi_pos
  have hs : 0 < Real.sin (π / 2) := by rw [Real.sin_pi_div_two]; norm_num
  have hi : Integrable fun y : ℝ => intg G a 0 0 (y + (π / 2 : ℝ) * I) := by
    have h2 := integrable_intg hG a 0 hs (w := -exp ((π / 2 : ℝ) * I))
      (by rw [neg_mul, neg_neg, ← exp_add, add_neg_cancel, exp_zero]; exact one_mem_slitPlane)
    simpa [intg] using h2
  have hrn : 0 < ‖(r : ℂ)‖ := by simpa using hr
  -- near `r` the direction stays away from the vertical one
  have hnear : ∀ᶠ w : ℂ in 𝓝 (r : ℂ), w ≠ 0 ∧ 1 / 2 ≤ |Real.sin (w.arg - π / 2)| := by
    have h1 : Tendsto (fun w : ℂ => |w.re| / ‖w‖) (𝓝 (r : ℂ)) (𝓝 (|(r : ℂ).re| / ‖(r : ℂ)‖)) :=
      ((continuous_abs.comp continuous_re).tendsto _).div (continuous_norm.tendsto _) hrn.ne'
    have h2 : |(r : ℂ).re| / ‖(r : ℂ)‖ = 1 := by
      rw [ofReal_re, Complex.norm_real, Real.norm_eq_abs, div_self (abs_ne_zero.2 hr)]
    rw [h2] at h1
    have h0 : ∀ᶠ w : ℂ in 𝓝 (r : ℂ), w ≠ 0 :=
      isOpen_ne.mem_nhds (show (r : ℂ) ≠ 0 by exact_mod_cast hr)
    filter_upwards [h1.eventually (le_mem_nhds (show (1 / 2 : ℝ) < 1 by norm_num)), h0] with w h3 h4
    refine ⟨h4, ?_⟩
    rw [Real.sin_sub_pi_div_two, abs_neg, cos_arg h4, abs_div, abs_norm]
    exact h3
  refine tendsto_integral_filter_of_dominated_convergence
    (fun y => ‖intg G a 0 0 (y + (π / 2 : ℝ) * I)‖ * (1 / 2) ^ (-q)) ?_ ?_ (hi.norm.mul_const _) ?_
  · refine hnear.mono fun w hw => ?_
    refine (continuous_intg hG a _ hs (neg_factor_mem hw.1 fun h => ?_)).aestronglyMeasurable
    have := hw.2
    rw [h, abs_zero] at this; linarith
  · refine hnear.mono fun w hw => .of_forall fun y => ?_
    simp only [intg, zero_mul, sub_zero, one_cpow, mul_one]
    rw [norm_mul]
    gcongr
    refine norm_cpow_neg_le (by norm_num) (hw.2.trans ?_) hq
    rw [factor_ray]; exact sin_le_norm _
  · refine .of_forall fun y => ?_
    have h3 : (1 - (r : ℂ) * exp (-(y + (π / 2 : ℝ) * I))) ∈ slitPlane := by
      left
      have : (r : ℂ) * exp (-(y + (π / 2 : ℝ) * I)) = ((-(r * Real.exp (-y)) : ℝ) : ℂ) * I := by
        rw [neg_add, exp_add, show -(((π / 2 : ℝ) : ℂ) * I) = -(π / 2 * I) by push_cast; ring,
          exp_neg (π / 2 * I), exp_pi_div_two_mul_I, inv_I]
        push_cast; ring
      rw [this, sub_re, one_re, re_ofReal_mul, I_re, mul_zero]; norm_num
    exact (continuousAt_const.mul (ContinuousAt.cpow
      (f := fun w : ℂ => 1 - w * exp (-(y + (π / 2 : ℝ) * I)))
        (by fun_prop) continuousAt_const h3)).tendsto

end MathlibExt.PartialTheta
