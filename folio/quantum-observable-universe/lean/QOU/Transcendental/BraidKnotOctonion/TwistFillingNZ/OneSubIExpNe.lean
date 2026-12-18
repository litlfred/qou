import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.ExpRePos

/-!
# `TwistFillingNZ`, step 7 of 17: `one_sub_I_exp_ne`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TwistFillingNZ.lean`.

Archimedean step: T3 one_sub_I_exp_ne
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

theorem one_sub_I_exp_ne {y : ℂ} (hy : |y.im| < Real.pi / 2) : 1 - I * exp y ≠ 0 := by
  intro h
  have := congrArg Complex.im h
  simp [Complex.mul_im] at this
  linarith [exp_re_pos hy]

end QOU.Transcendental.TwistFillingNZ
