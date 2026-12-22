import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf
import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle
import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle.TetAnglesExpSum
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion
import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion.ContinuousAtReCLiTwoExt
import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.BraidKnotOctonion.Clausen.HasDerivAtCl2

/-!
# `KummerDilogHalf`, step 2 of 6: `exp_mem_notCut`

Split from `QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exp_mem_notCut
-/


namespace QOU.Knot.Kummer

open Real Complex QOU.Archimedean _root_.BlochWignerLobachevsky _root_.DilogReflection _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller


/-! ### The unit circle sits inside `notCut` -/

/-- The whole punctured unit circle is off both cuts: for `θ ∈ (0, 2π)`, either
`sin θ ≠ 0`, or `θ = π` and the point is `−1` with real part `< 1`. -/
theorem exp_mem_notCut {θ : ℝ} (h0 : 0 < θ) (h2 : θ < 2 * π) :
    Complex.exp ((θ : ℂ) * Complex.I) ∈ QOU.MathlibExt.notCut := by
  rw [QOU.MathlibExt.mem_notCut_iff]
  right
  have hs : 0 < Real.sin (θ / 2) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hcos : Real.cos θ = 1 - 2 * Real.sin (θ / 2) ^ 2 := by
    have hd := Real.cos_two_mul (θ / 2)
    rw [show 2 * (θ / 2) = θ by ring] at hd
    nlinarith [Real.sin_sq_add_cos_sq (θ / 2)]
  rw [Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin]
  simp only [Complex.add_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
    Complex.I_re, Complex.I_im, mul_zero, sub_zero, zero_mul, add_zero]
  nlinarith [hcos, hs]


end QOU.Knot.Kummer
