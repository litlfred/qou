import QOU.Transcendental.BraidKnotOctonion.WhiteheadInnerGaussianProof.TailFNonneg

/-!
# `WhiteheadInnerGaussianProof`, step 4 of 11: `term_bound`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadInnerGaussianProof` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot.WhiteheadInner

open Real QOU.Knot.FigureEightVolume

/-- **Pointwise vdV Lemma 2a + 2b.** -/
theorem term_bound {N n k : ℕ} {R : ℝ} (hN : 24 ≤ N) (hR : 0 ≤ R) (hRN : 24 * (R + 2) ≤ N)
    (hn : n < N) (hk : k < N - n) :
    |whiteheadTerm N n k - ampB N * whitehead2DGauss N n k|
      ≤ ampB N * (whitehead2DGauss N n k * winF N R + tailF N R) := by
  have hpi3 := Real.pi_gt_three
  have hQ : ∀ x y : ℝ, 0 ≤ Qf x y := QOU.Core.WhiteheadWindowAlgebra.quad_nonneg
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hnk : n + k ≤ N - 1 := by omega
  have hSpos : 0 < whiteheadTerm N n k := whiteheadTerm_pos (by omega)
  set x : ℝ := (n : ℝ) - N / 2 with hx
  set y : ℝ := (k : ℝ) - N / 4 with hy
  have hE : whitehead2DGauss N n k = Real.exp (-(π / N) * Qf x y) := by
    rw [whitehead2DGauss_eq (by omega) hn.le]; unfold Qf; rfl
  have hS : whiteheadTerm N n k = Real.exp (Dw N n k) * whitehead2DGauss N n k := by
    rw [hE, ← Real.exp_add, Dw]
    rw [show Real.log (whiteheadTerm N n k) + π / N * Qf x y + -(π / N) * Qf x y
      = Real.log (whiteheadTerm N n k) by ring, Real.exp_log hSpos]
  have hB := Real.exp_pos (Dw N (N / 2) (N / 4))
  have hEpos : 0 < whitehead2DGauss N n k := by rw [hE]; exact Real.exp_pos _
  have hwin := winF_nonneg N hR
  have htail := tailF_nonneg N R
  by_cases hin : |x| ≤ R ∧ |y| ≤ R
  · have hDw := Dw_window (by omega) hR hRN hin.1 hin.2
    have hdiff : whiteheadTerm N n k - ampB N * whitehead2DGauss N n k
        = ampB N * whitehead2DGauss N n k * (Real.exp (Dw N n k - Dw N (N / 2) (N / 4)) - 1) := by
      rw [hS, ampB, Real.exp_sub]; field_simp
    rw [hdiff, abs_mul, abs_of_pos (by unfold ampB; positivity)]
    have h1 := abs_exp_sub_one_le (Dw N n k - Dw N (N / 2) (N / 4))
    have h2 : Real.exp |Dw N n k - Dw N (N / 2) (N / 4)| - 1 ≤ winF N R := by
      unfold winF; linarith [Real.exp_le_exp.mpr hDw]
    have h3 : ampB N * whitehead2DGauss N n k * |Real.exp (Dw N n k - Dw N (N / 2) (N / 4)) - 1|
        ≤ ampB N * whitehead2DGauss N n k * winF N R :=
      mul_le_mul_of_nonneg_left (h1.trans h2) (by unfold ampB; positivity)
    have h4 : 0 ≤ ampB N * tailF N R := by unfold ampB; positivity
    nlinarith
  · have hout : R < |x| ∨ R < |y| := by
      by_contra hc; push_neg at hc; exact hin hc
    have hRN' : 24 * R ≤ N := by linarith
    have hlog := log_term_le_tail hN hnk hR hRN' hout
    have hS0pos : 0 < whiteheadTerm N (N / 2) (N / 4) := whiteheadTerm_pos (by omega)
    have hlogB : Real.log (whiteheadTerm N (N / 2) (N / 4)) ≤ Dw N (N / 2) (N / 4) := by
      unfold Dw
      have := hQ (((N / 2 : ℕ) : ℝ) - N / 2) (((N / 4 : ℕ) : ℝ) - N / 4)
      have : 0 ≤ π / N * Qf (((N / 2 : ℕ) : ℝ) - N / 2) (((N / 4 : ℕ) : ℝ) - N / 4) := by positivity
      linarith
    have hSle : whiteheadTerm N n k
        ≤ ampB N * (Real.exp (-(R ^ 2 / (2 * N))) * Real.exp (4 + 4 * ((N : ℝ) * masterErr N))) := by
      rw [← Real.exp_log hSpos, ampB, ← Real.exp_add, ← Real.exp_add]
      apply Real.exp_le_exp.mpr; linarith
    have hEle : whitehead2DGauss N n k ≤ Real.exp (-(R ^ 2 / (2 * N))) := by
      rw [hE]; apply Real.exp_le_exp.mpr
      have hq : R ^ 2 ≤ 2 * Qf x y := QOU.Core.WhiteheadWindowAlgebra.sq_le_two_mul_quad hR hout
      have : R ^ 2 / (2 * N) ≤ π / N * Qf x y := by
        rw [div_mul_eq_mul_div, div_le_div_iff₀ (by positivity) hNpos]
        have hQ0 : 0 ≤ Qf x y := hQ x y
        have h1 : R ^ 2 ≤ π * Qf x y * 2 := by nlinarith
        have := mul_le_mul_of_nonneg_right h1 hNpos.le
        linarith
      linarith
    have hBE : 0 ≤ ampB N * whitehead2DGauss N n k := by unfold ampB; positivity
    have habs : |whiteheadTerm N n k - ampB N * whitehead2DGauss N n k|
        ≤ whiteheadTerm N n k + ampB N * whitehead2DGauss N n k := by
      rw [abs_le]; constructor <;> linarith
    have hBEle : ampB N * whitehead2DGauss N n k ≤ ampB N * Real.exp (-(R ^ 2 / (2 * N))) :=
      mul_le_mul_of_nonneg_left hEle (by unfold ampB; positivity)
    have hEw : 0 ≤ ampB N * (whitehead2DGauss N n k * winF N R) := by unfold ampB; positivity
    have : ampB N * (whitehead2DGauss N n k * winF N R + tailF N R)
        = ampB N * (whitehead2DGauss N n k * winF N R)
          + ampB N * (Real.exp (-(R ^ 2 / (2 * N))) * Real.exp (4 + 4 * ((N : ℝ) * masterErr N)))
          + ampB N * Real.exp (-(R ^ 2 / (2 * N))) := by unfold tailF; ring
    rw [this]; linarith

end QOU.Knot.WhiteheadInner
