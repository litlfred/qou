import Mathlib.Analysis.Calculus.Deriv.Prod
import QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra.CoordMaps

/-!
# The derivatives of the action at the identity

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.line_coord`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology

/-- The derivatives of the action of one factor at the identity. -/
theorem line_one (a : EndQ) :
    HasDerivAt (fun t : ℝ => qPt (1 + t • a)) (a (1, 0)).2 0 ∧ ∀ w : V3,
      HasDerivAt (fun t : ℝ => qDiff (1 + t • a) w) ((a (0, w)).2 - (a (1, 0)).1 • w) 0 := by
  have ev (x : Quat) : HasDerivAt (fun t : ℝ => (1 + t • a : EndQ) x) (a x) 0 := by
    have h2 := ((hasDerivAt_id (0 : ℝ)).smul_const (a x)).const_add x
    rw [one_smul] at h2
    exact h2
  have ev0 (x : Quat) : HasDerivAt (fun t : ℝ => ((1 + t • a : EndQ) x).1) (a x).1 0 :=
    (ContinuousLinearMap.fst ℝ ℝ V3).hasFDerivAt.comp_hasDerivAt (0 : ℝ) (ev x)
  have evt (x : Quat) : HasDerivAt (fun t : ℝ => ((1 + t • a : EndQ) x).2) (a x).2 0 :=
    (ContinuousLinearMap.snd ℝ ℝ V3).hasFDerivAt.comp_hasDerivAt (0 : ℝ) (ev x)
  have at0 (x : Quat) : (1 + (0 : ℝ) • a : EndQ) x = x := by
    change x + (0 : ℝ) • a x = x
    rw [zero_smul, add_zero]
  have inv : HasDerivAt (fun t : ℝ => ((1 + t • a : EndQ) (1, 0)).1⁻¹) (-(a (1, 0)).1) 0 := by
    refine ((ev0 (1, 0)).inv (by rw [at0]; exact one_ne_zero)).congr_deriv ?_
    rw [at0]; simp
  refine ⟨?_, fun w => ?_⟩
  · refine (inv.smul (evt (1, 0))).congr_deriv ?_
    rw [at0]; simp
  · refine (inv.smul ((evt (0, w)).sub
      (((ev0 (0, w)).mul inv).smul (evt (1, 0))))).congr_deriv ?_
    simp only [Pi.sub_apply, Pi.mul_apply, Pi.smul_apply', at0]
    simp
    abel

/-- **The derivatives of the action at the identity.** -/
theorem line_coord (a : EndQQ) :
    HasDerivAt (fun t : ℝ => mvPt (1 + t • a)) ((a.1 (1, 0)).2, (a.2 (1, 0)).2) 0 ∧
    ∀ w : V3 × V3, HasDerivAt (fun t : ℝ => mvDiff (1 + t • a) w)
      ((a.1 (0, w.1)).2 - (a.1 (1, 0)).1 • w.1, (a.2 (0, w.2)).2 - (a.2 (1, 0)).1 • w.2) 0 :=
  ⟨(line_one a.1).1.prodMk (line_one a.2).1,
    fun w => ((line_one a.1).2 w.1).prodMk ((line_one a.2).2 w.2)⟩

end QOU.Eightfold.ButruilleNK.SU2
