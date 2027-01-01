import QOU.Transcendental.MassTheory.FiveTwoVolume.PhaseDefs
import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.HasDerivAtCLiTwo

/-!
# The derivative of the phase

Archimedean step: T3 hasDerivAt_phase
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex

/-- `Ψ' τ = πi (1 - 2τ) + 3 log (1 - e^{2πiτ})` for `Im τ > 0`. -/
theorem hasDerivAt_phase {τ : ℂ} (h : 0 < τ.im) :
    HasDerivAt phase (Real.pi * I * (1 - 2 * τ) + 3 * log (1 - cexp (2 * Real.pi * I * τ))) τ := by
  have hq : cexp (2 * Real.pi * I * τ) ≠ 0 := exp_ne_zero _
  have hn : ‖cexp (2 * Real.pi * I * τ)‖ < 1 := by
    rw [norm_exp, Real.exp_lt_one_iff]
    have : (2 * Real.pi * I * τ).re = -(2 * Real.pi * τ.im) := by
      rw [show 2 * Real.pi * I * τ = ((2 * Real.pi : ℝ) : ℂ) * (I * τ) by push_cast; ring, re_ofReal_mul]; simp
    rw [this, neg_lt_zero]; positivity
  have dQ : HasDerivAt (fun τ => cexp (2 * Real.pi * I * τ)) (cexp (2 * Real.pi * I * τ) * (2 * Real.pi * I)) τ := by
    simpa using ((hasDerivAt_id τ).const_mul (2 * Real.pi * I)).cexp
  have d1 := (MathlibExt.FigureEightGrowth.hasDerivAt_cLiTwo hq hn).comp τ dQ
  have d2 := (((hasDerivAt_id τ).const_mul (Real.pi * I)).sub (((hasDerivAt_id τ).pow 2).const_mul (Real.pi * I))).sub (d1.const_mul (3 / (2 * Real.pi * I)))
  refine d2.congr_deriv ?_
  have := two_pi_I_ne_zero
  have h3 : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_pos.ne'
  simp only [id]
  field_simp
  push_cast; ring

end QOU.Mass.FiveTwoVolume
