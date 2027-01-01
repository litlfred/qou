import QOU.Transcendental.MathlibExt.MedianSum.QSeries.NormQexp
import QOU.Transcendental.MathlibExt.MedianSum.QSeries.QCoeffSummableQser
import QOU.Transcendental.Core.ComplexGeometricMajorantLocatedCut

/-!
# The series `Σ c_n n^{-s} e^{2πinw}` is a pair of located cuts

At height `y = Im w` the terms are at most `C e^{-πyn}`, where `C` is the sum of the absolute values
at height `y / 2`. So the partial sums converge with the rate `e^{-πy}`.

Archimedean step: T2 convergesTo_qser
-/

set_option autoImplicit false

open Complex QOU.Core.CutLimit QOU.Transcendental.ComplexGeometricMajorantLocatedCut

namespace MathlibExt.MedianSum

/-- **`qser` is a pair of located cuts**, with rate `e^{-π Im w}`. -/
theorem convergesTo_qser {c : ℕ → ℂ} (hc : QCoeff c) (s : ℝ) {w : ℂ} (hw : 0 < w.im) :
    ConvergesTo (fun N => (∑ n ∈ Finset.range N,
      c n * (n : ℂ) ^ (-(s : ℂ)) * exp (2 * Real.pi * I * n * w)).re) (qser c s w).re ∧
    ConvergesTo (fun N => (∑ n ∈ Finset.range N,
      c n * (n : ℂ) ^ (-(s : ℂ)) * exp (2 * Real.pi * I * n * w)).im) (qser c s w).im := by
  have h1 := (hc.summable_qser s (w := ((w.im / 2 : ℝ) : ℂ) * I) (by simpa using hw)).norm
  have hb : Real.exp (-(Real.pi * w.im)) < 1 :=
    Real.exp_lt_one_iff.2 (by have := mul_pos Real.pi_pos hw; linarith)
  have h2 := convergesTo_re_im_tsum_of_geometric_majorant
    (f := fun n : ℕ => c n * (n : ℂ) ^ (-(s : ℂ)) * exp (2 * Real.pi * I * n * w))
    (C := ∑' n : ℕ, ‖c n * (n : ℂ) ^ (-(s : ℂ)) *
      exp (2 * Real.pi * I * n * (((w.im / 2 : ℝ) : ℂ) * I))‖)
    (Real.exp_pos _).le hb fun n => ?_
  · exact ⟨h2.1, h2.2.1⟩
  · have h3 := h1.le_tsum n fun j _ => norm_nonneg _
    rw [norm_mul, norm_qexp] at h3 ⊢
    have e1 : (((w.im / 2 : ℝ) : ℂ) * I).im = w.im / 2 := by simp
    rw [e1] at h3
    have e2 : Real.exp (-(2 * Real.pi * w.im * n)) =
        Real.exp (-(2 * Real.pi * (w.im / 2) * n)) * Real.exp (-(Real.pi * w.im)) ^ n := by
      rw [← Real.exp_nat_mul, ← Real.exp_add]; congr 1; ring
    rw [e2, ← mul_assoc]
    exact mul_le_mul_of_nonneg_right h3 (by positivity)

end MathlibExt.MedianSum
