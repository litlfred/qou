import QOU.Transcendental.MathlibExt.StokesLie.Pure.SolvesTFlat

/-!
# Solutions of a pure equation on a sector

A solution of `X(q z) = z^{-d} B X(z)` on a sector decays like `q^{-d m^2/2}` along the half spirals
`q^{-m} z`. So for `d > 0` it is infinitely flat, it is `t`-flat for every `t ≤ d`, and it vanishes
when it is `t`-flat for some `t > d`.

-- Ref: [sauloy2004] https://arxiv.org/abs/math/0409393 (the lemma on flatness, section 2.2)

Archimedean step: T2 Solves.eq_zero_of_tFlat
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

/-- **A solution of slope `d` which is `t`-flat for some `t > d` vanishes.** -/
theorem Solves.eq_zero_of_tFlat {q : ℂˣ} (hq : 1 < ‖(q : ℂ)‖) {Θ : ℂ → ℂ} (hΘ : IsTheta q Θ)
    (c : ℂˣ) {U : Set ℂˣ} (hU : Inv q U) (hUo : IsOpen U) {d : ℤ} {t : ℝ}
    (hd : (d : ℝ) < t) {B : E ≃L[ℂ] E} {X : ℂˣ → E} (hX : ContinuousOn X U)
    (h : Solves q U d B.toLinearEquiv X) (hf : TFlat q Θ c U t X) : ∀ z ∈ U, X z = 0 := by
  have hq0 : 0 < ‖(q : ℂ)‖ := one_pos.trans hq
  have hc0 : 0 < ‖(c : ℂ)‖ := norm_pos_iff.2 c.ne_zero
  have key : ∀ z ∈ U, Θ (z / c) ≠ 0 → X z = 0 := by
    intro z hz hθ
    obtain ⟨C, N, hC⟩ := hf {z} (by simpa using hz) isCompact_singleton
    have hz0 : 0 < ‖(z : ℂ)‖ := norm_pos_iff.2 z.ne_zero
    set b := ‖(B : E →L[ℂ] E)‖
    have hb0 : 0 ≤ b := norm_nonneg _
    set R := b * (‖(c : ℂ)‖ ^ t)⁻¹ * ‖(q : ℂ)‖ ^ N
    have hbd : ∀ m : ℕ, ‖X z‖ * ‖Θ (z / c)‖ ^ t ≤
        (R ^ m * spiralProd q z m ^ (t - d)) * (C * (‖(z : ℂ)‖⁻¹) ^ N) := by
      intro m
      have hP := spiralProd_pos q z m
      have h1 := hC z rfl m
      rw [abs_of_nonneg (by positivity)] at h1
      have h2 := h.norm_le_back hU hz m
      have h3 : ‖Θ (z / c)‖ =
          ‖Θ ((back q m z : ℂˣ) / c)‖ * spiralProd q z m * (‖(c : ℂ)‖ ^ m)⁻¹ := by
        rw [theta_back hΘ, mul_comm (‖(c : ℂ)‖ ^ m), mul_assoc, mul_inv_cancel₀ (by positivity),
          mul_one]
      have e2 : ((‖(c : ℂ)‖ ^ m)⁻¹) ^ t = ((‖(c : ℂ)‖ ^ t)⁻¹) ^ m := by
        rw [Real.inv_rpow (by positivity), inv_pow, ← Real.rpow_natCast, ← Real.rpow_natCast,
          ← Real.rpow_mul hc0.le, ← Real.rpow_mul hc0.le, mul_comm]
      have h2' : ‖X z‖ ≤ b ^ m * ‖X (back q m z)‖ * (spiralProd q z m ^ d)⁻¹ := by
        rwa [← div_eq_mul_inv, le_div_iff₀ (by positivity)]
      have e4 : (‖((back q m z : ℂˣ) : ℂ)‖⁻¹) ^ N = (‖(q : ℂ)‖ ^ N) ^ m * (‖(z : ℂ)‖⁻¹) ^ N := by
        rw [norm_back, mul_inv, inv_pow, inv_inv, mul_pow, ← pow_mul, ← pow_mul, mul_comm N m]
      calc ‖X z‖ * ‖Θ (z / c)‖ ^ t
          ≤ (b ^ m * ‖X (back q m z)‖ * (spiralProd q z m ^ d)⁻¹) *
              (‖Θ ((back q m z : ℂˣ) / c)‖ ^ t * spiralProd q z m ^ t *
                ((‖(c : ℂ)‖ ^ t)⁻¹) ^ m) := by
            rw [h3, Real.mul_rpow (by positivity) (by positivity),
              Real.mul_rpow (norm_nonneg _) hP.le, e2]
            gcongr
        _ = (b * (‖(c : ℂ)‖ ^ t)⁻¹) ^ m * (spiralProd q z m ^ t * (spiralProd q z m ^ d)⁻¹) *
              (‖X (back q m z)‖ * ‖Θ ((back q m z : ℂˣ) / c)‖ ^ t) := by rw [mul_pow]; ring
        _ ≤ (b * (‖(c : ℂ)‖ ^ t)⁻¹) ^ m * (spiralProd q z m ^ t * (spiralProd q z m ^ d)⁻¹) *
              (C * (‖((back q m z : ℂˣ) : ℂ)‖⁻¹) ^ N) := by gcongr
        _ = _ := by
            rw [e4, Real.rpow_sub hP, Real.rpow_intCast, div_eq_mul_inv, mul_pow (b * _)]
            ring
    have hlim := (tendsto_pow_mul_spiralProd hq z (sub_pos.2 hd) R).mul_const
      (C * (‖(z : ℂ)‖⁻¹) ^ N)
    rw [zero_mul] at hlim
    have h5 : ‖X z‖ * ‖Θ (z / c)‖ ^ t ≤ 0 := ge_of_tendsto' hlim hbd
    have h6 : 0 < ‖Θ (z / c)‖ ^ t := Real.rpow_pos_of_pos (norm_pos_iff.2 hθ) _
    have h7 : ‖X z‖ ≤ 0 := by
      by_contra hn
      exact absurd (mul_pos (not_le.1 hn) h6) (not_lt.2 h5)
    exact norm_le_zero_iff.1 h7
  intro z hz
  by_contra hne
  have h1 : ∀ᶠ w : ℂˣ in 𝓝 z, Θ (w / c) = 0 := by
    filter_upwards [(hX.continuousAt (hUo.mem_nhds hz)).eventually_ne hne, hUo.mem_nhds hz]
      with w hw hwU
    exact not_not.1 fun hθ => hw (key w hwU hθ)
  have h2 : ∀ᶠ w : ℂ in 𝓝 (z : ℂ), Θ (w / c) = 0 := by
    rw [← Units.isOpenEmbedding_val.map_nhds_eq z, eventually_map]
    exact h1
  have h3 : Tendsto (fun w : ℂ => w / c) (𝓝[≠] (z : ℂ)) (𝓝[≠] ((z : ℂ) / c)) :=
    tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _
      ((continuous_id.div_const _).continuousAt.tendsto.mono_left nhdsWithin_le_nhds)
      (eventually_mem_nhdsWithin.mono fun w hw h => hw ((div_left_inj' c.ne_zero).1 h))
  obtain ⟨w, h4, h5⟩ := ((h2.filter_mono nhdsWithin_le_nhds).and
    (h3.eventually (hΘ.eventually_ne (div_ne_zero z.ne_zero c.ne_zero)))).exists
  exact h5 h4

end MathlibExt.StokesLie
