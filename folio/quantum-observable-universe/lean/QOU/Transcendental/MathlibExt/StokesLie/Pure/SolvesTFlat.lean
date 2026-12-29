import QOU.Transcendental.MathlibExt.StokesLie.Pure.SolvesInfFlat

/-!
# Solutions of a pure equation on a sector: `Solves.tFlat`

A step of `Pure`.

Archimedean step: T2 Solves.tFlat
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

/-- **A solution of slope `d` is `t`-flat for every `0 ≤ t ≤ d`.** -/
theorem Solves.tFlat {q : ℂˣ} (hq : 1 < ‖(q : ℂ)‖) {Θ : ℂ → ℂ} (hΘ : IsTheta q Θ) (c : ℂˣ)
    {U : Set ℂˣ} (hU : Inv q U) {d : ℤ} {t : ℝ} (ht : 0 ≤ t) (hd : t ≤ d) {B : E ≃L[ℂ] E}
    {X : ℂˣ → E} (hX : ContinuousOn X U)
    (h : Solves q U d B.toLinearEquiv X) : TFlat q Θ c U t X := by
  intro K hK hc
  have hΘc : ContinuousOn (fun z : ℂˣ => Θ (z / c)) U := by
    have : Continuous (fun z : ℂˣ => (z : ℂ) / c) := Units.continuous_val.div_const _
    exact hΘ.holo.continuousOn.comp this.continuousOn fun z _ =>
      div_ne_zero z.ne_zero c.ne_zero
  obtain ⟨ρ, hρ, hb⟩ := exists_bounds hK hc hX
  obtain ⟨σ, hσ, hs⟩ := exists_bounds hK hc hΘc
  set b := ‖(B.symm : E →L[ℂ] E)‖
  have hb0 : 0 ≤ b := norm_nonneg _
  have hq0 : 0 < ‖(q : ℂ)‖ := one_pos.trans hq
  have hc0 : 0 < ‖(c : ℂ)‖ := norm_pos_iff.2 c.ne_zero
  set R := b * ‖(c : ℂ)‖ ^ t * ρ ^ ((d : ℝ) - t)
  have hR : 0 ≤ R := by positivity
  obtain ⟨N, hN⟩ := pow_unbounded_of_one_lt R hq
  refine ⟨ρ * σ ^ t * ρ ^ N, N, fun z hz m => ?_⟩
  obtain ⟨h1, h2, h3⟩ := hb z hz
  obtain ⟨-, -, h4⟩ := hs z hz
  have hz0 : 0 < ‖(z : ℂ)‖ := norm_pos_iff.2 z.ne_zero
  have hP := spiralProd_pos q z m
  have hle : spiralProd q z m ≤ ρ ^ m := by
    rw [spiralProd_eq]
    refine (mul_le_of_le_one_right (by positivity) (Finset.prod_le_one₀ (fun _ _ => by positivity)
      fun l _ => pow_le_one₀ (by positivity) (inv_le_one_of_one_le₀ hq.le))).trans (by gcongr)
  have hth : ‖Θ ((back q m z : ℂˣ) / c)‖ = ‖(c : ℂ)‖ ^ m * ‖Θ (z / c)‖ / spiralProd q z m := by
    rw [eq_div_iff hP.ne', theta_back hΘ]
  have e1 : spiralProd q z m ^ d * (spiralProd q z m ^ t)⁻¹ ≤ (ρ ^ ((d : ℝ) - t)) ^ m := by
    rw [← Real.rpow_intCast, ← div_eq_mul_inv, ← Real.rpow_sub hP]
    refine (Real.rpow_le_rpow hP.le hle (sub_nonneg.2 hd)).trans (le_of_eq ?_)
    rw [← Real.rpow_natCast, ← Real.rpow_natCast, ← Real.rpow_mul (by positivity),
      ← Real.rpow_mul (by positivity), mul_comm]
  have e2 : (‖(c : ℂ)‖ ^ m) ^ t = (‖(c : ℂ)‖ ^ t) ^ m := by
    rw [← Real.rpow_natCast, ← Real.rpow_natCast, ← Real.rpow_mul hc0.le, ← Real.rpow_mul hc0.le,
      mul_comm]
  have e3 : (‖(q : ℂ)‖ ^ N) ^ m ≤ ρ ^ N * (‖((back q m z : ℂˣ) : ℂ)‖⁻¹) ^ N := by
    rw [norm_back, mul_inv, inv_pow, inv_inv, mul_pow, ← pow_mul, ← pow_mul, mul_comm N m]
    have : 1 ≤ ρ ^ N * (‖(z : ℂ)‖⁻¹) ^ N := by
      rw [← mul_pow]
      exact one_le_pow₀ (by rw [← div_eq_mul_inv, one_le_div hz0]; exact h1)
    calc _ ≤ ‖(q : ℂ)‖ ^ (m * N) * (ρ ^ N * (‖(z : ℂ)‖⁻¹) ^ N) :=
          le_mul_of_one_le_right (by positivity) this
      _ = _ := by ring
  rw [abs_of_nonneg (by positivity)]
  calc ‖X (back q m z)‖ * ‖Θ ((back q m z : ℂˣ) / c)‖ ^ t
      ≤ (b ^ m * spiralProd q z m ^ d * ρ) *
          ((‖(c : ℂ)‖ ^ t) ^ m * σ ^ t * (spiralProd q z m ^ t)⁻¹) := by
        gcongr
        · exact (h.back_norm_le hU (hK hz) m).trans (by gcongr)
        · rw [hth, Real.div_rpow (by positivity) hP.le, Real.mul_rpow (by positivity)
            (norm_nonneg _), e2, div_eq_mul_inv]
          gcongr
    _ = (b * ‖(c : ℂ)‖ ^ t) ^ m * (spiralProd q z m ^ d * (spiralProd q z m ^ t)⁻¹) *
          (ρ * σ ^ t) := by rw [mul_pow]; ring
    _ ≤ (b * ‖(c : ℂ)‖ ^ t) ^ m * (ρ ^ ((d : ℝ) - t)) ^ m * (ρ * σ ^ t) := by gcongr
    _ = R ^ m * (ρ * σ ^ t) := by rw [← mul_pow]
    _ ≤ (ρ ^ N * (‖((back q m z : ℂˣ) : ℂ)‖⁻¹) ^ N) * (ρ * σ ^ t) := by
        gcongr
        exact (pow_le_pow_left₀ hR hN.le m).trans e3
    _ = _ := by ring

end MathlibExt.StokesLie
