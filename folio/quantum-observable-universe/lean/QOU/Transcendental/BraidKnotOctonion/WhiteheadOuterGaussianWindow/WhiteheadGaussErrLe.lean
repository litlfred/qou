import QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow.WhiteheadGaussianProfileMulTailLe

/-!
# `WhiteheadOuterGaussianWindow`, step 16 of 17: `whiteheadGaussErr_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadOuterGaussianWindow.lean`.

Archimedean step: T3 whiteheadGaussErr_le
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.MathlibExt _root_.MathlibExt

/-- The Gaussian bookkeeping error: the `k`-sum of the 2D model and the
`(2n+1) → N` swap, measured against the 1D profile. -/
noncomputable def whiteheadGaussErr (N : ℕ) : ℝ :=
  ∑ n ∈ Finset.range N, whiteheadGaussianProfile N n *
    |((2 * n + 1 : ℕ) : ℝ) * (∑ k ∈ Finset.range (N - n), whiteheadInnerGauss N n k)
      - N * Real.sqrt ((N : ℝ) / 2)|

theorem whiteheadGaussErr_le {N : ℕ} (hN : 1 ≤ N) :
    whiteheadGaussErr N ≤ 32 * N * Real.sqrt N + 4 * N
      + 6 * (N : ℝ) ^ 2 * Real.exp (-(π * N / 2))
      + 2 * (N : ℝ) ^ 2 * Real.sqrt N * Real.exp (-(π * N / 24)) := by
  have hNpos : (0 : ℝ) < N := by exact_mod_cast hN
  set s := Real.sqrt ((N : ℝ) / 2) with hs
  set r := Real.sqrt (N : ℝ) with hr
  have hs0 : 0 ≤ s := Real.sqrt_nonneg _
  have hr0 : 0 ≤ r := Real.sqrt_nonneg _
  have hsr : s ≤ r := Real.sqrt_le_sqrt (by linarith)
  have hs2N : s * Real.sqrt (2 * N) = N := by
    rw [hs, ← Real.sqrt_mul (by positivity)]
    rw [show (N : ℝ) / 2 * (2 * N) = (N : ℝ) ^ 2 by ring, Real.sqrt_sq hNpos.le]
  set q := Real.exp (-(π * N / 2))
  set e := Real.exp (-(π * N / 24))
  have hq0 : 0 ≤ q := (Real.exp_pos _).le
  -- per-n bound
  have hper : ∀ n ∈ Finset.range N,
      whiteheadGaussianProfile N n *
        |((2 * n + 1 : ℕ) : ℝ) * (∑ k ∈ Finset.range (N - n), whiteheadInnerGauss N n k)
          - N * s|
      ≤ 4 * s * (|(n : ℝ) - N / 2| * whiteheadGaussianProfile N n)
        + (2 * s + 3 * N * s * q) * whiteheadGaussianProfile N n
        + 2 * N * r * e := by
    intro n hn
    have hnN : n < N := Finset.mem_range.mp hn
    set T := ∑ k ∈ Finset.range (N - n), whiteheadInnerGauss N n k with hT
    set g := whiteheadGaussianProfile N n with hg
    have hg0 : 0 ≤ g := (Real.exp_pos _).le
    have hT0 : 0 ≤ T := Finset.sum_nonneg (fun _ _ => (Real.exp_pos _).le)
    have hTle : T ≤ 2 * s := whiteheadInnerSum_le hN n
    have hTabs := abs_whiteheadInnerSum_sub_le hN n
    rw [← hT, ← hs] at hTabs
    set t := Real.exp (-(π * ((N - n : ℕ) : ℝ) ^ 2 / (4 * N)))
    have ht0 : 0 ≤ t := (Real.exp_pos _).le
    have hgt : g * t ≤ e := whiteheadGaussianProfile_mul_tail_le hN hnN.le
    have hcast : ((2 * n + 1 : ℕ) : ℝ) = 2 * ((n : ℝ) - N / 2) + 1 + N := by push_cast; ring
    have hsplit : ((2 * n + 1 : ℕ) : ℝ) * T - N * s
        = (2 * ((n : ℝ) - N / 2) + 1) * T + N * (T - s) := by rw [hcast]; ring
    have habs1 : |((2 * n + 1 : ℕ) : ℝ) * T - N * s|
        ≤ (2 * |(n : ℝ) - N / 2| + 1) * (2 * s) + N * (s * (3 * q) + t * (2 * r)) := by
      rw [hsplit]
      refine le_trans (abs_add_le _ _) ?_
      rw [abs_mul, abs_mul, abs_of_nonneg hT0, abs_of_nonneg hNpos.le]
      have h2 : |2 * ((n : ℝ) - N / 2) + 1| ≤ 2 * |(n : ℝ) - N / 2| + 1 := by
        refine le_trans (abs_add_le _ _) ?_
        rw [abs_mul]; norm_num
      have hx0 := abs_nonneg ((n : ℝ) - N / 2)
      have hA1 : |2 * ((n : ℝ) - N / 2) + 1| * T ≤ (2 * |(n : ℝ) - N / 2| + 1) * (2 * s) :=
        le_trans (mul_le_mul_of_nonneg_right h2 hT0)
          (mul_le_mul_of_nonneg_left hTle (by positivity))
      have hA2 : (N : ℝ) * |T - s| ≤ N * (s * (3 * q) + t * (2 * r)) :=
        mul_le_mul_of_nonneg_left hTabs hNpos.le
      linarith
    calc g * |((2 * n + 1 : ℕ) : ℝ) * T - N * s|
        ≤ g * ((2 * |(n : ℝ) - N / 2| + 1) * (2 * s) + N * (s * (3 * q) + t * (2 * r))) :=
          mul_le_mul_of_nonneg_left habs1 hg0
      _ = 4 * s * (|(n : ℝ) - N / 2| * g) + (2 * s + 3 * N * s * q) * g
            + 2 * N * r * (g * t) := by ring
      _ ≤ 4 * s * (|(n : ℝ) - N / 2| * g) + (2 * s + 3 * N * s * q) * g
            + 2 * N * r * e := by gcongr
  unfold whiteheadGaussErr
  rw [← hs]
  refine le_trans (Finset.sum_le_sum hper) ?_
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum,
    Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  have hA := sum_abs_mul_whiteheadGaussianProfile_le hN
  have hB := sum_whiteheadGaussianProfile_le hN
  have hBs : (2 * s + 3 * N * s * q) * ∑ n ∈ Finset.range N, whiteheadGaussianProfile N n
      ≤ (2 * s + 3 * N * s * q) * (2 * Real.sqrt (2 * N)) :=
    mul_le_mul_of_nonneg_left hB (by positivity)
  have he0 : 0 ≤ e := (Real.exp_pos _).le
  have hAs : 4 * s * ∑ n ∈ Finset.range N, |(n : ℝ) - N / 2| * whiteheadGaussianProfile N n
      ≤ 4 * s * (8 * N) := mul_le_mul_of_nonneg_left hA (by positivity)
  have hexp : (2 * s + 3 * N * s * q) * (2 * Real.sqrt (2 * N))
      = 4 * N + 6 * (N : ℝ) ^ 2 * q := by
    have : (2 * s + 3 * N * s * q) * (2 * Real.sqrt (2 * N))
        = 4 * (s * Real.sqrt (2 * N)) + 6 * N * q * (s * Real.sqrt (2 * N)) := by ring
    rw [this, hs2N]; ring
  have hfinal : 4 * s * (8 * N) ≤ 32 * N * r := by
    have : 4 * s * (8 * N) = 32 * N * s := by ring
    rw [this]; exact mul_le_mul_of_nonneg_left hsr (by positivity)
  have hlast : (N : ℝ) * (2 * N * r * e) = 2 * (N : ℝ) ^ 2 * r * e := by ring
  linarith

end QOU.Knot.FigureEightVolume
