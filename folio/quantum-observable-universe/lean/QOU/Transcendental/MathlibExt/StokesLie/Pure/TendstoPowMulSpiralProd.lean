import QOU.Transcendental.MathlibExt.StokesLie.Pure.SpiralProdPos

/-!
# Solutions of a pure equation on a sector: `tendsto_pow_mul_spiralProd`

A step of `Pure`.

Archimedean step: T2 tendsto_pow_mul_spiralProd
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

/-- The product of the spiral decays faster than every geometric sequence. -/
theorem tendsto_pow_mul_spiralProd {q : ℂˣ} (hq : 1 < ‖(q : ℂ)‖) (z : ℂˣ) {s : ℝ} (hs : 0 < s)
    (R : ℝ) : Tendsto (fun m : ℕ => R ^ m * spiralProd q z m ^ s) atTop (𝓝 0) := by
  have key : ∀ R : ℝ, 0 < R → Tendsto (fun m : ℕ => R ^ m * spiralProd q z m ^ s) atTop (𝓝 0) := by
    intro R hR
    have hpos : ∀ m, 0 < R ^ m * spiralProd q z m ^ s := fun m =>
      mul_pos (pow_pos hR _) (Real.rpow_pos_of_pos (spiralProd_pos q z m) _)
    refine (summable_of_ratio_test_tendsto_lt_one (l := 0) one_pos
      (Eventually.of_forall fun m => (hpos m).ne') ?_).tendsto_atTop_zero
    have h1 : ∀ m : ℕ, ‖R ^ (m + 1) * spiralProd q z (m + 1) ^ s‖ / ‖R ^ m * spiralProd q z m ^ s‖
        = R * ((‖(q : ℂ)‖⁻¹) ^ (m + 1) * ‖(z : ℂ)‖) ^ s := by
      intro m
      rw [Real.norm_of_nonneg (hpos _).le, Real.norm_of_nonneg (hpos _).le, div_eq_iff (hpos m).ne',
        spiralProd_succ, Real.mul_rpow (spiralProd_pos q z m).le (norm_nonneg _), norm_back]
      ring
    simp only [h1]
    have h2 : Tendsto (fun m : ℕ => (‖(q : ℂ)‖⁻¹) ^ (m + 1) * ‖(z : ℂ)‖) atTop (𝓝 0) := by
      simpa using ((tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity)
        (inv_lt_one_of_one_lt₀ hq)).comp (tendsto_add_atTop_nat 1)).mul_const ‖(z : ℂ)‖
    simpa [Real.zero_rpow hs.ne'] using
      ((h2.rpow_const (p := s) (Or.inr hs.le)).const_mul R)
  refine squeeze_zero_norm (fun m => ?_) (key (|R| + 1) (by positivity))
  rw [norm_mul, norm_pow, Real.norm_eq_abs, Real.norm_of_nonneg
    (Real.rpow_nonneg (spiralProd_pos q z m).le _)]
  gcongr
  · exact Real.rpow_nonneg (spiralProd_pos q z m).le _
  · linarith

end MathlibExt.StokesLie
