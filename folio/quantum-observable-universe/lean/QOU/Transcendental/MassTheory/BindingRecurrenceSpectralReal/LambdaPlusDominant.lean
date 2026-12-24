import QOU.Transcendental.MassTheory.BindingRecurrenceSpectralReal.LambdaPlusIsRoot

/-!
# `BindingRecurrenceSpectralReal`, step 2 of 7: `lambdaPlus_dominant`

Split from `QOU.Transcendental.MassTheory.BindingRecurrenceSpectralReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BindingRecurrenceSpectralReal.lean`.

Archimedean step: T3 lambdaPlus_dominant
-/

namespace QOU.Mass

/-- `λ₊` is the dominant root: `τ ≤ 2λ₊`. -/
theorem lambdaPlus_dominant (τ : ℝ) : τ ≤ 2 * lambdaPlus τ := by
  unfold lambdaPlus; linarith [Real.sqrt_nonneg (τ ^ 2 - 4)]

end QOU.Mass
