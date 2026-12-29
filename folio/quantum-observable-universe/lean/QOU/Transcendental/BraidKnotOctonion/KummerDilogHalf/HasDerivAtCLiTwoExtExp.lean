import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf.ExpMemNotCut
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf
import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle
import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle.TetAnglesExpSum
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion
import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion.ContinuousAtReCLiTwoExt
import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.BraidKnotOctonion.Clausen.HasDerivAtCl2

/-!
# `KummerDilogHalf`, step 3 of 6: `hasDerivAt_cLiTwoExt_exp`

Split from `QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_cLiTwoExt_exp
-/


namespace QOU.Knot.Kummer

open Real Complex QOU.Archimedean _root_.BlochWignerLobachevsky _root_.DilogReflection _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller


/-! ### The derivative along the circle -/

/-- `d/dθ cLiTwoExt(e^{iθ}) = −i·log(1 − e^{iθ})`. -/
theorem hasDerivAt_cLiTwoExt_exp {θ : ℝ} (h0 : 0 < θ) (h2 : θ < 2 * π) :
    HasDerivAt (fun s : ℝ => QOU.MathlibExt.cLiTwoExt (Complex.exp ((s : ℂ) * Complex.I)))
      (-(Complex.I * Complex.log (1 - Complex.exp ((θ : ℂ) * Complex.I)))) θ := by
  have hz : Complex.exp ((θ : ℂ) * Complex.I) ≠ 0 := Complex.exp_ne_zero _
  have hmem := exp_mem_notCut h0 h2
  -- inner: `θ ↦ e^{iθ}` as a map `ℝ → ℂ`
  have hinner : HasDerivAt (fun s : ℝ => Complex.exp ((s : ℂ) * Complex.I))
      (Complex.I * Complex.exp ((θ : ℂ) * Complex.I)) θ := by
    have hlin : HasDerivAt (fun s : ℝ => ((s : ℂ) * Complex.I)) Complex.I θ := by
      simpa using (Complex.ofRealCLM.hasDerivAt (x := θ)).mul_const Complex.I
    simpa [mul_comm, Function.comp_def] using (Complex.hasDerivAt_exp _).scomp θ hlin
  have hout := QOU.MathlibExt.hasDerivAt_cLiTwoExt' hmem hz
  have := hout.scomp θ hinner
  -- `-(log(1-z)/z) * (I*z) = -(I * log(1-z))`
  convert this using 1
  all_goals try (funext s; rfl)
  rw [smul_eq_mul]
  field_simp


end QOU.Knot.Kummer
