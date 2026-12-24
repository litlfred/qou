import QOU.Transcendental.BraidKnotOctonion.WhiteheadInnerGaussianProof.TermBound

/-!
# `WhiteheadInnerGaussianProof`, step 5 of 11: `inner_sum_bound`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadInnerGaussianProof` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot.WhiteheadInner

open Real QOU.Knot.FigureEightVolume

theorem inner_sum_bound {N n : ℕ} {R : ℝ} (hN : 24 ≤ N) (hR : 0 ≤ R) (hRN : 24 * (R + 2) ≤ N)
    (hn : n < N) :
    ∑ k ∈ Finset.range (N - n), |whiteheadTerm N n k - ampB N * whitehead2DGauss N n k|
      ≤ ampB N * (winF N R * (whiteheadGaussianProfile N n * (2 * Real.sqrt ((N : ℝ) / 2)))
          + N * tailF N R) := by
  have hBpos : 0 < ampB N := by unfold ampB; positivity
  have hw := winF_nonneg N hR
  have ht := tailF_nonneg N R
  have hprof : 0 ≤ whiteheadGaussianProfile N n := by
    rw [whiteheadGaussianProfile_eq]; positivity
  calc ∑ k ∈ Finset.range (N - n), |whiteheadTerm N n k - ampB N * whitehead2DGauss N n k|
      ≤ ∑ k ∈ Finset.range (N - n), ampB N * (whitehead2DGauss N n k * winF N R + tailF N R) :=
        Finset.sum_le_sum fun k hk => term_bound hN hR hRN hn (Finset.mem_range.mp hk)
    _ = ampB N * (winF N R * (whiteheadGaussianProfile N n
          * ∑ k ∈ Finset.range (N - n), whiteheadInnerGauss N n k)
          + ((N - n : ℕ) : ℝ) * tailF N R) := by
        rw [← Finset.mul_sum, Finset.sum_add_distrib, Finset.sum_const, Finset.card_range,
          nsmul_eq_mul, Finset.mul_sum, ← Finset.sum_mul]
        unfold whitehead2DGauss; ring
    _ ≤ _ := by
        apply mul_le_mul_of_nonneg_left _ hBpos.le
        have h1 := whiteheadInnerSum_le (by omega : 1 ≤ N) n
        have h2 : ((N - n : ℕ) : ℝ) ≤ N := by exact_mod_cast Nat.sub_le N n
        have h3 := mul_le_mul_of_nonneg_left h1 hprof
        have h4 := mul_le_mul_of_nonneg_left h3 hw
        have h5 := mul_le_mul_of_nonneg_right h2 ht
        linarith

end QOU.Knot.WhiteheadInner
