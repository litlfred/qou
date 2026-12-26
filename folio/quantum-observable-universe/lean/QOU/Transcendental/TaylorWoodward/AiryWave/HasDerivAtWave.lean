/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Integral.Gamma
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import MathlibExt.CubicBound

set_option autoImplicit false

/-!
# The integrand of the Airy integral

`exp (i (t^3 / 3 + z t))` and its decay along the rays where `i b^3` has negative real part.
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

/-- the integrand of the Airy integral -/
def wave (z : ℝ) (t : ℂ) : ℂ := exp (I * (t ^ 3 / 3 + z * t))

theorem hasDerivAt_wave (z : ℝ) (t : ℂ) : HasDerivAt (wave z) (I * (t ^ 2 + z) * wave z t) t := by
  have h : HasDerivAt (fun t : ℂ => I * (t ^ 3 / 3 + z * t)) (I * (t ^ 2 + z)) t := by
    have := (((hasDerivAt_pow 3 t).div_const 3).add ((hasDerivAt_id t).const_mul (z : ℂ))).const_mul I
    refine this.congr_deriv ?_
    push_cast; ring
  exact h.cexp.congr_deriv (by rw [wave]; ring)

end

end QOU.TaylorWoodward.AiryIntegral
