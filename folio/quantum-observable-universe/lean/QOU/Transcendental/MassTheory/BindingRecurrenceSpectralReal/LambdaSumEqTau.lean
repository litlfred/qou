import QOU.Transcendental.MassTheory.BindingRecurrenceSpectralReal.LambdaPlusGtOne

/-!
# `BindingRecurrenceSpectralReal`, step 6 of 7: `lambda_sum_eq_tau`

Split from `QOU.Transcendental.MassTheory.BindingRecurrenceSpectralReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BindingRecurrenceSpectralReal.lean`.

Archimedean step: T1 lambda_sum_eq_tau
-/

namespace QOU.Mass

/-- **Trace identity**: `λ₊ + λ₋ = τ`. -/
theorem lambda_sum_eq_tau (τ : ℝ) : lambdaPlus τ + lambdaMinus τ = τ := by
  rw [lambdaMinus_eq_partner]; ring

end QOU.Mass
