import QOU.Transcendental.MathlibExt.MedianSum.CuspDecay.RpowLeExp

/-!
# Decay of a cusp form in a cone at a cusp

A function on the upper half-plane which decays like `e^{-2πy}` at `i∞`, and like
`|t|^{-k} e^{-2πy'}`, `y' = Im(-1/(c²t))`, near `0`, satisfies `RayDecay`.

Archimedean step: T2 rayDecay_of_two_cusps
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- Decay in the cones at `0` from the decay at the two ends. -/
theorem rayDecay_of_two_cusps {G : ℂ → ℂ} (hG : ∀ t : ℂ, 0 < t.im → DifferentiableAt ℂ G t)
    {C₁ C₂ k c : ℝ} (hc : 0 < c) (hC₁ : 0 ≤ C₁) (hC₂ : 0 ≤ C₂)
    (h1 : ∀ t : ℂ, 1 ≤ t.im → ‖G t‖ ≤ C₁ * Real.exp (-(2 * Real.pi * t.im)))
    (h2 : ∀ t : ℂ, t ≠ 0 → 1 ≤ t.im / (c * ‖t‖ ^ 2) →
      ‖G t‖ ≤ C₂ * ‖t‖⁻¹ ^ k * Real.exp (-(2 * Real.pi * (t.im / (c * ‖t‖ ^ 2))))) :
    RayDecay G := by
  refine ⟨hG, fun δ hδ => ?_⟩
  have hpi := Real.pi_pos
  set R : ℝ := max (1 / δ) 1 with hR
  set r : ℝ := min (δ / c) 1 with hr
  have hR0 : 0 < R := lt_max_of_lt_right one_pos
  have hr0 : 0 < r := lt_min (by positivity) one_pos
  obtain ⟨K, hK, hK'⟩ := rpow_le_exp k (show 0 < Real.pi * δ / c by positivity)
  set ε : ℝ := min (Real.pi * δ) (Real.pi * δ / c) with hε
  have hε0 : 0 < ε := lt_min (by positivity) (by positivity)
  have hcomp : IsCompact {t : ℂ | ‖t‖ ≤ R ∧ r ≤ ‖t‖ ∧ δ * ‖t‖ ≤ t.im} := by
    refine Metric.isCompact_of_isClosed_isBounded ?_ ?_
    · exact (isClosed_le continuous_norm continuous_const).inter
        ((isClosed_le continuous_const continuous_norm).inter
          (isClosed_le (continuous_const.mul continuous_norm) continuous_im))
    · exact (Metric.isBounded_closedBall (x := (0 : ℂ)) (r := R)).subset fun t ht =>
        mem_closedBall_zero_iff.2 ht.1
  obtain ⟨M, hM⟩ := hcomp.bddAbove_image (f := fun t => ‖G t‖) fun t ht =>
    (hG t (lt_of_lt_of_le (mul_pos hδ (hr0.trans_le ht.2.1))
        ht.2.2)).continuousAt.norm.continuousWithinAt
  refine ⟨C₁ * Real.exp ε + C₂ * K * Real.exp ε + |M| * Real.exp (ε * (R + r⁻¹)), ε, hε0,
    fun t ht0 ht => ?_⟩
  have hn : 0 < ‖t‖ := norm_pos_iff.2 ht0
  have hni : 0 < ‖t‖⁻¹ := inv_pos.2 hn
  have p1 : 0 ≤ C₁ * Real.exp ε := by positivity
  have p2 : 0 ≤ C₂ * K * Real.exp ε := by positivity
  have p3 : 0 ≤ |M| * Real.exp (ε * (R + r⁻¹)) := by positivity
  set E := Real.exp (-ε * (‖t‖ + ‖t‖⁻¹)) with hE
  have hE0 : 0 < E := Real.exp_pos _
  rcases le_total R ‖t‖ with hRt | hRt
  · -- near `i∞`
    have e1 : 1 ≤ ‖t‖ := (le_max_right _ _).trans hRt
    have e2 : 1 ≤ t.im := by
      have := (le_max_left _ _).trans hRt
      rw [div_le_iff₀ hδ] at this
      linarith
    have e3 : ‖t‖⁻¹ ≤ 1 := inv_le_one_of_one_le₀ e1
    have e4 : Real.exp (-(2 * Real.pi * t.im)) ≤ Real.exp ε * E := by
      rw [hE, ← Real.exp_add]
      refine Real.exp_le_exp.2 ?_
      have : ε ≤ Real.pi * δ := min_le_left _ _
      nlinarith [mul_le_mul_of_nonneg_left ht hpi.le, mul_le_mul_of_nonneg_right this hn.le,
        mul_le_mul_of_nonneg_left e3 hε0.le, mul_pos hpi (mul_pos hδ hn)]
    calc ‖G t‖ ≤ C₁ * (Real.exp ε * E) := (h1 t e2).trans (by gcongr)
      _ ≤ _ := by nlinarith
  rcases le_total ‖t‖ r with hrt | hrt
  · -- near `0`
    have e1 : ‖t‖ ≤ 1 := hrt.trans (min_le_right _ _)
    have e2 : 1 ≤ ‖t‖⁻¹ := (one_le_inv₀ hn).2 e1
    have e3 : δ / c * ‖t‖⁻¹ ≤ t.im / (c * ‖t‖ ^ 2) := by
      rw [le_div_iff₀ (by positivity)]
      calc _ = δ * ‖t‖ := by field_simp
        _ ≤ _ := ht
    have e4 : 1 ≤ δ / c * ‖t‖⁻¹ := by
      rw [← div_eq_mul_inv, le_div_iff₀ hn, one_mul]; exact hrt.trans (min_le_left _ _)
    have e5 := h2 t ht0 (e4.trans e3)
    have e6 : ‖t‖⁻¹ ^ k * Real.exp (-(2 * Real.pi * (t.im / (c * ‖t‖ ^ 2)))) ≤
        K * (Real.exp ε * E) := by
      calc _ ≤ K * Real.exp (Real.pi * δ / c * ‖t‖⁻¹) *
            Real.exp (-(2 * Real.pi * (δ / c * ‖t‖⁻¹))) := by
            gcongr
            exact hK' _ e2
        _ = K * Real.exp (-(Real.pi * δ / c * ‖t‖⁻¹)) := by
            rw [mul_assoc, ← Real.exp_add]; congr 2; ring
        _ ≤ _ := by
            rw [hE, ← Real.exp_add]
            gcongr
            have : ε ≤ Real.pi * δ / c := min_le_right _ _
            nlinarith [mul_le_mul_of_nonneg_right this hni.le, mul_le_mul_of_nonneg_left e1 hε0.le]
    calc ‖G t‖ ≤ C₂ * (K * (Real.exp ε * E)) := by
          refine e5.trans ?_; rw [mul_assoc]; gcongr
      _ ≤ _ := by nlinarith
  · -- between
    have e1 : ‖G t‖ ≤ |M| := (hM ⟨t, ⟨hRt, hrt, ht⟩, rfl⟩).trans (le_abs_self M)
    have e2 : 1 ≤ Real.exp (ε * (R + r⁻¹)) * E := by
      rw [hE, ← Real.exp_add, ← Real.exp_zero]
      refine Real.exp_le_exp.2 ?_
      have : ‖t‖⁻¹ ≤ r⁻¹ := inv_anti₀ hr0 hrt
      nlinarith
    calc ‖G t‖ ≤ |M| * (Real.exp (ε * (R + r⁻¹)) * E) :=
          e1.trans (le_mul_of_one_le_right (abs_nonneg _) e2)
      _ ≤ _ := by nlinarith

end MathlibExt.MedianSum
