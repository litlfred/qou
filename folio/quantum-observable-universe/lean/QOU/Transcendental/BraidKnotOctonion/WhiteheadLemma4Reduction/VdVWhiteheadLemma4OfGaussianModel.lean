import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma4Reduction.WhiteheadLinkMajorantEq

/-!
# `WhiteheadLemma4Reduction`, step 10 of 10: `vdVWhiteheadLemma4_of_gaussianModel`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma4Reduction` so that each module carries one archimedean step.
The file's overview is in `WhiteheadLemma4Reduction.lean`. Statement and proof unchanged.

Archimedean step: T3 vdVWhiteheadLemma4_of_gaussianModel
-/

namespace QOU.Knot.FigureEightVolume
open Real _root_.MathlibExt

/-- **vdV Lemma 4 for the Whitehead link, from the phase-free Gaussian model
    (sorry-free, conditional on `WhiteheadOuterGaussianModel` only).**
    The Fresnel phases cost at most `N²`. -/
theorem vdVWhiteheadLemma4_of_gaussianModel [WhiteheadOuterGaussianModel] :
    VdVWhiteheadLemma4 := by
  refine ⟨⟨2, ?_⟩⟩
  obtain ⟨A, hA⟩ := WhiteheadOuterGaussianModel.model
  have hpi := Real.pi_pos
  -- the tail constant is eventually below `1/8`
  set r := Real.exp (-(π / 16))
  set C := 1 + 2 * r / (1 - r)
  have htend : Filter.Tendsto (fun N : ℕ => C * Real.exp (-(π * N / 16)))
      Filter.atTop (nhds (C * 0)) := by
    refine Filter.Tendsto.const_mul C ?_
    have h1 : Filter.Tendsto (fun N : ℕ => π / 16 * (N : ℝ)) Filter.atTop Filter.atTop :=
      Filter.Tendsto.const_mul_atTop (by positivity) tendsto_natCast_atTop_atTop
    have h2 := Real.tendsto_exp_neg_atTop_nhds_zero.comp h1
    refine h2.congr (fun N => ?_)
    simp only [Function.comp]
    congr 1; ring
  have hev := htend.eventually (Iic_mem_nhds (by norm_num : C * 0 < 1 / 8))
  filter_upwards [hA, hev, Filter.eventually_ge_atTop 16] with N ⟨hApos, hmod⟩ htail hN
  have hN0 : 0 < N := by omega
  have hNpos : (0:ℝ) < N := by exact_mod_cast hN0
  have hN16 : (16:ℝ) ≤ N := by exact_mod_cast hN
  have htail' : C * Real.exp (-(π * N / 16)) ≤ 1 / 8 := htail
  set s := Real.sqrt (N : ℝ)
  have hs2 : s ^ 2 = N := Real.sq_sqrt hNpos.le
  have hs0 : 0 ≤ s := Real.sqrt_nonneg _
  have hs1 : 1 ≤ s := by nlinarith
  have hsN : s ≤ N := by nlinarith
  -- (1) the window Gaussian sum is at least `3√N/8`
  have hG : 3 * s / 8 ≤ ‖∑ n ∈ Finset.range N, whiteheadGauss N (n : ℤ)‖ := by
    have h1 := half_sqrt_le_norm_tsum_whiteheadGauss hN
    have h2 := norm_tsum_sub_window_whiteheadGauss_le hN0
    rw [sum_window_whiteheadGauss] at h2
    have h3 := norm_sub_norm_le (∑' n : ℤ, whiteheadGauss N n)
      (∑ n ∈ Finset.range N, whiteheadGauss N (n : ℤ))
    have h4 : Real.exp (-(π * N / 16)) * C ≤ 1 / 8 := by
      rw [mul_comm]; exact htail'
    have h5 := le_trans h2 h4
    linarith
  -- (2) the decomposition `Σ w·χ⁻¹ = A·e^{iNπ/8}·Σ G + Σ (w − A·profile)·χ⁻¹`
  set E := Complex.exp ((((N : ℝ) * π / 8 : ℝ) : ℂ) * Complex.I)
  have hE : ‖E‖ = 1 := Complex.norm_exp_ofReal_mul_I _
  have hdec : ∑ n ∈ Finset.range N,
        ((whiteheadOuterWeight N n : ℝ) : ℂ) * whiteheadLinkPhase N n
      = (A N : ℂ) * E * ∑ n ∈ Finset.range N, whiteheadGauss N (n : ℤ)
        + ∑ n ∈ Finset.range N,
            ((whiteheadOuterWeight N n - A N * whiteheadGaussianProfile N n : ℝ) : ℂ)
              * whiteheadLinkPhase N n := by
    rw [Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl (fun n _ => ?_)
    have := whiteheadLinkPhase_mul_profile hN0 n
    push_cast
    linear_combination (A N : ℂ) * this
  have herr : ‖∑ n ∈ Finset.range N,
        ((whiteheadOuterWeight N n - A N * whiteheadGaussianProfile N n : ℝ) : ℂ)
          * whiteheadLinkPhase N n‖ ≤ A N * s / 4 := by
    refine le_trans (norm_sum_le _ _) (le_trans (le_of_eq ?_) hmod)
    refine Finset.sum_congr rfl (fun n _ => ?_)
    rw [norm_mul, norm_whiteheadLinkPhase, mul_one, Complex.norm_real, Real.norm_eq_abs]
  have hmain : ‖(A N : ℂ) * E * ∑ n ∈ Finset.range N, whiteheadGauss N (n : ℤ)‖
      = A N * ‖∑ n ∈ Finset.range N, whiteheadGauss N (n : ℤ)‖ := by
    rw [norm_mul, norm_mul, hE, mul_one, Complex.norm_real, Real.norm_eq_abs,
      abs_of_pos hApos]
  -- (3) `‖J_N‖ ≥ A√N/8`
  have hJ : A N * s / 8 ≤ ‖whiteheadLinkKashaev N‖ := by
    rw [whiteheadLinkKashaev_eq, norm_mul, Complex.norm_exp_ofReal_mul_I, one_mul, hdec]
    have h3 := norm_sub_le ((A N : ℂ) * E * ∑ n ∈ Finset.range N, whiteheadGauss N (n : ℤ)
        + ∑ n ∈ Finset.range N,
            ((whiteheadOuterWeight N n - A N * whiteheadGaussianProfile N n : ℝ) : ℂ)
              * whiteheadLinkPhase N n)
      (∑ n ∈ Finset.range N,
            ((whiteheadOuterWeight N n - A N * whiteheadGaussianProfile N n : ℝ) : ℂ)
              * whiteheadLinkPhase N n)
    rw [add_sub_cancel_right, hmain] at h3
    nlinarith [mul_le_mul_of_nonneg_left hG hApos.le]
  -- (4) the majorant is at most `2·A·N`
  have hM : whiteheadLinkMajorant N ≤ 2 * A N * N := by
    rw [whiteheadLinkMajorant_eq]
    have hpt : ∀ n ∈ Finset.range N, whiteheadOuterWeight N n
        ≤ A N + |whiteheadOuterWeight N n - A N * whiteheadGaussianProfile N n| := by
      intro n _
      have h1 := whiteheadGaussianProfile_le_one N n
      have h2 := le_abs_self (whiteheadOuterWeight N n - A N * whiteheadGaussianProfile N n)
      nlinarith
    calc ∑ n ∈ Finset.range N, whiteheadOuterWeight N n
        ≤ ∑ n ∈ Finset.range N, (A N
            + |whiteheadOuterWeight N n - A N * whiteheadGaussianProfile N n|) :=
          Finset.sum_le_sum hpt
      _ = N * A N + ∑ n ∈ Finset.range N,
            |whiteheadOuterWeight N n - A N * whiteheadGaussianProfile N n| := by
          rw [Finset.sum_add_distrib]; simp
      _ ≤ N * A N + A N * s / 4 := by linarith
      _ ≤ 2 * A N * N := by nlinarith
  -- (5) `2AN ≤ N² · A√N/8`
  have hNN : 2 * A N * N ≤ (N : ℝ) ^ 2 * (A N * s / 8) := by
    have : (0:ℝ) ≤ A N * N * (N * s - 16) := by
      apply mul_nonneg (by positivity); nlinarith
    nlinarith
  calc whiteheadLinkMajorant N ≤ 2 * A N * N := hM
    _ ≤ (N : ℝ) ^ 2 * (A N * s / 8) := hNN
    _ ≤ (N : ℝ) ^ 2 * ‖whiteheadLinkKashaev N‖ :=
        mul_le_mul_of_nonneg_left hJ (by positivity)

end QOU.Knot.FigureEightVolume
