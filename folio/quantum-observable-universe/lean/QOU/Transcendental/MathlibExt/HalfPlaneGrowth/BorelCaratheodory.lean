import Mathlib.Analysis.Complex.Schwarz

/-!
# The Borel–Carathéodory bound

A holomorphic function on a disc is bounded on a smaller disc by its value at the centre and an
upper bound for its real part. The proof applies the Schwarz lemma to `F/(4B - F)`,
`F = f - f(c)`.

Step of `QOU.Transcendental.MathlibExt.HalfPlaneGrowth`; bean qou-pddf.

Archimedean step: T2 borel_caratheodory
-/

set_option autoImplicit false

namespace HalfPlaneGrowth

open Filter Topology Set Complex Metric

/-- **The Borel–Carathéodory bound.** -/
theorem borel_caratheodory {f : ℂ → ℂ} {c z : ℂ} {R ρ A : ℝ} (hf : DifferentiableOn ℂ f (ball c R))
    (hA : ∀ w ∈ ball c R, (f w).re ≤ A) (hc : ‖f c‖ ≤ A) (hρ : ρ < R) (hz : dist z c ≤ ρ) :
    ‖f z‖ ≤ 4 * A * R / (R - ρ) := by
  have hρ0 : 0 ≤ ρ := dist_nonneg.trans hz
  have hR : 0 < R := hρ0.trans_lt hρ
  have hd : 0 < R - ρ := by linarith
  have hA0 : 0 ≤ A := (norm_nonneg _).trans hc
  refine le_of_forall_pos_le_add fun ε hε => ?_
  -- work with a strict bound `B > A`
  obtain ⟨B, hAB, hB⟩ : ∃ B, A < B ∧ 4 * B * R / (R - ρ) ≤ 4 * A * R / (R - ρ) + ε := by
    refine ⟨A + ε * (R - ρ) / (4 * R), by linarith [show 0 < ε * (R - ρ) / (4 * R) by positivity],
      le_of_eq ?_⟩
    field_simp
  refine le_trans ?_ hB
  have hB0 : 0 < B := hA0.trans_lt hAB
  set F : ℂ → ℂ := fun w => f w - f c
  have hF : ∀ w ∈ ball c R, (F w).re < 2 * B := fun w hw => by
    have h1 := hA w hw
    have h2 := (abs_le.1 (abs_re_le_norm (f c))).1
    simp only [F, sub_re]; linarith
  have hne : ∀ w ∈ ball c R, (4 * B : ℂ) - F w ≠ 0 := fun w hw h => by
    have := congrArg re h
    have h3 := hF w hw
    have e : ((4 : ℂ) * (B : ℂ)).re = 4 * B := by simp
    rw [sub_re, e, zero_re] at this
    linarith
  have hg : DifferentiableOn ℂ (fun w => F w / (4 * B - F w)) (ball c R) :=
    (hf.sub_const _).div ((differentiableOn_const _).sub (hf.sub_const _)) hne
  have hmaps : MapsTo (fun w => F w / (4 * B - F w)) (ball c R)
      (ball ((fun w => F w / (4 * B - F w)) c) 1) := fun w hw => by
    have h0 : F c = 0 := by simp [F]
    simp only [h0, zero_div, mem_ball_zero_iff, norm_div]
    rw [div_lt_one (norm_pos_iff.2 (hne w hw)), ← sq_lt_sq₀ (norm_nonneg _) (norm_nonneg _),
      ← normSq_eq_norm_sq, ← normSq_eq_norm_sq, normSq_apply, normSq_apply]
    have h3 := hF w hw
    simp only [sub_re, mul_re, re_ofNat, ofReal_re, im_ofNat, ofReal_im, mul_zero, sub_zero, sub_im,
      mul_im, zero_mul, add_zero, zero_sub]
    nlinarith
  have hzb : z ∈ ball c R := mem_ball.2 (hz.trans_lt hρ)
  have hs := dist_le_div_mul_dist_of_mapsTo_ball hg (hmaps.mono_right Metric.ball_subset_closedBall) hzb
  have h0 : F c = 0 := by simp [F]
  simp only [h0, zero_div, dist_zero_right] at hs
  set g := F z / (4 * B - F z)
  have hgρ : ‖g‖ ≤ ρ / R := hs.trans (by rw [one_div, inv_mul_eq_div]; gcongr)
  have hFz : F z * (1 + g) = 4 * B * g := by
    have := hne z hzb
    simp only [g]; field_simp; ring
  have hn : ‖F z‖ * (1 - ρ / R) ≤ 4 * B * (ρ / R) := by
    have h1 : 1 - ρ / R ≤ ‖1 + g‖ := by
      have := norm_sub_norm_le (1 : ℂ) (-g)
      rw [norm_one, norm_neg, sub_neg_eq_add] at this; linarith
    calc ‖F z‖ * (1 - ρ / R) ≤ ‖F z‖ * ‖1 + g‖ := by gcongr
      _ = ‖4 * (B : ℂ) * g‖ := by rw [← norm_mul, hFz]
      _ = 4 * B * ‖g‖ := by simp [abs_of_pos hB0]
      _ ≤ _ := by gcongr
  have hn' : ‖F z‖ * (R - ρ) ≤ 4 * B * ρ := by
    have := mul_le_mul_of_nonneg_right hn hR.le
    field_simp at this; linarith
  have : ‖f z‖ ≤ ‖F z‖ + ‖f c‖ := by simpa [F] using norm_add_le (f z - f c) (f c)
  rw [le_div_iff₀ hd]
  nlinarith

end HalfPlaneGrowth
