import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAlgebra.CoordMaps
import Mathlib.Analysis.Calculus.ContDiff.Operations

/-!
# The action of `SU(3)` near the base point is smooth in the linear map

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAlgebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.contDiffAt_coord`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology
open Filter MathlibExt.FlagFrame

/-- **The coordinates of the action are smooth near the identity.** -/
theorem contDiffAt_coord :
    ContDiffAt ℝ 1 mvPt 1 ∧ ∀ w : C3, ContDiffAt ℝ 1 (fun A => mvDiff A w) 1 := by
  have ev (x : C3) (i : Fin 3) : ContDiffAt ℝ 1 (fun A : End3 => A x i) 1 :=
    (((ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Fin 3 => ℂ) i).comp
      (ContinuousLinearMap.apply ℂ C3 x)).restrictScalars ℝ).contDiff.contDiffAt
  have ev' (x : C3) (i : Fin 3) : ContDiffAt ℝ 1 (fun A : End3 => conj3 A x i) 1 :=
    Complex.conjCLE.contDiff.contDiffAt.comp (1 : End3) (ev (star x) i)
  have inv : ContDiffAt ℝ 1 (fun A : End3 => (A b0 0)⁻¹) 1 := (ev b0 0).inv (by
    change (b0 : C3) 0 ≠ 0
    exact one_ne_zero)
  have inv' : ContDiffAt ℝ 1 (fun A : End3 => (conj3 A b2 2)⁻¹) 1 := (ev' b2 2).inv (by
    change star (star (b2 : C3)) 2 ≠ 0
    rw [star_star]
    exact one_ne_zero)
  have pt (i : Fin 3) := inv.mul (ev b0 i)
  have pt' := (inv'.mul (ev' b2 1)).neg
  have df (w : C3) (i : Fin 3) := inv.mul ((ev (dP w) i).sub ((pt i).mul (ev (dP w) 0)))
  have df' (w : C3) := (inv'.mul ((ev' (dQ 0 w) 1).add (pt'.mul (ev' (dQ 0 w) 2)))).neg
  refine ⟨contDiffAt_pi.mpr fun i => ?_, fun w => contDiffAt_pi.mpr fun i => ?_⟩
  · simp only [mvPt, act, ptQ_zero, ptP_zero]
    fin_cases i
    exacts [pt 1, pt 2, pt']
  · change ContDiffAt ℝ 1 (fun A => dact _ _ _ _ 0 w i) 1
    simp only [dact, act, ptQ_zero, ptP_zero]
    fin_cases i
    exacts [df w 1, df w 2, df' w]

end QOU.Eightfold.ButruilleNK.Flag
