import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf.HasDerivAtCLiTwoExtExp
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf
import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle
import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle.TetAnglesExpSum
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion
import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion.ContinuousAtReCLiTwoExt
import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.BraidKnotOctonion.Clausen.HasDerivAtCl2

/-!
# `KummerDilogHalf`, step 4 of 6: `hasDerivAt_im_cLiTwoExt_exp`

Split from `QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_im_cLiTwoExt_exp
-/


namespace QOU.Knot.Kummer

open Real Complex QOU.Archimedean _root_.BlochWignerLobachevsky _root_.DilogReflection _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller


/-- Its imaginary part has derivative `−log(2 sin(θ/2))` — verbatim `Cl₂′`. -/
theorem hasDerivAt_im_cLiTwoExt_exp {θ : ℝ} (h0 : 0 < θ) (h2 : θ < 2 * π) :
    HasDerivAt
      (fun s : ℝ => (QOU.MathlibExt.cLiTwoExt (Complex.exp ((s : ℂ) * Complex.I))).im)
      (-Real.log (2 * Real.sin (θ / 2))) θ := by
  have h : HasDerivAt
      (fun s : ℝ => (QOU.MathlibExt.cLiTwoExt (Complex.exp ((s : ℂ) * Complex.I))).im)
      ((-(Complex.I * Complex.log (1 - Complex.exp ((θ : ℂ) * Complex.I)))).im) θ := by
    simpa [Function.comp_def] using
      Complex.imCLM.hasFDerivAt.comp_hasDerivAt θ (hasDerivAt_cLiTwoExt_exp h0 h2)
  -- `Im (-(I * log w)) = -Re (log w) = -log ‖w‖`
  have hre : (-(Complex.I * Complex.log (1 - Complex.exp ((θ : ℂ) * Complex.I)))).im
      = -Real.log ‖1 - Complex.exp ((θ : ℂ) * Complex.I)‖ := by
    simp [Complex.mul_im, Complex.log_re]
  rw [hre] at h
  -- `‖1 - e^{iθ}‖ = 2 sin(θ/2)` on `(0, 2π)`
  have hsin : 0 < Real.sin (θ / 2) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hnorm : ‖1 - Complex.exp ((θ : ℂ) * Complex.I)‖ = 2 * Real.sin (θ / 2) := by
    have hone : ‖Complex.exp ((((θ - π) / 2 : ℝ) : ℂ) * Complex.I)‖ = 1 := by
      simp [Complex.norm_exp]
    rw [one_sub_exp_mul_I, norm_mul, hone, mul_one, Complex.norm_real, Real.norm_eq_abs,
      abs_of_pos (by linarith : (0:ℝ) < 2 * Real.sin (θ / 2))]
  rwa [hnorm] at h


end QOU.Knot.Kummer
