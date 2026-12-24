import QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow.WhiteheadInnerSumLe

/-!
# `WhiteheadOuterGaussianWindow`, step 12 of 17: `abs_whiteheadInnerSum_sub_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadOuterGaussianWindow.lean`.

Archimedean step: T3 abs_whiteheadInnerSum_sub_le
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.MathlibExt _root_.MathlibExt

/-- Two-sided bound on the inner `k`-sum: `|T_n − √(N/2)| ≤ 3√(N/2)e^{−πN/2}
+ 2√N e^{−π(N−n)²/(4N)}` (theta-function error + lattice points outside `[0,N−n)`). -/
theorem abs_whiteheadInnerSum_sub_le {N : ℕ} (hN : 1 ≤ N) (n : ℕ) :
    |∑ k ∈ Finset.range (N - n), whiteheadInnerGauss N n k - Real.sqrt ((N : ℝ) / 2)|
      ≤ Real.sqrt ((N : ℝ) / 2) * (3 * Real.exp (-(π * N / 2)))
        + Real.exp (-(π * ((N - n : ℕ) : ℝ) ^ 2 / (4 * N))) * (2 * Real.sqrt N) := by
  have hNpos : (0 : ℝ) < N := by exact_mod_cast hN
  have ha : 0 < 2 * π / N := by positivity
  have hpa : π / (2 * π / N) = (N : ℝ) / 2 := by field_simp
  have hpa2 : π / (2 * π / N / 2) = (N : ℝ) := by field_simp
  have hq : Real.exp (-(π ^ 2 / (2 * π / N))) ≤ 1 / 3 := by
    apply exp_neg_le_third
    rw [show π ^ 2 / (2 * π / N) = π * N / 2 by field_simp]
    have : (1 : ℝ) ≤ N := by exact_mod_cast hN
    nlinarith [Real.pi_gt_three]
  have hq2 : Real.exp (-(π ^ 2 / (2 * π / N / 2))) ≤ 1 / 3 := by
    apply exp_neg_le_third
    rw [show π ^ 2 / (2 * π / N / 2) = π * N by field_simp]
    have : (1 : ℝ) ≤ N := by exact_mod_cast hN
    nlinarith [Real.pi_gt_three]
  set L := N - n with hL
  set c : ℝ := (L : ℝ) / 2
  set T := ∑ k ∈ Finset.range L, whiteheadInnerGauss N n k with hT
  set Θ := ∑' m : ℤ, Real.exp (-(2 * π / N) * ((m : ℝ) - c) ^ 2) with hΘ
  have hT' : T = ∑ k ∈ Finset.range L, Real.exp (-(2 * π / N) * ((k : ℝ) - c) ^ 2) := by
    simp [hT, whiteheadInnerGauss, c, hL]
  have h1 := abs_tsum_gaussian_sub_sqrt_le_three (c := c) ha hq
  rw [hpa, show π ^ 2 / (2 * π / N) = π * N / 2 by field_simp] at h1
  have h2 := tsum_gaussian_sub_range_le ha hq2 L
  rw [hpa2] at h2
  have hexp : -(2 * π / N * ((L : ℝ) / 2) ^ 2 / 2) = -(π * (L : ℝ) ^ 2 / (4 * N)) := by
    field_simp; ring
  rw [hexp] at h2
  have h3 : T ≤ Θ := by
    rw [hT']
    have := (summable_gaussian_shift (2 * π / N) c ha).sum_le_tsum
      ((Finset.range L).map ⟨((↑) : ℕ → ℤ), Nat.cast_injective⟩)
      (fun _ _ => (Real.exp_pos _).le)
    rw [Finset.sum_map] at this
    rw [hΘ]
    simpa using this
  rw [← hT'] at h2
  rw [abs_le] at h1 ⊢
  constructor <;> nlinarith [Real.exp_pos (-(π * (L : ℝ) ^ 2 / (4 * N))),
    Real.sqrt_nonneg (N : ℝ)]

end QOU.Knot.FigureEightVolume
