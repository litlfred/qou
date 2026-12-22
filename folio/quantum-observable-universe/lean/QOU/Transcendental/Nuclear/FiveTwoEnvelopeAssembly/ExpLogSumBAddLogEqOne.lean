import QOU.Transcendental.Nuclear.FiveTwoEnvelopeAssembly.ExpLogSumASubLogEqOne
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeSum
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeSum.EnvelopeValue
import QOU.Transcendental.MassTheory.BranchIntegerPinning
import QOU.Transcendental.MathlibExt.ConstantOffOnePoint
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.FDeriv.RestrictScalars

/-!
# `FiveTwoEnvelopeAssembly`, step 3 of 5: `exp_logSumB_add_log_eq_one`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exp_logSumB_add_log_eq_one
-/


namespace QOU.QBeta.FiveTwoDeformedSaddle

open Complex Set


/-- `exp(Σⱼ log(1 − yⱼ/x) + log x) = 1`, from the other Vieta product. -/
theorem exp_logSumB_add_log_eq_one {x y₁ y₂ y₃ : ℂ} (hx : x ≠ 0)
    (hc₁ : (1 : ℂ) - y₁ / x ≠ 0) (hc₂ : (1 : ℂ) - y₂ / x ≠ 0) (hc₃ : (1 : ℂ) - y₃ / x ≠ 0)
    (h₁ : x * (y₁ + y₂ + y₃) = x ^ 2 + 1)
    (h₂ : x * (y₁ * y₂ + y₁ * y₃ + y₂ * y₃) = x ^ 2 + x + 1)
    (h₃ : y₁ * y₂ * y₃ = 1) :
    Complex.exp ((Complex.log (1 - y₁ / x) + Complex.log (1 - y₂ / x)
      + Complex.log (1 - y₃ / x)) + Complex.log x) = 1 := by
  rw [Complex.exp_add, exp_sum_log_one_sub_div hx hc₁ hc₂ hc₃ h₁ h₂ h₃, Complex.exp_log hx]
  exact inv_mul_cancel₀ hx


end QOU.QBeta.FiveTwoDeformedSaddle
