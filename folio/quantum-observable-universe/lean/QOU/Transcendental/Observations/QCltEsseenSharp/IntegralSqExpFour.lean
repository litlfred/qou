import QOU.Transcendental.Observations.QCltEsseenSharp.IntegralDltMulExp

/-! Chain step of `QOU.Transcendental.Observations.QCltEsseenSharp`: `integral_sq_exp_four`. Statement and proof unchanged. -/

namespace QOU.Observations.QCltEsseenSharp
open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltEsseenSharpKernel QOU.Observations.QCltEsseenSharpFourier
variable {T : ℝ}
section Fourier
open QOU.Observations.QCltEsseenSmoothing
variable {ν : Measure ℝ}

theorem integral_sq_exp_four : ∫ t : ℝ, t ^ 2 * Real.exp (-t ^ 2 / 4) = 4 * √π := by
  have h := integral_sq_mul_exp (s := 2) (by norm_num)
  have e : ((2 : NNReal) : ℝ) = 2 := by norm_num
  rw [e, show (2 : ℝ) * 2 = 4 by norm_num, show 2 * π * 2 = 2 ^ 2 * π by ring,
    Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)] at h
  rw [h]; ring

end Fourier
end QOU.Observations.QCltEsseenSharp
