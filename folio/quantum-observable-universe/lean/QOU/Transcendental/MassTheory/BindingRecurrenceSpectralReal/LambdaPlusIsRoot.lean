import Mathlib.Analysis.SpecialFunctions.Sqrt
import QOU.MassTheory.BindingRecurrenceSpectral
import QOU.MassTheory.BindingTauAnchorClosure

/-!
# `BindingRecurrenceSpectralReal`, step 1 of 7: `lambdaPlus_isRoot`

Split from `QOU.Transcendental.MassTheory.BindingRecurrenceSpectralReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BindingRecurrenceSpectralReal.lean`.

Archimedean step: T3 lambdaPlus_isRoot
-/

namespace QOU.Mass

/-- Dominant root of the depth-2 binding kernel `x² − τx + 1`. -/
noncomputable def lambdaPlus (τ : ℝ) : ℝ := (τ + Real.sqrt (τ ^ 2 - 4)) / 2

/-- Sub-dominant root of the depth-2 binding kernel `x² − τx + 1`. -/
noncomputable def lambdaMinus (τ : ℝ) : ℝ := (τ - Real.sqrt (τ ^ 2 - 4)) / 2

/-- `λ₊` is a root of the characteristic polynomial `x² − τx + 1`. -/
theorem lambdaPlus_isRoot {τ : ℝ} (hτ : 2 < τ) :
    (lambdaPlus τ) ^ 2 - τ * lambdaPlus τ + 1 = 0 := by
  unfold lambdaPlus
  have hs : Real.sqrt (τ ^ 2 - 4) ^ 2 = τ ^ 2 - 4 := Real.sq_sqrt (by nlinarith)
  linear_combination hs / 4

end QOU.Mass
