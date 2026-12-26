import QOU.Core.YoungBoundaryExcess
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# The integral of `1 / (x - z)` over an interval

For `z` off the real axis, `x - z` stays in one half plane and has a logarithm there, so `exp ∫_a^b dx / (x - z) = (b - z) / (a - z)`.

Archimedean step: T1 exp_integral_inv_sub

-- Ref: [biane2001] eq. (1.1) (arXiv math/0006111v2)
-/

set_option autoImplicit false

namespace QOU.Observations.BianeConcentration

/-- `exp ∫_a^b dx / (x - z) = (b - z) / (a - z)` for `z` off the real axis. -/
theorem exp_integral_inv_sub {z : ℂ} (hz : z.im ≠ 0) (a b : ℝ) :
    Complex.exp (∫ x in a..b, ((x : ℂ) - z)⁻¹) = ((b : ℂ) - z) / ((a : ℂ) - z) := by
  have h : ∫ x in a..b, ((x : ℂ) - z)⁻¹ = Complex.log ((b : ℂ) - z) - Complex.log ((a : ℂ) - z) := by
    refine intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun x : ℝ => Complex.log ((x : ℂ) - z)) (fun x _ => ?_)
      (((Complex.continuous_ofReal.sub continuous_const).inv₀ (ofReal_sub_ne_zero hz)).intervalIntegrable _ _)
    have h1 : HasDerivAt (fun x : ℝ => (x : ℂ) - z) 1 x := (Complex.ofRealCLM.hasDerivAt (x := x)).sub_const z
    simpa using h1.clog_real (Or.inr (by simpa using hz))
  rw [h, Complex.exp_sub, Complex.exp_log (ofReal_sub_ne_zero hz b), Complex.exp_log (ofReal_sub_ne_zero hz a)]

end QOU.Observations.BianeConcentration
