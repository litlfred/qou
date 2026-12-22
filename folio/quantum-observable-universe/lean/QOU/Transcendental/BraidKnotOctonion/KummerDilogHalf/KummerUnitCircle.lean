import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf.ImCLiTwoExtExp
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf
import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle
import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle.TetAnglesExpSum
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion
import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion.ContinuousAtReCLiTwoExt
import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.BraidKnotOctonion.Clausen.HasDerivAtCl2

/-!
# `KummerDilogHalf`, step 6 of 6: `kummer_unit_circle`

Split from `QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kummer_unit_circle
-/


namespace QOU.Knot.Kummer

open Real Complex QOU.Archimedean _root_.BlochWignerLobachevsky _root_.DilogReflection _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller


/-- **KUMMER'S IDENTITY ON THE UNIT CIRCLE, both halves.**

For `θ ∈ (0, π)`,

    `BlochWigner_lob(e^{iθ}) = Im cLiTwoExt(e^{iθ}) + log‖e^{iθ}‖ · arg(1 − e^{iθ})`

— the second term vanishing because `‖e^{iθ}‖ = 1`.  This is Route 72's G3
discharged: the corpus's angle-built `BlochWigner_lob` **is** the Bloch–Wigner
dilogarithm on the unit circle.

⚠ Still only on `|z| = 1`.  `|y₁| = 1.5236`, so this does not reach `Vol(5₂)`. -/
theorem kummer_unit_circle {θ : ℝ} (h0 : 0 < θ) (h1 : θ < π) :
    BlochWigner_lob (Complex.exp ((θ : ℂ) * Complex.I))
      = (QOU.MathlibExt.cLiTwoExt (Complex.exp ((θ : ℂ) * Complex.I))).im
        + Real.log ‖Complex.exp ((θ : ℂ) * Complex.I)‖
          * Complex.arg (1 - Complex.exp ((θ : ℂ) * Complex.I)) := by
  have hnorm : ‖Complex.exp ((θ : ℂ) * Complex.I)‖ = 1 := by
    simp [Complex.norm_exp]
  rw [hnorm, Real.log_one, zero_mul, add_zero,
    im_cLiTwoExt_exp h0 (by linarith [Real.pi_pos])]
  exact blochWigner_lob_exp h0 h1


end QOU.Knot.Kummer
