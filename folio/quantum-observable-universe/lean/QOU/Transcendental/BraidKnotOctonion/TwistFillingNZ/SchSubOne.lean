import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.OneLeNormOneAddExpTwo

/-!
# `TwistFillingNZ`, step 4 of 17: `sch_sub_one`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TwistFillingNZ.lean`.

Archimedean step: T1 sch_sub_one
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

theorem sch_sub_one (y : ℂ) (h : 1 + exp (2 * y) ≠ 0) :
    sch y - 1 = -((exp y - 1) ^ 2) / (1 + exp (2 * y)) := by
  unfold sch
  have e2 : exp (2 * y) = exp y * exp y := by rw [two_mul, Complex.exp_add]
  rw [e2] at h ⊢
  rw [div_sub_one h, neg_div]
  ring

end QOU.Transcendental.TwistFillingNZ
