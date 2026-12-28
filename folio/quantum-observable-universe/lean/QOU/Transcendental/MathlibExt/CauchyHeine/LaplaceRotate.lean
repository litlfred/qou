import QOU.Transcendental.MathlibExt.CauchyHeine.SectorCauchy

/-!
# Rotating the ray of a Laplace integral

One step of the chain in `FurtherSingularities.lean`.

Let `L` be holomorphic on the closed left half disc, with at most a power growth at `0`. The integral of
`L(τ) e^{η/τ} τ⁻²` over the ray at angle `α` plus the arc from `α` to `β` is the integral over the ray at angle
`β`, as long as `e^{η/τ}` decays at `0` uniformly between the two rays. This is Cauchy's theorem on a sector.

Archimedean step: T3 laplace_rotate
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **Rotation of the ray.** -/
theorem laplace_rotate {r C α β m : ℝ} {K : ℕ} {L : ℂ → ℂ} {η : ℂ} (hr : 0 < r) (hm : 0 < m)
    (h1 : Real.pi / 2 ≤ α) (h2 : α ≤ β) (h3 : β ≤ 3 * Real.pi / 2)
    (dL : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → τ.re ≤ 0 → DifferentiableAt ℂ L τ)
    (hC : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → τ.re ≤ 0 → ‖τ ^ K * L τ‖ ≤ C)
    (hη : ∀ θ ∈ Icc α β, η.re * Real.cos θ + η.im * Real.sin θ ≤ -m) :
    (∫ ρ in (0 : ℝ)..r, L (ρ * exp (α * I)) * ((ρ * exp (α * I))⁻¹ ^ 2 * exp (η * (ρ * exp (α * I))⁻¹)) *
        exp (α * I)) +
      (∫ θ in α..β, L (r * exp (θ * I)) * ((r * exp (θ * I))⁻¹ ^ 2 * exp (η * (r * exp (θ * I))⁻¹)) *
        (r * exp (θ * I) * I)) =
      ∫ ρ in (0 : ℝ)..r, L (ρ * exp (β * I)) * ((ρ * exp (β * I))⁻¹ ^ 2 * exp (η * (ρ * exp (β * I))⁻¹)) *
        exp (β * I) := by
  have geo : ∀ ρ ∈ Ioc 0 r, ∀ θ ∈ Icc α β, (ρ : ℂ) * exp (θ * I) ≠ 0 ∧ ‖(ρ : ℂ) * exp (θ * I)‖ = ρ ∧
      ((ρ : ℂ) * exp (θ * I)).re ≤ 0 := fun ρ hρ θ hθ => by
    have n : ‖(ρ : ℂ) * exp (θ * I)‖ = ρ := by
      rw [norm_mul, norm_exp_ofReal_mul_I, norm_real, Real.norm_of_nonneg hρ.1.le, mul_one]
    refine ⟨by rw [← norm_pos_iff, n]; exact hρ.1, n, ?_⟩
    rw [re_ofReal_mul, exp_ofReal_mul_I_re]
    exact mul_nonpos_of_nonneg_of_nonpos hρ.1.le
      (Real.cos_nonpos_of_pi_div_two_le_of_le (h1.trans hθ.1) (by linarith [hθ.2]))
  have C0 : 0 ≤ C := by
    obtain ⟨a, b, c⟩ := geo r ⟨hr, le_rfl⟩ α ⟨le_rfl, h2⟩
    exact (norm_nonneg _).trans (hC _ a b.le c)
  refine sector_cauchy (h := fun τ => L τ * (τ⁻¹ ^ 2 * exp (η * τ⁻¹)))
    (C := C * ((K + 2).factorial / m ^ (K + 2))) hr h2 (fun ρ hρ θ hθ => ?_) fun ρ hρ θ hθ => ?_
  · obtain ⟨a, b, c⟩ := geo ρ hρ θ hθ
    have := dL _ a (b.trans_le hρ.2) c
    fun_prop (disch := assumption)
  · obtain ⟨a, b, c⟩ := geo ρ hρ θ hθ
    have e1 : (η * ((ρ : ℂ) * exp (θ * I))⁻¹).re = (η.re * Real.cos θ + η.im * Real.sin θ) / ρ := by
      rw [mul_inv, ← exp_neg, show -((θ : ℂ) * I) = ((-θ : ℝ) : ℂ) * I by push_cast; ring, ← ofReal_inv,
        mul_left_comm, re_ofReal_mul, mul_re, exp_ofReal_mul_I_re, exp_ofReal_mul_I_im, Real.cos_neg, Real.sin_neg]
      field_simp; ring
    have k := hC _ a (b.trans_le hρ.2) c
    rw [norm_mul, norm_pow, b] at k
    have f := Real.pow_div_factorial_le_exp (m / ρ) (div_pos hm hρ.1).le (K + 2)
    have e2 : Real.exp (-(m / ρ)) ≤ (K + 2).factorial * (ρ / m) ^ (K + 2) := by
      rw [Real.exp_neg, inv_le_comm₀ (Real.exp_pos _) (by have := hρ.1; positivity), mul_inv, ← inv_pow, inv_div,
        ← div_eq_inv_mul]
      exact f
    rw [norm_mul, norm_mul, norm_pow, norm_inv, b, norm_exp, e1]
    have e3 : Real.exp ((η.re * Real.cos θ + η.im * Real.sin θ) / ρ) ≤ Real.exp (-(m / ρ)) := by
      rw [← neg_div]; exact Real.exp_le_exp.2 (div_le_div_of_nonneg_right (hη θ hθ) hρ.1.le)
    have p := hρ.1
    calc _ ≤ ‖L (ρ * exp (θ * I))‖ * (ρ⁻¹ ^ 2 * ((K + 2).factorial * (ρ / m) ^ (K + 2))) := by
          gcongr; exact e3.trans e2
      _ = ρ ^ K * ‖L (ρ * exp (θ * I))‖ * ((K + 2).factorial / m ^ (K + 2)) := by
          rw [div_pow, pow_add ρ]; field_simp
      _ ≤ _ := by gcongr

end Complex.CauchyHeine
