import QOU.Transcendental.MathlibExt.EisensteinHalf.Tau.NormTauLeConst

/-!
# A double series over a quadrant: `exists_lower`

A step of `Tau`.

Archimedean step: T2 exists_lower
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.EisensteinHalf

/-- The points `c s + i x`, `s, x ≥ 0`, stay away from `0`, uniformly near `c₀`. -/
theorem exists_lower {c₀ : ℂ} (h : c₀ ∈ cutImag) : ∃ d : ℝ, 0 < d ∧ d ≤ 1 ∧ ∀ c : ℂ, ‖c - c₀‖ ≤ d →
    ∀ s x : ℝ, 0 ≤ s → 0 ≤ x → d * (s + x) ≤ ‖c * s + I * x‖ := by
  obtain ⟨y, hy, hmin⟩ := isCompact_Icc.exists_isMinOn (nonempty_Icc.2 zero_le_one)
    (f := fun y : ℝ => ‖c₀ * y + I * (1 - y : ℝ)‖) (by fun_prop : Continuous _).continuousOn
  set M := ‖c₀ * y + I * (1 - y : ℝ)‖ with hM
  have hM0 : 0 < M := by
    refine norm_pos_iff.2 fun h0 => ?_
    have h1 := congrArg re h0
    have h2 := congrArg im h0
    simp at h1 h2
    rcases h with h | h
    · rw [h1.resolve_left h] at h2; simp at h2
    · nlinarith [hy.1, hy.2, mul_nonneg h.le hy.1]
  refine ⟨min (M / 2) 1, by positivity, min_le_right _ _, fun c hc s x hs hx => ?_⟩
  have hd : min (M / 2) 1 ≤ M / 2 := min_le_left _ _
  rcases (add_nonneg hs hx).eq_or_lt with h0 | h0
  · rw [← h0, mul_zero]; exact norm_nonneg _
  have h1 := hmin (show s / (s + x) ∈ Icc (0 : ℝ) 1 from
    ⟨by positivity, by rw [div_le_one h0]; linarith⟩)
  have h2 : c₀ * s + I * x = ((s + x : ℝ) : ℂ) * (c₀ * ((s / (s + x) : ℝ) : ℂ) +
      I * ((1 - s / (s + x) : ℝ) : ℂ)) := by
    have : ((s + x : ℝ) : ℂ) ≠ 0 := by exact_mod_cast h0.ne'
    push_cast at this ⊢; field_simp; ring
  have h3 : (s + x) * M ≤ ‖c₀ * s + I * x‖ := by
    rw [h2, norm_mul, Complex.norm_real, Real.norm_of_nonneg h0.le]
    exact mul_le_mul_of_nonneg_left h1 h0.le
  have h4 : ‖c₀ * s + I * x‖ ≤ ‖c * s + I * x‖ + ‖c - c₀‖ * s := by
    have := norm_sub_le (c * s + I * x) ((c - c₀) * s)
    rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hs] at this
    convert this using 2; ring
  have h5 : ‖c - c₀‖ * s ≤ M / 2 * s := by gcongr; exact hc.trans hd
  have h6 : min (M / 2) 1 * (s + x) ≤ M / 2 * (s + x) := by gcongr
  nlinarith

end MathlibExt.EisensteinHalf
