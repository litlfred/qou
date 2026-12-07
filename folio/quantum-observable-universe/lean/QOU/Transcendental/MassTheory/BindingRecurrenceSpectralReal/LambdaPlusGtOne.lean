import QOU.Transcendental.MassTheory.BindingRecurrenceSpectralReal.LambdaProductEqOne

/-!
# `BindingRecurrenceSpectralReal`, step 5 of 7: `lambdaPlus_gt_one`

Split from `QOU.Transcendental.MassTheory.BindingRecurrenceSpectralReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BindingRecurrenceSpectralReal.lean`.

Archimedean step: T3 lambdaPlus_gt_one
-/

namespace QOU.Mass

/-- **Extensive growth**, from `dominantRoot_gt_one`. -/
theorem lambdaPlus_gt_one {τ : ℝ} (hτ : 2 < τ) : 1 < lambdaPlus τ :=
  dominantRoot_gt_one hτ (lambdaPlus_dominant τ)

end QOU.Mass
