import Mathlib.Analysis.Calculus.Deriv.Prod
import QOU.Transcendental.BraidKnotOctonion.ButruilleS6Algebra.CoordMaps

/-!
# The derivatives of the action of `G₂` at the identity

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleS6Algebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.line_coord`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology
open Filter MathlibExt.CrossSeven

/-- **The derivatives of the action at the identity.** -/
theorem line_coord (a : End7) :
    HasDerivAt (fun t : ℝ => mvPt (1 + t • a)) (tl (a e1)) 0 ∧
    ∀ w : E6, HasDerivAt (fun t : ℝ => mvDiff (1 + t • a) w) (tl (a (ins w)) - a e1 0 • w) 0 := by
  have ev (x : V7 ℝ) : HasDerivAt (fun t : ℝ => (1 + t • a : End7) x) (a x) 0 := by
    have h2 := ((hasDerivAt_id (0 : ℝ)).smul_const (a x)).const_add x
    rw [one_smul] at h2
    exact h2
  have ev0 (x : V7 ℝ) : HasDerivAt (fun t : ℝ => (1 + t • a : End7) x 0) (a x 0) 0 :=
    hasDerivAt_pi.mp (ev x) 0
  have evt (x : V7 ℝ) : HasDerivAt (fun t : ℝ => tl ((1 + t • a : End7) x)) (tl (a x)) 0 :=
    (LinearMap.toContinuousLinearMap tl).hasFDerivAt.comp_hasDerivAt (0 : ℝ) (ev x)
  have at0 (x : V7 ℝ) : (1 + (0 : ℝ) • a : End7) x = x := by
    change x + (0 : ℝ) • a x = x
    rw [zero_smul, add_zero]
  have e : e1 0 = 1 := by simp [e1]
  have inv : HasDerivAt (fun t : ℝ => ((1 + t • a : End7) e1 0)⁻¹) (-a e1 0) 0 := by
    refine ((ev0 e1).inv (by rw [at0, e]; exact one_ne_zero)).congr_deriv ?_
    rw [at0, e]; simp
  refine ⟨?_, fun w => ?_⟩
  · refine (inv.smul (evt e1)).congr_deriv ?_
    rw [at0, e, tl_e1]; simp
  · refine (inv.smul ((evt (ins w)).sub (((ev0 (ins w)).mul inv).smul (evt e1)))).congr_deriv ?_
    simp only [Pi.sub_apply, Pi.mul_apply, Pi.smul_apply', at0, e, tl_e1, tl_ins, ins_zero]
    simp
    abel

end QOU.Eightfold.ButruilleNK.S6
