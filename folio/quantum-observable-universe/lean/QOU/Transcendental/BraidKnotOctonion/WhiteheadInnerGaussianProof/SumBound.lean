import QOU.Transcendental.BraidKnotOctonion.WhiteheadInnerGaussianProof.InnerSumBound

/-!
# `WhiteheadInnerGaussianProof`, step 6 of 11: `sum_bound`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadInnerGaussianProof` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot.WhiteheadInner

open Real QOU.Knot.FigureEightVolume

/-- **Summed vdV Lemma 2 (`L¹`).** -/
theorem sum_bound {N : ℕ} {R : ℝ} (hN : 24 ≤ N) (hR : 0 ≤ R) (hRN : 24 * (R + 2) ≤ N) :
    ∑ n ∈ Finset.range N, ((2 * n + 1 : ℕ) : ℝ) *
        ∑ k ∈ Finset.range (N - n), |whiteheadTerm N n k - ampB N * whitehead2DGauss N n k|
      ≤ ampB N * ((N : ℝ) ^ 2 * (8 * winF N R + 2 * N * tailF N R)) := by
  have hBpos : 0 < ampB N := by unfold ampB; positivity
  have hw := winF_nonneg N hR
  have ht := tailF_nonneg N R
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  set c : ℝ := 2 * Real.sqrt ((N : ℝ) / 2) with hc
  have hc0 : 0 ≤ c := by positivity
  have hstep : ∀ n ∈ Finset.range N, ((2 * n + 1 : ℕ) : ℝ) *
        ∑ k ∈ Finset.range (N - n), |whiteheadTerm N n k - ampB N * whitehead2DGauss N n k|
      ≤ (2 * N) * (ampB N * (winF N R * (whiteheadGaussianProfile N n * c) + N * tailF N R)) := by
    intro n hn
    have hn' := Finset.mem_range.mp hn
    have hprof : 0 ≤ whiteheadGaussianProfile N n := by
      rw [whiteheadGaussianProfile_eq]; positivity
    apply mul_le_mul _ (inner_sum_bound hN hR hRN hn') (Finset.sum_nonneg fun _ _ => abs_nonneg _)
      (by positivity)
    have : 2 * n + 1 ≤ 2 * N := by omega
    exact_mod_cast this
  refine (Finset.sum_le_sum hstep).trans ?_
  rw [← Finset.mul_sum, ← Finset.mul_sum, Finset.sum_add_distrib, ← Finset.mul_sum,
    ← Finset.sum_mul, Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  have hP := sum_whiteheadGaussianProfile_le (by omega : 1 ≤ N)
  have hsq : c * (2 * Real.sqrt (2 * N)) = 4 * N := by
    rw [hc, show 2 * Real.sqrt ((N : ℝ) / 2) * (2 * Real.sqrt (2 * N))
      = 4 * (Real.sqrt ((N : ℝ) / 2) * Real.sqrt (2 * N)) by ring,
      ← Real.sqrt_mul (by positivity), show (N : ℝ) / 2 * (2 * N) = (N : ℝ) ^ 2 by ring,
      Real.sqrt_sq hNpos.le]
  have h1 : (∑ n ∈ Finset.range N, whiteheadGaussianProfile N n) * c ≤ 4 * N := by
    have := mul_le_mul_of_nonneg_right hP hc0
    linarith
  have h2 : winF N R * ((∑ n ∈ Finset.range N, whiteheadGaussianProfile N n) * c)
      ≤ winF N R * (4 * N) := mul_le_mul_of_nonneg_left h1 hw
  have h3 : ampB N * (winF N R * ((∑ n ∈ Finset.range N, whiteheadGaussianProfile N n) * c)
      + N * (N * tailF N R)) ≤ ampB N * (winF N R * (4 * N) + N * (N * tailF N R)) :=
    mul_le_mul_of_nonneg_left (by linarith) hBpos.le
  have h4 := mul_le_mul_of_nonneg_left h3 (by positivity : (0 : ℝ) ≤ 2 * N)
  exact h4.trans (le_of_eq (by ring))

end QOU.Knot.WhiteheadInner
