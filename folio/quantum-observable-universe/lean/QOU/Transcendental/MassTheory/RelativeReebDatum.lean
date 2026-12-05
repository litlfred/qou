import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import QOU.Transcendental.MassTheory.BlockMeasureBindingFormArchimedean
import QOU.Core.RelativeReebDatum

/-!
# RelativeReebDatum: the archimedean step

The algebraic part of this module lives in `QOU.Core.RelativeReebDatum` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `relAngle_eq_zero_of_not_entangled` (kept with it, because their statements or proofs are analytic or use it: `relAngle`, `bindingForm_compose_eq_zero_of_not_entangled`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 relAngle_eq_zero_of_not_entangled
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

/-- No shared history ⇒ the log-binding of the composite against the free product
vanishes. -/
theorem bindingForm_compose_eq_zero_of_not_entangled (α : ℝ) {a b : A₁}
    (h : ¬ Entangled (B := B) a b) (hfree : B.D.trM (B.tensor a b) ≠ 0) :
    B.D.bindingForm α (compose (B := B) a b) (B.tensor a b) = 0 := by
  unfold FrobeniusPairingData.bindingForm
  rw [compose_eq_tensor_of_not_entangled B h, div_self hfree, Real.log_one, mul_zero]

end RelativeReebDatum

end QOU.MassTheory.BlockMeasure
