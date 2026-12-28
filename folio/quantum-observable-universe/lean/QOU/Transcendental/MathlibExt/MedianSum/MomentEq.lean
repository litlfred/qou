import QOU.Transcendental.MathlibExt.MedianSum.MomentEq.DifferentiableMellinDualFn

/-!
# Moments and the Dirichlet series of the second expansion

The high moments are values of the Dirichlet series of the coefficients `b_m`, and that series
continues to an entire function.

Archimedean step: T2 exists_entire_lSeries
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology Asymptotics

namespace MathlibExt.MedianSum

/-- The Dirichlet series of the `b_m` continues to an entire function. -/
theorem exists_entire_lSeries {G : ℂ → ℂ} (hG : RayDecay G) {p lam : ℝ} {b : ℕ → ℂ}
    (hD : DualExp G p lam b) {ℓ : ℕ} (hb : Summable fun m : ℕ => ‖b m‖ / (m : ℝ) ^ (ℓ + 1)) :
    ∃ L : ℂ → ℂ, Differentiable ℂ L ∧ ∀ s : ℂ, (ℓ : ℝ) + 1 < s.re → LSeriesHasSum b s (L s) := by
  have hl := hD.lam_pos
  have hl0 : (lam : ℂ) ≠ 0 := by exact_mod_cast hl.ne'
  refine ⟨fun s => (Gamma s)⁻¹ * (lam : ℂ) ^ s * mellin (dualFn G p) s,
    (differentiable_one_div_Gamma.mul fun s => ?_).mul (differentiable_mellin_dualFn hG p),
    fun s hs => ?_⟩
  · exact (differentiableAt_id.const_cpow (.inl hl0))
  have hs0 : 0 < s.re := by have := ℓ.cast_nonneg (α := ℝ); linarith
  have h1 := hasSum_mellin (a := b) (p := fun m : ℕ => lam * m) (F := dualFn G p) (s := s)
    (fun m => by
      rcases Nat.eq_zero_or_pos m with rfl | h0
      · exact .inl hD.zero
      · right; have : (0 : ℝ) < m := by exact_mod_cast h0
        positivity) hs0 (fun t ht => hasSum_dualFn hD ht) (by
      refine Summable.of_nonneg_of_le (fun m => by positivity) (fun m => ?_)
        (hb.mul_left (lam ^ s.re)⁻¹)
      rcases Nat.eq_zero_or_pos m with rfl | h0
      · simp [hD.zero]
      have hm : (1 : ℝ) ≤ m := by exact_mod_cast h0
      rw [Real.mul_rpow hl.le (by linarith), ← Real.rpow_natCast, ← div_eq_inv_mul, div_div,
        mul_comm]
      have h5 : (m : ℝ) ^ ((ℓ + 1 : ℕ) : ℝ) ≤ (m : ℝ) ^ s.re :=
        Real.rpow_le_rpow_of_exponent_le hm (by push_cast; exact hs.le)
      gcongr)
  have h2 := h1.mul_left ((Gamma s)⁻¹ * (lam : ℂ) ^ s)
  refine h2.congr_fun fun m => ?_
  rcases Nat.eq_zero_or_pos m with rfl | h0
  · simp [hD.zero]
  have hg := Gamma_ne_zero_of_re_pos hs0
  have hm0 : (m : ℂ) ≠ 0 := by exact_mod_cast h0.ne'
  rw [LSeries.term_of_ne_zero h0.ne', ofReal_mul, mul_cpow_ofReal_nonneg hl.le (by positivity)]
  have h3 : (lam : ℂ) ^ s ≠ 0 := by simp [cpow_eq_zero_iff, hl0]
  have h4 : (m : ℂ) ^ s ≠ 0 := by simp [cpow_eq_zero_iff, hm0]
  rw [ofReal_natCast]
  field_simp

end MathlibExt.MedianSum
