import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.HasDerivAtEll

/-!
# `TwistFillingNZ`, step 11 of 17: `ell_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TwistFillingNZ.lean`.

Archimedean step: T1 ell_zero
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

theorem ell_zero : ell 0 = I * (Real.pi / 2 : ℝ) := by
  unfold ell gq
  have : (1 + I * exp 0) / (1 - I * exp 0) = I := by
    rw [Complex.exp_zero, mul_one]
    have h : (1 : ℂ) - I ≠ 0 := by
      intro h; have := congrArg Complex.im h; simp at this
    field_simp
    ring_nf; simp [Complex.I_sq]; ring
  rw [this, Complex.log_I]
  push_cast; ring

end QOU.Transcendental.TwistFillingNZ
