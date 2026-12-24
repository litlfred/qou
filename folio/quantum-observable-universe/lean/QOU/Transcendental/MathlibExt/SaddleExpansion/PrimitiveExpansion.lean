import QOU.Transcendental.MathlibExt.SaddleExpansion.ExpLeInvPow
import QOU.Transcendental.MathlibExt.SaddleExpansion.SegmentExpansion
import QOU.Transcendental.MathlibExt.SaddleExpansion.VerticalSegment

/-!
# The Gaussian saddle point with a holomorphic amplitude

Bean qou-vlow. Go from `A` vertically to `Re A`, along the real axis to `Re B`, and vertically to `B`.
The vertical pieces are exponentially small and the real piece has the expansion of Watson's lemma.

Archimedean step: T3 exists_norm_primitive_sub_le
-/

set_option autoImplicit false

namespace GaussianSaddle

open Filter Topology MeasureTheory Set Complex

/-- **The Gaussian saddle point with a holomorphic amplitude.** Let `g` be holomorphic on the disc of
radius `R`, with Taylor coefficients `p j` at `0`, and let `A`, `B` in the disc satisfy
`Re A < 0 < Re B`, `Re A² > 0`, `Re B² > 0`. Any primitive `F` of `exp (-t² w²) g w` on the disc has

`F B - F A = ∑_{j<m} (∫ x^j exp (-x²)) p_j / t^(j+1) + O(1/t^(m+1))`, for `t ≥ 1`,

with a constant that depends on `g`, `A`, `B`, `m` only. -/
theorem exists_norm_primitive_sub_le {R : ℝ} {g : ℂ → ℂ}
    (hg : DifferentiableOn ℂ g (Metric.ball 0 R)) {A B : ℂ} (hA : A ∈ Metric.ball (0 : ℂ) R)
    (hB : B ∈ Metric.ball (0 : ℂ) R) (hA0 : A.re < 0) (hB0 : 0 < B.re) (hA2 : 0 < (A ^ 2).re)
    (hB2 : 0 < (B ^ 2).re) {p : ℕ → ℂ} (m : ℕ)
    (hT : (fun w : ℂ => g w - ∑ j ∈ Finset.range m, w ^ j * p j) =O[𝓝 0] fun w => ‖w‖ ^ m) :
    ∃ C, 0 ≤ C ∧ ∀ t : ℝ, 1 ≤ t → ∀ F : ℂ → ℂ,
      (∀ w ∈ Metric.ball (0 : ℂ) R, HasDerivAt F (cexp (-(t : ℂ) ^ 2 * w ^ 2) * g w) w) →
      ‖F B - F A - ∑ j ∈ Finset.range m, (t ^ (1 + j))⁻¹ • ((moment j : ℂ) * p j)‖
        ≤ C * (t ^ (1 + m))⁻¹ := by
  -- everything happens in a closed disc inside the open one, where `g` is bounded
  set r := max ‖A‖ ‖B‖ with hr
  have hrR : r < R := max_lt (mem_ball_zero_iff.1 hA) (mem_ball_zero_iff.1 hB)
  have hsub : Metric.closedBall (0 : ℂ) r ⊆ Metric.ball 0 R := Metric.closedBall_subset_ball hrR
  obtain ⟨G, hG⟩ := (isCompact_closedBall (0 : ℂ) r).exists_bound_of_continuousOn
    (hg.continuousOn.mono hsub)
  have hvert : ∀ D : ℂ, ‖D‖ ≤ r → ∀ s ∈ Icc (0 : ℝ) 1, ‖g (D.re + s * D.im * I)‖ ≤ G := by
    intro D hD s hs
    refine hG _ (mem_closedBall_zero_iff.2 (le_trans ?_ hD))
    rw [Complex.norm_def, Complex.norm_def]
    refine Real.sqrt_le_sqrt ?_
    simp only [normSq_apply]
    simp
    have : s * s ≤ 1 := by nlinarith [hs.1, hs.2]
    nlinarith [mul_self_nonneg D.im]
  have hreal : ∀ x ∈ Icc A.re B.re, (x : ℂ) ∈ Metric.closedBall (0 : ℂ) r := by
    intro x hx
    rw [mem_closedBall_zero_iff, Complex.norm_real, Real.norm_eq_abs, abs_le]
    have h1 := (abs_le.1 ((abs_re_le_norm A).trans (le_max_left _ ‖B‖))).1
    have h2 := (abs_le.1 ((abs_re_le_norm B).trans (le_max_right ‖A‖ _))).2
    exact ⟨h1.trans hx.1, hx.2.trans h2⟩
  have hgr : ContinuousOn (fun x : ℝ => g x) (Icc A.re B.re) :=
    (hg.continuousOn.mono hsub).comp continuous_ofReal.continuousOn hreal
  obtain ⟨C₁, hC₁, h1⟩ := exists_norm_segment_sub_le (p := p) hA0 hB0 m hgr
    (fun x hx => hG _ (hreal x hx)) (by
      have := hT.comp_tendsto (k := fun x : ℝ => (x : ℂ)) (l' := 𝓝 0)
        (by simpa using (continuous_ofReal.tendsto (0 : ℝ)))
      simpa [Function.comp_def] using this)
  obtain ⟨C₂, hC₂, h2⟩ := exists_exp_le_inv_pow hA2 (1 + m)
  obtain ⟨C₃, hC₃, h3⟩ := exists_exp_le_inv_pow hB2 (1 + m)
  have hG0 : 0 ≤ G := (norm_nonneg _).trans
    (hG 0 (Metric.mem_closedBall_self ((norm_nonneg A).trans (le_max_left _ ‖B‖))))
  refine ⟨C₁ + C₂ * (G * |A.im|) + C₃ * (G * |B.im|), by positivity, fun t ht F hF => ?_⟩
  have ht0 : 0 < t := one_pos.trans_le ht
  have hF' : ∀ w ∈ Metric.ball (0 : ℂ) R,
      HasDerivAt F (cexp (-((t ^ 2 : ℝ) : ℂ) * w ^ 2) * g w) w := by
    simpa only [ofReal_pow] using hF
  have vA := norm_vertical_le (sq_nonneg t) hA (hvert A (le_max_left _ _)) hF'
  have vB := norm_vertical_le (sq_nonneg t) hB (hvert B (le_max_right _ _)) hF'
  have hseg : ∫ x in A.re..B.re, cexp (-(t : ℂ) ^ 2 * x ^ 2) * g x = F B.re - F A.re := by
    have hle : A.re ≤ B.re := (hA0.trans hB0).le
    refine intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun x : ℝ => F x)
      (fun x hx => (hF x (hsub (hreal x (by rwa [uIcc_of_le hle] at hx)))).comp_ofReal) ?_
    refine ContinuousOn.intervalIntegrable ?_
    rw [uIcc_of_le hle]
    exact ContinuousOn.mul (by fun_prop) hgr
  have h4 := h1 t ht0
  rw [hseg] at h4
  set S := ∑ j ∈ Finset.range m, (t ^ (1 + j))⁻¹ • ((moment j : ℂ) * p j)
  have e : F B - F A - S = (F B.re - F A.re - S) - (F A - F A.re) + (F B - F B.re) := by ring
  have wA : ‖F A - F A.re‖ ≤ C₂ * (G * |A.im|) * (t ^ (1 + m))⁻¹ := by
    refine vA.trans ?_
    calc _ = Real.exp (-t ^ 2 * (A ^ 2).re) * (G * |A.im|) := by ring
      _ ≤ C₂ * (t ^ (1 + m))⁻¹ * (G * |A.im|) := by gcongr; exact h2 t ht
      _ = _ := by ring
  have wB : ‖F B - F B.re‖ ≤ C₃ * (G * |B.im|) * (t ^ (1 + m))⁻¹ := by
    refine vB.trans ?_
    calc _ = Real.exp (-t ^ 2 * (B ^ 2).re) * (G * |B.im|) := by ring
      _ ≤ C₃ * (t ^ (1 + m))⁻¹ * (G * |B.im|) := by gcongr; exact h3 t ht
      _ = _ := by ring
  rw [e]
  refine (norm_add_le _ _).trans ((add_le_add ((norm_sub_le _ _).trans (add_le_add h4 wA)) wB).trans_eq ?_)
  ring

end GaussianSaddle
