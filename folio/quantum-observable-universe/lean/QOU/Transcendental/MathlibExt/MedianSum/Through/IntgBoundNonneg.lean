import QOU.Transcendental.MathlibExt.MedianSum.Through.NormCpowRealLe

/-!
# The mean of the ray integrals on the two sides of `w`: `intg_bound_nonneg`

A step of `Through`.

Archimedean step: T2 intg_bound_nonneg
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- The bound of the integrand for `p ≥ 0`, uniform up to the ray through `w`. -/
theorem intg_bound_nonneg {G : ℂ → ℂ} (hG : RayDecay G) (a : ℝ) {p : ℝ} (hp : 0 ≤ p) {δ : ℝ}
    (hδ : 0 < δ) (w : ℂ) : ∃ K, 0 ≤ K ∧ ∀ ζ : ℂ, δ ≤ Real.sin ζ.im →
      ‖intg G a p w ζ‖ ≤ K * (1 + |ζ.re|) ^ (-2 : ℝ) := by
  obtain ⟨C, ε, hε, hC, h⟩ := norm_G_le hG hδ
  obtain ⟨K, hK, hK'⟩ := exp_cosh_bound hε (|a| + p)
  refine ⟨C * (1 + ‖w‖) ^ p * K, by positivity, fun ζ hζ => ?_⟩
  have e1 : ‖(1 - w * exp (-ζ)) ^ (p : ℂ)‖ ≤ (1 + ‖w‖) ^ p * Real.exp (p * |ζ.re|) := by
    have h1 : ‖(1 - w * exp (-ζ)) ^ (p : ℂ)‖ ≤ ‖1 - w * exp (-ζ)‖ ^ p := by
      exact norm_cpow_real_le _ p
    refine h1.trans ?_
    rw [mul_comm p, Real.exp_mul, ← Real.mul_rpow (by positivity) (by positivity)]
    exact Real.rpow_le_rpow (norm_nonneg _) (norm_factor_le le_rfl) hp
  have e3 : ‖exp (a * ζ)‖ ≤ Real.exp (|a| * |ζ.re|) := by
    rw [norm_exp, re_ofReal_mul, ← abs_mul]
    gcongr
    exact le_abs_self _
  rw [intg, norm_mul, norm_mul]
  calc _ ≤ C * Real.exp (-ε * (Real.exp ζ.re + (Real.exp ζ.re)⁻¹)) * Real.exp (|a| * |ζ.re|) *
        ((1 + ‖w‖) ^ p * Real.exp (p * |ζ.re|)) := by
        gcongr
        exact h ζ hζ
    _ = C * (1 + ‖w‖) ^ p * (Real.exp ((|a| + p) * |ζ.re|) *
        Real.exp (-ε * (Real.exp ζ.re + (Real.exp ζ.re)⁻¹))) := by rw [add_mul, Real.exp_add]; ring
    _ ≤ C * (1 + ‖w‖) ^ p * (K * (1 + |ζ.re|) ^ (-2 : ℝ)) :=
      mul_le_mul_of_nonneg_left (hK' _) (by positivity)
    _ = _ := by ring

end MathlibExt.MedianSum
