import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.OnAxis.JonesEqSumF

/-!
# The limit on the imaginary axis: `exists_topAngle`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `exists_topAngle`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo cLiTwoExt)
open BlochWignerLobachevsky (Cl_2_neg)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41)

namespace MathlibExt.MurakamiYokota

/-- The saddle point for imaginary `u`. -/
theorem exists_topAngle : ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 10 ∧ ∀ b : ℝ, b ≠ 0 → |b| < ε →
    TopAngle b (saddle (b * I)).im ∧ (saddle (b * I)).re = 0 ∧
      0 < rateC (b * I) (saddle (b * I)) := by
  have htop : 0 < topRate := div_pos Cl_2_pi_div_three_pos Real.pi_pos
  obtain ⟨ε₁, hε₁, h1⟩ := exists_near htop
  have h2 : ∀ᶠ u in 𝓝 (0 : ℂ), ‖phiC u + (Real.pi / 3 : ℝ) * I‖ < min ε₁ (1 / 10) := by
    have : ContinuousAt (fun u => ‖phiC u + (Real.pi / 3 : ℝ) * I‖) 0 :=
      (analyticAt_phiC.continuousAt.add_const ((Real.pi / 3 : ℝ) * I)).norm
    simp only [ContinuousAt, phiC_zero, neg_add_cancel, norm_zero] at this
    exact this.eventually (gt_mem_nhds (lt_min hε₁ (by norm_num)))
  obtain ⟨ε₂, hε₂, h3⟩ := Metric.eventually_nhds_iff_ball.1 h2
  refine ⟨min ε₁ (min ε₂ (1 / 10)), by positivity,
    (min_le_right _ _).trans (min_le_right _ _), fun b hb0 hb => ?_⟩
  simp only [lt_min_iff] at hb
  obtain ⟨b1, b2, b3⟩ := hb
  have hn : ‖(b * I : ℂ)‖ = |b| := by simp
  have h4 := lt_min_iff.1 (h3 (b * I) (by rw [mem_ball_zero_iff, hn]; exact b2))
  have hre : (saddle (b * I)).re = 0 := by
    have := phiC_re_eq_zero (b := b) (by linarith)
    simp [saddle, this]
  have hs : saddle (b * I) - (5 * Real.pi / 3 : ℝ) * I = phiC (b * I) + (Real.pi / 3 : ℝ) * I := by
    rw [saddle]; push_cast; ring
  refine ⟨⟨hb0, b3.le, ?_, ?_⟩, hre, ?_⟩
  · have := (abs_im_le_norm (saddle (b * I) - (5 * Real.pi / 3 : ℝ) * I))
    rw [hs] at this
    rw [← hs] at this
    refine le_trans (le_of_eq ?_) (this.trans (hs ▸ h4.2.le))
    simp
  · have hc : cosh (saddle (b * I)) = cosh (b * I) - 1 / 2 := by
      rw [← cosh_phiC, saddle, Complex.cosh, Complex.cosh, neg_add, Complex.exp_periodic,
        Complex.exp_add (-phiC _), Complex.exp_neg (2 * Real.pi * I), Complex.exp_two_pi_mul_I,
        inv_one, mul_one]
    have e : saddle (b * I) = ((saddle (b * I)).im : ℂ) * I := by
      apply Complex.ext <;> simp [hre]
    rw [e, Complex.cosh_mul_I, Complex.cosh_mul_I] at hc
    have h5 := congrArg Complex.re hc
    rw [Complex.sub_re, ← Complex.ofReal_cos, ← Complex.ofReal_cos, Complex.ofReal_re,
      Complex.ofReal_re] at h5
    rw [h5]; norm_num
  · have := h1 (b * I) (saddle (b * I)) (by rw [hn]; exact b1) (by rw [hre]; simp)
      (by rw [hs]; exact h4.1)
    linarith

end MathlibExt.MurakamiYokota
