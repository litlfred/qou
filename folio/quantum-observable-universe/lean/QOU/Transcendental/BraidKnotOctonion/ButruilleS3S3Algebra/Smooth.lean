import Mathlib.Analysis.Calculus.ContDiff.Operations
import QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra.CoordMaps

/-!
# The action near the base point is smooth in the linear map

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.contDiffAt_coord`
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

/-- **The coordinates of the action are smooth near the identity.** The identity fixes the base
point and its tangent vectors. -/
theorem contDiffAt_coord : (ContDiffAt ℝ 1 mvPt 1 ∧ mvPt 1 = 0) ∧
    ∀ w : V3 × V3, ContDiffAt ℝ 1 (fun A => mvDiff A w) 1 ∧ mvDiff 1 w = w := by
  have f : ContDiffAt ℝ 1 (fun A : EndQQ => A.1) 1 := contDiffAt_fst
  have s : ContDiffAt ℝ 1 (fun A : EndQQ => A.2) 1 := contDiffAt_snd
  have h1 : qPt 1 = 0 := by
    change (1 : ℝ)⁻¹ • (0 : V3) = 0
    rw [smul_zero]
  have h2 (w : V3) : qDiff 1 w = w := by
    change (1 : ℝ)⁻¹ • (w - ((0 : ℝ) * (1 : ℝ)⁻¹) • (0 : V3)) = w
    simp
  exact ⟨⟨(contDiffAt_one.1.comp (1 : EndQQ) f).prodMk (contDiffAt_one.1.comp (1 : EndQQ) s),
    Prod.ext h1 h1⟩, fun w => ⟨((contDiffAt_one.2 w.1).comp (1 : EndQQ) f).prodMk
      ((contDiffAt_one.2 w.2).comp (1 : EndQQ) s), Prod.ext (h2 w.1) (h2 w.2)⟩⟩

end QOU.Eightfold.ButruilleNK.SU2
