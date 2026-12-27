import QOU.Transcendental.MathlibExt.EisensteinHalf.Tau.SummableTerm

/-!
# A double series over a quadrant

`dbl c` is the sum of `τ(cm + ij)` over `m ≥ 1`, `j ≥ 0`, where `τ` is the error of the trapezoid
rule for `i / x`. The terms are `O((m + j)⁻³)`, so the sum is holomorphic off the ray `-i[0, ∞)`.

Archimedean step: T2 differentiableAt_dbl
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.EisensteinHalf

/-- The double series `Σ_{m ≥ 1, j ≥ 0} τ(cm + ij)`. -/
noncomputable def dbl (c : ℂ) : ℂ := ∑' q : ℕ × ℕ, tau (c * (q.1 + 1) + I * q.2)

/-- The double series is holomorphic off the ray `-i[0, ∞)`. -/
theorem differentiableAt_dbl {c₀ : ℂ} (h : c₀ ∈ cutImag) : DifferentiableAt ℂ dbl c₀ := by
  obtain ⟨d, hd, hd1, h1⟩ := exists_lower h
  have hmem : ∀ c ∈ Metric.ball c₀ d, ∀ q : ℕ × ℕ, c * (q.1 + 1) + I * q.2 ∈ cutImag := by
    intro c hc q
    by_contra h2
    have h2' : (c * (q.1 + 1) + I * q.2).re = 0 ∧ (c * (q.1 + 1) + I * q.2).im ≤ 0 :=
      ⟨not_not.1 fun h => h2 (.inl h), not_lt.1 fun h => h2 (.inr h)⟩
    set b := c * (q.1 + 1) + I * q.2 with hb
    have h3 := h1 c (mem_ball_iff_norm.1 hc).le (q.1 + 1) (q.2 + -b.im) (by positivity)
      (add_nonneg (by positivity) (by linarith [h2'.2]))
    have h4 : c * ((q.1 + 1 : ℝ) : ℂ) + I * ((q.2 + -b.im : ℝ) : ℂ) = 0 := by
      have : b = b.im * I := by apply Complex.ext <;> simp [h2'.1]
      push_cast
      linear_combination hb.symm + this
    rw [h4, norm_zero] at h3
    have : 0 < d * ((q.1 : ℝ) + 1 + (q.2 + -b.im)) := by
      have := h2'.2
      have := q.1.cast_nonneg (α := ℝ)
      have := q.2.cast_nonneg (α := ℝ)
      exact mul_pos hd (by linarith)
    linarith
  refine (differentiableOn_tsum_of_summable_norm (summable_majorant.mul_left _)
    (fun q c hc => ?_) Metric.isOpen_ball fun q c hc =>
      norm_term_le hd (h1 c (mem_ball_iff_norm.1 hc).le) q).differentiableAt
    (Metric.ball_mem_nhds c₀ hd)
  exact (DifferentiableAt.comp (f := fun c : ℂ => c * (q.1 + 1) + I * q.2) c
    (differentiableAt_tau (hmem c hc q)) (by fun_prop)).differentiableWithinAt

end MathlibExt.EisensteinHalf
