import QOU.Transcendental.MassTheory.BindingRecurrenceSpectralReal.LambdaPlusDominant

/-!
# `BindingRecurrenceSpectralReal`, step 3 of 7: `lambdaMinus_eq_partner`

Split from `QOU.Transcendental.MassTheory.BindingRecurrenceSpectralReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BindingRecurrenceSpectralReal.lean`.

Archimedean step: T1 lambdaMinus_eq_partner
-/

namespace QOU.Mass

/-- `λ₋ = τ − λ₊`, the partner root. -/
theorem lambdaMinus_eq_partner (τ : ℝ) : lambdaMinus τ = τ - lambdaPlus τ := by
  unfold lambdaMinus lambdaPlus; ring

end QOU.Mass
