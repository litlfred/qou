import QOU.Transcendental.MassTheory.BindingRecurrenceSpectralReal.LambdaMinusEqPartner

/-!
# `BindingRecurrenceSpectralReal`, step 4 of 7: `lambda_product_eq_one`

Split from `QOU.Transcendental.MassTheory.BindingRecurrenceSpectralReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BindingRecurrenceSpectralReal.lean`.

Archimedean step: T3 lambda_product_eq_one
-/

namespace QOU.Mass

/-- **det = 1**: `λ₊ · λ₋ = 1`, from `root_mul_partner_eq_one`. -/
theorem lambda_product_eq_one {τ : ℝ} (hτ : 2 < τ) :
    lambdaPlus τ * lambdaMinus τ = 1 := by
  rw [lambdaMinus_eq_partner]; exact root_mul_partner_eq_one (lambdaPlus_isRoot hτ)

end QOU.Mass
