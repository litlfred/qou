import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf.HasDerivAtImCLiTwoExtExp
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf
import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle
import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle.TetAnglesExpSum
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion
import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion.ContinuousAtReCLiTwoExt
import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.BraidKnotOctonion.Clausen.HasDerivAtCl2

/-!
# `KummerDilogHalf`, step 5 of 6: `im_cLiTwoExt_exp`

Split from `QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 im_cLiTwoExt_exp
-/


namespace QOU.Knot.Kummer

open Real Complex QOU.Archimedean _root_.BlochWignerLobachevsky _root_.DilogReflection _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller


/-! ### The dilogarithm half of Kummer -/

/-- **`Im cLiTwoExt(e^{iθ}) = Cl₂(θ)` on `(0, 2π)`.**

Same derivative (`−log(2 sin(θ/2))` on both sides) and the same value at `θ = π`,
where `cLiTwoExt(−1) = −π²/12` is real and `Cl₂(π) = 0`. -/
theorem im_cLiTwoExt_exp {θ : ℝ} (h0 : 0 < θ) (h2 : θ < 2 * π) :
    (QOU.MathlibExt.cLiTwoExt (Complex.exp ((θ : ℂ) * Complex.I))).im = Cl_2 θ := by
  set g : ℝ → ℝ := fun s =>
    (QOU.MathlibExt.cLiTwoExt (Complex.exp ((s : ℂ) * Complex.I))).im - Cl_2 s with hg
  have hzero : ∀ s ∈ Set.Ioo (0 : ℝ) (2 * π), HasDerivAt g 0 s := by
    intro s hs
    have h1 := hasDerivAt_im_cLiTwoExt_exp hs.1 hs.2
    have h2' := QOU.Knot.hasDerivAt_Cl_2_series hs.1 hs.2
    have h3 := h1.sub h2'
    rw [sub_self] at h3
    exact h3
  have hpi : (π : ℝ) ∈ Set.Ioo (0 : ℝ) (2 * π) :=
    ⟨Real.pi_pos, by linarith [Real.pi_pos]⟩
  have hθ : θ ∈ Set.Ioo (0 : ℝ) (2 * π) := ⟨h0, h2⟩
  have hconst := eq_of_hasDerivAt_zero_Ioo hzero hθ hpi
  -- at `θ = π` the point is `-1`
  have hval : g π = 0 := by
    have hneg : Complex.exp (((π : ℝ) : ℂ) * Complex.I) = -1 :=
      Complex.exp_pi_mul_I
    simp only [hg]
    rw [hneg, QOU.Archimedean.cLiTwoExt_neg_one, Cl_2_pi]
    simp [← Complex.ofReal_pow]
  have hzero' : g θ = 0 := by rw [hconst, hval]
  simp only [hg, sub_eq_zero] at hzero'
  exact hzero'


end QOU.Knot.Kummer
