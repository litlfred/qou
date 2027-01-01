import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorAlgebra.CoordMaps
import Mathlib.Analysis.Calculus.ContDiff.Operations

/-!
# The action of `Sp(2)` near the base point is smooth in the linear map

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorAlgebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.contDiffAt_coord`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion ContDiff Topology
open Filter MathlibExt.TwistorFrame
open MathlibExt.FlagFrame (funext3)
open Flag (C3)

/-- **The coordinates of the action are smooth near the identity.** -/
theorem contDiffAt_coord :
    ContDiffAt ℝ 1 mvPt 1 ∧ ∀ w : C3, ContDiffAt ℝ 1 (fun A => mvDiff A w) 1 := by
  have ev (x : C4) (i : Fin 4) : ContDiffAt ℝ 1 (fun A : End4 => A x i) 1 :=
    (((ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Fin 4 => ℂ) i).comp
      (ContinuousLinearMap.apply ℂ C4 x)).restrictScalars ℝ).contDiff.contDiffAt
  have inv : ContDiffAt ℝ 1 (fun A : End4 => (A e0 0)⁻¹) 1 := (ev e0 0).inv (by
    change (e0 : C4) 0 ≠ 0
    exact one_ne_zero)
  have pt (i : Fin 4) := inv.mul (ev e0 i)
  have df (w : C3) (i : Fin 4) := inv.mul ((ev (dZ w) i).sub ((pt i).mul (ev (dZ w) 0)))
  refine ⟨contDiffAt_pi.mpr fun i => ?_, fun w => contDiffAt_pi.mpr fun i => ?_⟩
  · fin_cases i
    exacts [pt 1, pt 2, pt 3]
  · fin_cases i
    exacts [df w 1, df w 2, df w 3]

end QOU.Eightfold.ButruilleNK.Twistor
