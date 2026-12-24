import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import QOU.Transcendental.MassTheory.BlockMeasureBindingFormArchimedean
import QOU.Core.RelativeReebDatum

/-!
# `RelativeReebDatum`, step 1 of 2: `relAngle_eq_zero_of_not_entangled`

Split from `QOU.Transcendental.MassTheory.RelativeReebDatum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `RelativeReebDatum.lean`.

Archimedean step: T1 relAngle_eq_zero_of_not_entangled
-/

namespace QOU.MassTheory.BlockMeasure

open Finset

variable {A₁ A : Type*} [Ring A₁] [Ring A] {Λ₁ Λ : Type*} [Fintype Λ₁] [Fintype Λ]

namespace RelativeReebDatum

variable (B : BranchingData ℝ A₁ A₁ A Λ₁ Λ₁ Λ) [RelativeReebDatum B]

/-- The relative Reeb angle: the arccos of the trace evaluation of the light cone. -/
noncomputable def relAngle (a b : A₁) : ℝ :=
  Real.arccos (B.D.trM (lightCone (B := B) a b))

/-- No shared history ⇒ the relative Reeb angle is `0`. -/
theorem relAngle_eq_zero_of_not_entangled {a b : A₁} (h : ¬ Entangled (B := B) a b) :
    relAngle B a b = 0 := by
  unfold relAngle
  rw [lightCone_of_not_entangled (B := B) a b h, B.D.trM_one, Real.arccos_one]

end RelativeReebDatum
end QOU.MassTheory.BlockMeasure
