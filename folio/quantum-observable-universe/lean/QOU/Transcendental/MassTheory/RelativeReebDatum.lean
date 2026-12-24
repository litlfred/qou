import QOU.Transcendental.MassTheory.RelativeReebDatum.RelAngleEqZeroOfNotEntangled

/-!
# RelativeReebDatum: the archimedean step

The algebraic part of this module lives in `QOU.Core.RelativeReebDatum` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `relAngle_eq_zero_of_not_entangled` (kept with it, because their statements or proofs are analytic or use it: `relAngle`, `bindingForm_compose_eq_zero_of_not_entangled`). Every declaration whose statement and proof are algebraic lives in Core.

The earlier steps of this file are a chain of modules under `RelativeReebDatum/`, one
archimedean step each (issue #12834).

Archimedean step: T1 bindingForm_compose_eq_zero_of_not_entangled
-/

namespace QOU.MassTheory.BlockMeasure
open Finset
variable {A₁ A : Type*} [Ring A₁] [Ring A] {Λ₁ Λ : Type*} [Fintype Λ₁] [Fintype Λ]
namespace RelativeReebDatum
variable (B : BranchingData ℝ A₁ A₁ A Λ₁ Λ₁ Λ) [RelativeReebDatum B]

/-- No shared history ⇒ the log-binding of the composite against the free product
vanishes. -/
theorem bindingForm_compose_eq_zero_of_not_entangled (α : ℝ) {a b : A₁}
    (h : ¬ Entangled (B := B) a b) (hfree : B.D.trM (B.tensor a b) ≠ 0) :
    B.D.bindingForm α (compose (B := B) a b) (B.tensor a b) = 0 := by
  unfold FrobeniusPairingData.bindingForm
  rw [compose_eq_tensor_of_not_entangled B h, div_self hfree, Real.log_one, mul_zero]

end RelativeReebDatum

end QOU.MassTheory.BlockMeasure
