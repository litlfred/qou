import QOU.Transcendental.Nuclear.FiveTwoEnvelopeAssembly
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeSum
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeSum.EnvelopeValue
import QOU.Transcendental.MassTheory.BranchIntegerPinning
import QOU.Transcendental.MathlibExt.ConstantOffOnePoint
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.FDeriv.RestrictScalars

/-!
# `FiveTwoEnvelopeAssembly`, step 2 of 5: `exp_logSumA_sub_log_eq_one`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exp_logSumA_sub_log_eq_one
-/


namespace QOU.QBeta.FiveTwoDeformedSaddle

open Complex Set


/-! ### 2. The branch pinning, with the `exp` inputs discharged -/

/-- `exp(Σⱼ log(1 − x·yⱼ) − log x) = 1`, from the Vieta product. This is the
`hexp` hypothesis of `eq_zero_of_continuousOn_of_exp_eq_one`, discharged. -/
theorem exp_logSumA_sub_log_eq_one {x y₁ y₂ y₃ : ℂ} (hx : x ≠ 0)
    (hb₁ : (1 : ℂ) - x * y₁ ≠ 0) (hb₂ : (1 : ℂ) - x * y₂ ≠ 0) (hb₃ : (1 : ℂ) - x * y₃ ≠ 0)
    (h₁ : x * (y₁ + y₂ + y₃) = x ^ 2 + 1)
    (h₂ : x * (y₁ * y₂ + y₁ * y₃ + y₂ * y₃) = x ^ 2 + x + 1)
    (h₃ : y₁ * y₂ * y₃ = 1) :
    Complex.exp ((Complex.log (1 - x * y₁) + Complex.log (1 - x * y₂)
      + Complex.log (1 - x * y₃)) - Complex.log x) = 1 := by
  rw [Complex.exp_sub, exp_sum_log_one_sub_x_mul hb₁ hb₂ hb₃ h₁ h₂ h₃, Complex.exp_log hx]
  exact div_self hx


end QOU.QBeta.FiveTwoDeformedSaddle
