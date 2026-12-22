import QOU.Transcendental.QCalculus.ComplexDilogarithmSlit
import QOU.Transcendental.QCalculus.ComplexDilogarithm
import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoExtOneIm

/-!
# `ComplexDilogarithmSlit`, step 2 of 4: `cLiTwoExt_ofReal_mul`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmSlit` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cLiTwoExt_ofReal_mul
-/


namespace QOU.MathlibExt

open Complex MeasureTheory intervalIntegral


/-- **The substitution `u = t·z`.**

`cLiTwoExt (t·y) = −∫₀ᵗ log(1 − y·u)/u du` for real `t ≠ 0`. This is the whole
point of the file: on the left the parameter sits *inside* the integrand, on the
right it is a **limit of integration**, where the fundamental theorem of calculus
reaches it. -/
theorem cLiTwoExt_ofReal_mul {y : ℂ} {t : ℝ} (ht : t ≠ 0) :
    cLiTwoExt ((t : ℂ) * y) = -∫ u in (0 : ℝ)..t, liTwoKernel y u := by
  have hpt : ∀ z : ℝ, Complex.log (1 - (t : ℂ) * y * (z : ℂ)) / (z : ℂ)
      = (t : ℝ) • liTwoKernel y (t * z) := by
    intro z
    rcases eq_or_ne z 0 with rfl | hz
    · simp [liTwoKernel]
    · have hz' : ((z : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hz
      have ht' : ((t : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr ht
      simp only [liTwoKernel, Complex.ofReal_mul, Complex.real_smul]
      rw [show (1 : ℂ) - y * ((t : ℂ) * (z : ℂ)) = 1 - (t : ℂ) * y * (z : ℂ) by ring]
      field_simp
  unfold cLiTwoExt
  rw [intervalIntegral.integral_congr (g := fun z : ℝ => (t : ℝ) • liTwoKernel y (t * z))
      (fun z _ => hpt z)]
  rw [intervalIntegral.integral_smul, intervalIntegral.integral_comp_mul_left _ ht]
  rw [smul_smul, mul_inv_cancel₀ ht, one_smul, mul_zero, mul_one]


end QOU.MathlibExt
