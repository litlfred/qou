import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Tactic
import HeckeTemperleyLieb.KZLevelFromHeckeNormalisation

/-!
# `TwistedPeriodEigenvalueRatio`, step 1 of 6: `norm_exp_two_pi_I_mul`

Split from `QOU.Transcendental.MassTheory.TwistedPeriodEigenvalueRatio` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TwistedPeriodEigenvalueRatio.lean`.

Archimedean step: T1 norm_exp_two_pi_I_mul
-/

namespace QOU.Mass.TwistedPeriodEigenvalueRatio

open Complex Real

/-- `‖e^{2πiμ}‖ = e^{−2π·Im μ}`. -/
theorem norm_exp_two_pi_I_mul (μ : ℂ) :
    ‖Complex.exp (2 * π * I * μ)‖ = Real.exp (-(2 * π * μ.im)) := by
  rw [Complex.norm_exp]
  congr 1
  simp [mul_comm, mul_left_comm]

end QOU.Mass.TwistedPeriodEigenvalueRatio
