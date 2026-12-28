import QOU.Transcendental.MathlibExt.MedianSum.Ray.NormGLe

/-!
# The ray integrals `∫ G(t) (t - w)^p dt`: `intg_bound`

A step of `Ray`.

Archimedean step: T2 intg_bound
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- A uniform bound of the integrand by an integrable function. -/
theorem intg_bound {G : ℂ → ℂ} (hG : RayDecay G) (a p : ℝ) {δ c : ℝ} (hδ : 0 < δ) (hc : 0 < c)
    (hc1 : c ≤ 1) (W : ℝ) : ∃ K, 0 ≤ K ∧ ∀ w ζ : ℂ, ‖w‖ ≤ W → δ ≤ Real.sin ζ.im →
      c ≤ ‖1 - w * exp (-ζ)‖ → ‖intg G a p w ζ‖ ≤ K * (1 + |ζ.re|) ^ (-2 : ℝ) := by
  obtain ⟨C, ε, hε, hC, h⟩ := norm_G_le hG hδ
  obtain ⟨K, hK, hK'⟩ := exp_cosh_bound hε (|a| + |p|)
  refine ⟨C * (c⁻¹ * (1 + |W|)) ^ |p| * K, by positivity, fun w ζ hw hζ h1 => ?_⟩
  have e0 : 1 ≤ (1 + |W|) * Real.exp |ζ.re| := by
    nlinarith [Real.one_le_exp (abs_nonneg ζ.re), abs_nonneg W]
  have e1 := norm_cpow_bound hc hc1 e0 h1 (norm_factor_le (hw.trans (le_abs_self W))) p
  have e2 : (c⁻¹ * ((1 + |W|) * Real.exp |ζ.re|)) ^ |p| =
      (c⁻¹ * (1 + |W|)) ^ |p| * Real.exp (|p| * |ζ.re|) := by
    rw [← mul_assoc, Real.mul_rpow (by positivity) (by positivity), ← Real.exp_mul, mul_comm |ζ.re|]
  have e3 : ‖exp (a * ζ)‖ ≤ Real.exp (|a| * |ζ.re|) := by
    rw [norm_exp, re_ofReal_mul, ← abs_mul]
    gcongr
    exact le_abs_self _
  rw [e2] at e1
  rw [intg, norm_mul, norm_mul]
  calc _ ≤ C * Real.exp (-ε * (Real.exp ζ.re + (Real.exp ζ.re)⁻¹)) * Real.exp (|a| * |ζ.re|) *
        ((c⁻¹ * (1 + |W|)) ^ |p| * Real.exp (|p| * |ζ.re|)) := by
        gcongr
        exact h ζ hζ
    _ = C * (c⁻¹ * (1 + |W|)) ^ |p| * (Real.exp ((|a| + |p|) * |ζ.re|) *
        Real.exp (-ε * (Real.exp ζ.re + (Real.exp ζ.re)⁻¹))) := by rw [add_mul, Real.exp_add]; ring
    _ ≤ C * (c⁻¹ * (1 + |W|)) ^ |p| * (K * (1 + |ζ.re|) ^ (-2 : ℝ)) :=
      mul_le_mul_of_nonneg_left (hK' _) (by positivity)
    _ = _ := by ring

end MathlibExt.MedianSum
