import QOU.Transcendental.MassTheory.BlochSuslinComplex
import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle
import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle.TetAnglesExpSum

/-!
# `BlochSuslinComplex`, step 2 of 3: `figure8_calibration_complex`

Split from `QOU.Transcendental.MassTheory.BlochSuslinComplex` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 figure8_calibration_complex
-/


namespace QOU.Archimedean

open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Complex


/-- **Figure-8 calibration at the genuine shape `e^{iπ/3}`.**  If `τ_arch` is a
    multiple `c` of the Bloch–Wigner function, then at the regular ideal
    tetrahedron `τ_arch(e^{iπ/3}) = c · Cl₂(π/3)`, so two tetrahedra give
    `c · Vol(4₁) = c · 2 Cl₂(π/3)`.  The value of `D` here is a theorem, not an
    input. -/
theorem figure8_calibration_complex (τ_arch : ℂ → ℝ) (c : ℝ)
    (h : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → τ_arch z = c * BlochWigner_lob z) :
    2 * τ_arch (Complex.exp (((Real.pi / 3 : ℝ) : ℂ) * Complex.I))
      = c * (2 * Cl_2 (Real.pi / 3)) := by
  have hπ := Real.pi_pos
  have h0 : (0 : ℝ) < Real.pi / 3 := by positivity
  have h1 : Real.pi / 3 < Real.pi := by linarith
  have hne0 : Complex.exp (((Real.pi / 3 : ℝ) : ℂ) * Complex.I) ≠ 0 :=
    Complex.exp_ne_zero _
  have hne1 : Complex.exp (((Real.pi / 3 : ℝ) : ℂ) * Complex.I) ≠ 1 := by
    intro hz
    have him := congrArg Complex.im hz
    rw [Complex.exp_ofReal_mul_I_im] at him
    simp only [Complex.one_im] at him
    have : 0 < Real.sin (Real.pi / 3) := Real.sin_pos_of_pos_of_lt_pi h0 h1
    linarith
  rw [h _ hne0 hne1, QOU.Knot.Kummer.blochWigner_lob_exp h0 h1]
  ring


end QOU.Archimedean
