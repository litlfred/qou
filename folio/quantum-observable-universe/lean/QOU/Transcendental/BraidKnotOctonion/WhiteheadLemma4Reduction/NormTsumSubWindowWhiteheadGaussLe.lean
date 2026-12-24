import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma4Reduction.HalfSqrtLeNormTsumWhiteheadGauss

/-!
# `WhiteheadLemma4Reduction`, step 6 of 10: `norm_tsum_sub_window_whiteheadGauss_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma4Reduction` so that each module carries one archimedean step.
The file's overview is in `WhiteheadLemma4Reduction.lean`. Statement and proof unchanged.

Archimedean step: T3 norm_tsum_sub_window_whiteheadGauss_le
-/

namespace QOU.Knot.FigureEightVolume
open Real _root_.MathlibExt

/-- **Outside `[0, N)` the chirped Gaussian is exponentially small.** -/
theorem norm_tsum_sub_window_whiteheadGauss_le {N : ℕ} (hN : 0 < N) :
    ‖(∑' n : ℤ, whiteheadGauss N n) - ∑ n ∈ whiteheadWindow N, whiteheadGauss N n‖
      ≤ Real.exp (-(π * N / 16))
        * (1 + 2 * Real.exp (-(π / 16)) / (1 - Real.exp (-(π / 16)))) := by
  have hNpos : (0:ℝ) < N := by exact_mod_cast hN
  have hpi := Real.pi_pos
  have hre : 0 < (whiteheadGaussParam N).re := by
    rw [whiteheadGaussParam_re hN]; positivity
  set r := Real.exp (-(π / 16)) with hr
  have hr0 : 0 ≤ r := (Real.exp_pos _).le
  have hr1 : r < 1 := by
    rw [hr]
    calc Real.exp (-(π / 16)) < Real.exp 0 := Real.exp_lt_exp.mpr (by linarith)
      _ = 1 := Real.exp_zero
  have hg := (MathlibExt.hasSum_int_geometric hr0 hr1).mul_left
    (Real.exp (-(π * N / 16)))
  refine norm_tsum_sub_finset_sum_le (summable_cgaussTerm hre _ _) _ hg
    (fun n => by positivity) (fun n hn => ?_)
  -- `n ∉ [0, N)`: `n < 0` or `n ≥ N`
  have hout : n < 0 ∨ (N : ℤ) ≤ n := by
    by_contra hc
    push_neg at hc
    apply hn
    unfold whiteheadWindow
    rw [Finset.mem_map]
    refine ⟨n.toNat, Finset.mem_range.mpr (by omega), ?_⟩
    simp only [Nat.castEmbedding_apply]
    omega
  rw [norm_cgaussTerm, whiteheadGaussParam_re hN, hr, ← Real.exp_nat_mul,
    ← Real.exp_add]
  apply Real.exp_le_exp.mpr
  have hcast : ((n.natAbs : ℕ) : ℝ) = |(n : ℝ)| := by
    rw [Nat.cast_natAbs]; push_cast; rfl
  rw [hcast]
  set d := (n : ℝ) - (N : ℝ) / 2 with hd
  -- `d² ≥ N²/8 + N|n|/8`
  have hkey : (N : ℝ) ^ 2 / 8 + (N : ℝ) * |(n : ℝ)| / 8 ≤ d ^ 2 := by
    rcases hout with h | h
    · have hn' : (n : ℝ) < 0 := by exact_mod_cast h
      rw [abs_of_neg hn']
      nlinarith
    · have hn' : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast h
      rw [abs_of_nonneg (by linarith)]
      nlinarith
  have : π * (N : ℝ) / 16 + π * |(n : ℝ)| / 16 ≤ π * (1 / (2 * N)) * d ^ 2 := by
    have h2 : π * (1 / (2 * (N:ℝ))) * d ^ 2 = π * d ^ 2 / (2 * N) := by ring
    rw [h2, le_div_iff₀ (by positivity)]
    nlinarith [mul_le_mul_of_nonneg_left hkey hpi.le]
  nlinarith

end QOU.Knot.FigureEightVolume
