import QOU.Transcendental.BraidKnotOctonion.ButruilleS6Algebra.CoordMaps
import Mathlib.Analysis.Calculus.ContDiff.Operations

/-!
# The action of `G₂` near the base point is smooth in the linear map

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleS6Algebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.contDiffAt_coord`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology
open Filter MathlibExt.CrossSeven

/-- **The coordinates of the action are smooth near the identity.** -/
theorem contDiffAt_coord :
    ContDiffAt ℝ 1 mvPt 1 ∧ ∀ w : E6, ContDiffAt ℝ 1 (fun A => mvDiff A w) 1 := by
  have ev0 (x : V7 ℝ) : ContDiffAt ℝ 1 (fun A : End7 => A x 0) 1 :=
    ((ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 7 => ℝ) 0).comp
      (ContinuousLinearMap.apply ℝ (V7 ℝ) x)).contDiff.contDiffAt
  have evt (x : V7 ℝ) : ContDiffAt ℝ 1 (fun A : End7 => tl (A x)) 1 :=
    ((LinearMap.toContinuousLinearMap tl).comp
      (ContinuousLinearMap.apply ℝ (V7 ℝ) x)).contDiff.contDiffAt
  have inv : ContDiffAt ℝ 1 (fun A : End7 => (A e1 0)⁻¹) 1 := (ev0 e1).inv (by
    change e1 0 ≠ 0
    simp [e1])
  exact ⟨inv.smul (evt e1),
    fun w => inv.smul ((evt (ins w)).sub (((ev0 (ins w)).mul inv).smul (evt e1)))⟩

end QOU.Eightfold.ButruilleNK.S6
