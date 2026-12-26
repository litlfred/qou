import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.EllZero

/-!
# `TwistFillingNZ`, step 12 of 17: `im_abs_lt_of_norm_le`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TwistFillingNZ.lean`.

Archimedean step: T3 im_abs_lt_of_norm_le
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

theorem im_abs_lt_of_norm_le {y : ℂ} (hy : ‖y‖ ≤ 1 / 4) : |y.im| < Real.pi / 2 := by
  have := Complex.abs_im_le_norm y
  linarith [Real.two_le_pi]

end QOU.Transcendental.TwistFillingNZ
