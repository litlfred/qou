import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.OneAddIExpNe

/-!
# `TwistFillingNZ`, step 9 of 17: `gq_im_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TwistFillingNZ.lean`.

Archimedean step: T3 gq_im_pos
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

/-- `Im g(y) > 0` when `|Im y| < π/2`: `g` lands in the upper half plane. -/
theorem gq_im_pos {y : ℂ} (hy : |y.im| < Real.pi / 2) : 0 < (gq y).im := by
  have hre := exp_re_pos hy
  have hne := one_sub_I_exp_ne hy
  set u := exp y
  unfold gq
  rw [Complex.div_im]
  have hn : 0 < Complex.normSq (1 - I * u) := Complex.normSq_pos.mpr hne
  have : (1 + I * u).im * (1 - I * u).re / Complex.normSq (1 - I * u)
      - (1 + I * u).re * (1 - I * u).im / Complex.normSq (1 - I * u)
      = 2 * u.re / Complex.normSq (1 - I * u) := by
    simp [Complex.mul_re, Complex.mul_im, Complex.normSq_apply]
    field_simp
    ring
  rw [this]
  positivity

end QOU.Transcendental.TwistFillingNZ
