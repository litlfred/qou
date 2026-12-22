import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma4Reduction.SqrtLeInvNormCpowHalf

/-!
# `WhiteheadLemma4Reduction`, step 5 of 10: `half_sqrt_le_norm_tsum_whiteheadGauss`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma4Reduction` so that each module carries one archimedean step.
The file's overview is in `WhiteheadLemma4Reduction.lean`. Statement and proof unchanged.

Archimedean step: T3 half_sqrt_le_norm_tsum_whiteheadGauss
-/

namespace QOU.Knot.FigureEightVolume
open Real _root_.MathlibExt

/-- **The chirp cannot cancel (sorry-free):** `‖Σ_{n∈ℤ} G(n)‖ ≥ √N/2` for `N ≥ 16`. -/
theorem half_sqrt_le_norm_tsum_whiteheadGauss {N : ℕ} (hN : 16 ≤ N) :
    Real.sqrt N / 2 ≤ ‖∑' n : ℤ, whiteheadGauss N n‖ := by
  have hN0 : 0 < N := by omega
  have hNpos : (0:ℝ) < N := by exact_mod_cast hN0
  have hN16 : (16:ℝ) ≤ N := by exact_mod_cast hN
  have hre : 0 < (whiteheadGaussParam N).re := by
    rw [whiteheadGaussParam_re hN0]; positivity
  have hξ : |(-(1 / (4 * (N : ℝ))))| ≤ 1 / 2 := by
    rw [abs_neg, abs_of_pos (by positivity)]
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]; linarith
  have h := norm_tsum_cgaussTerm_ge hre ((N : ℝ) / 2) _ hξ
  rw [whiteheadGaussParam_inv_re hN0] at h
  have hpi := Real.pi_pos
  have hpi4 := Real.pi_le_four
  have hpi3 := Real.pi_gt_three
  -- the dual `m = 0` term is at least `3/4`
  have h0 : (3:ℝ) / 4 ≤ Real.exp (-(π * N) * (-(1 / (4 * (N : ℝ)))) ^ 2) := by
    have harg : -(π * N) * (-(1 / (4 * (N : ℝ)))) ^ 2 = -(π / (16 * N)) := by
      field_simp; ring
    rw [harg]
    have := Real.add_one_le_exp (-(π / (16 * N)))
    have hsmall : π / (16 * N) ≤ 1 / 4 := by
      rw [div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
    linarith
  -- the other dual terms are at most `1/6`
  set q := Real.exp (-(π * N) / 4) with hq
  have hq0 : 0 < q := Real.exp_pos _
  have hq13 : q ≤ 1 / 13 := by
    have he := Real.add_one_le_exp (π * N / 4)
    have hqe : q * Real.exp (π * N / 4) = 1 := by
      rw [hq, ← Real.exp_add]; ring_nf; exact Real.exp_zero
    have : (13:ℝ) ≤ Real.exp (π * N / 4) := by nlinarith
    nlinarith
  have hrest : 2 * q / (1 - q) ≤ 1 / 6 := by
    rw [div_le_div_iff₀ (by linarith) (by norm_num)]; linarith
  have hbr : (1:ℝ) / 2 ≤ Real.exp (-(π * N) * (-(1 / (4 * (N : ℝ)))) ^ 2)
      - 2 * q / (1 - q) := by linarith
  have hinv := sqrt_le_inv_norm_cpow_half hN0
  calc Real.sqrt N / 2 = Real.sqrt N * (1 / 2) := by ring
    _ ≤ ‖whiteheadGaussParam N ^ (1 / 2 : ℂ)‖⁻¹
          * (Real.exp (-(π * N) * (-(1 / (4 * (N : ℝ)))) ^ 2) - 2 * q / (1 - q)) :=
        mul_le_mul hinv hbr (by norm_num) (by positivity)
    _ ≤ _ := h

end QOU.Knot.FigureEightVolume
