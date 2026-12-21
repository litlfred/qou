import QOU.Transcendental.MathlibExt.BorelLaplace.IntegralNormBorelIntegrand
import QOU.Transcendental.MathlibExt.BorelResummation
import QOU.Transcendental.MathlibExt.BorelResummation.AbsBorelTransformValueLeOfGevrey1
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# `BorelLaplace`, step 5 of 7: `lintegral_enorm_borelIntegrand`

Split from `QOU.Transcendental.MathlibExt.BorelLaplace` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 lintegral_enorm_borelIntegrand
-/

namespace Borel
open scoped Nat
open MeasureTheory Set
open scoped ENNReal

/-- `∫⁻₀^∞ ‖e^{−t}(borelCoeff a n)(z t)ⁿ‖ₑ dt = ENNReal.ofReal (|aₙ| |z|ⁿ)`. -/
theorem lintegral_enorm_borelIntegrand (a : ℕ → ℝ) (z : ℝ) (n : ℕ) :
    ∫⁻ t in Ioi (0 : ℝ), ‖Real.exp (-t) * (borelCoeff a n * (z * t) ^ n)‖ₑ
      = ENNReal.ofReal (|a n| * |z| ^ n) := by
  rw [← ofReal_integral_norm_eq_lintegral_enorm (integrableOn_borelIntegrand a z n),
    integral_norm_borelIntegrand]
end Borel
