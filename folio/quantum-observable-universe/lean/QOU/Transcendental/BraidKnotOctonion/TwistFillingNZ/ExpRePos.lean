import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.NormSchSubOneLe

/-!
# `TwistFillingNZ`, step 6 of 17: `exp_re_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TwistFillingNZ.lean`.

Archimedean step: T3 exp_re_pos
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

theorem exp_re_pos {y : ℂ} (hy : |y.im| < Real.pi / 2) : 0 < (exp y).re := by
  rw [Complex.exp_re]
  apply mul_pos (Real.exp_pos _)
  apply Real.cos_pos_of_mem_Ioo
  constructor <;> [linarith [neg_abs_le y.im]; linarith [le_abs_self y.im]]

end QOU.Transcendental.TwistFillingNZ
