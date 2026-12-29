import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PathLift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnResidue
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.CurveResidue.ContinuousFormHPath

/-!
# `formH_mul_left`

The form does not change under a constant element on the left.

Archimedean step: T1 formH_mul_left
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set MeasureTheory Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- The form does not change under a constant element on the left. -/
theorem formH_mul_left (γ : SL2C) {F : ℝ → SL2C} (hF : ∀ i j, ContDiff ℝ 2 fun x => F x i j) (x : ℝ) :
    formH (γ * F x) (pathDeriv (fun x => γ * F x) x) = formH (F x) (pathDeriv F x) := by
  have h1 : ∀ i j, pathDeriv (fun x => γ * F x) x i j = γ i 0 * pathDeriv F x 0 j + γ i 1 * pathDeriv F x 1 j := fun i j =>
    ((((hasDerivAt_path hF 0 j x).const_mul (γ i 0)).add ((hasDerivAt_path hF 1 j x).const_mul (γ i 1))).congr_of_eventuallyEq
      (Eventually.of_forall fun y => mul_entry _ _ _ _)).deriv
  simp only [formH, h1, mul_entry]
  linear_combination (F x 1 1 * pathDeriv F x 0 0 - F x 0 1 * pathDeriv F x 1 0) * sl_det γ

end QOU.HyperbolicVolume.Neumann
