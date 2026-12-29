import Mathlib.Analysis.Calculus.ContDiff.Operations
import QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra.CoordMaps

/-!
# The action of one factor is smooth in the linear map

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.contDiffAt_one`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology

/-- The coordinates of the action of one factor are smooth near the identity. -/
theorem contDiffAt_one :
    ContDiffAt ℝ 1 qPt 1 ∧ ∀ w : V3, ContDiffAt ℝ 1 (fun A => qDiff A w) 1 := by
  have ev0 (x : Quat) : ContDiffAt ℝ 1 (fun A : EndQ => (A x).1) 1 :=
    ((ContinuousLinearMap.fst ℝ ℝ V3).comp
      (ContinuousLinearMap.apply ℝ Quat x)).contDiff.contDiffAt
  have evt (x : Quat) : ContDiffAt ℝ 1 (fun A : EndQ => (A x).2) 1 :=
    ((ContinuousLinearMap.snd ℝ ℝ V3).comp
      (ContinuousLinearMap.apply ℝ Quat x)).contDiff.contDiffAt
  have inv : ContDiffAt ℝ 1 (fun A : EndQ => (A (1, 0)).1⁻¹) 1 := (ev0 (1, 0)).inv (by
    change (1 : ℝ) ≠ 0
    exact one_ne_zero)
  exact ⟨inv.smul (evt (1, 0)),
    fun w => inv.smul ((evt (0, w)).sub (((ev0 (0, w)).mul inv).smul (evt (1, 0))))⟩

end QOU.Eightfold.ButruilleNK.SU2
