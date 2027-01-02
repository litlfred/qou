import QOU.Transcendental.Observations.CoulombLaplace.LaplaceZero

/-!
# No Coulomb bound state at energy `≥ 0`

Let `u ∈ L²(0, ∞)`. Its weighted Laplace transform `F(z) = ∫₀^∞ r^ℓ e^{−zr} u(r) dr` is analytic for
`Re z > 0`. If `u` is a weak solution of the radial Coulomb equation with energy `Λ`, then `F` solves a
first-order equation (`ν = ℓ + 1`):

  `(z² + Λ) F′(z) = −(2νz − 2b) F(z)`.

For `Λ ≥ 0` the coefficient `z² + Λ` vanishes on the edge of the half plane, and `F` grows there like
`(Re z)^{−ν}`. Square integrability of `u` allows only `(Re z)^{−(ν − 1/2)}`. So `F = 0` and `u = 0`
(`eq_zero_of_laplace`). For `Λ < 0` the zero `√−Λ` lies inside the half plane and there is no
contradiction: that is where the bound states are.

Archimedean step: T3 eq_zero_of_laplace
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombLaplace

open MeasureTheory Set Filter Topology Polynomial InnerProductSpace
open QOU.Transcendental.Observations.CoulombFormDomain

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {u : L2}

variable {ℓ : ℕ} {b Λ : ℝ}

/-- **No square-integrable weak solution at energy `Λ ≥ 0`.** -/
theorem eq_zero_of_laplace (hb : 0 ≤ b) (hΛ : 0 ≤ Λ)
    (h : ∀ (q : ℝ) (hq : 0 < q),
      ⟪expL2 hq (X ^ ℓ * (C (2 * ((ℓ : ℝ) + 1) * q - 2 * b) - C (q ^ 2 + Λ) * X)), u⟫ = 0) : u = 0 := by
  have hode : ∀ z ∈ H, (z ^ 2 + (Λ : ℂ)) * lapl u (ℓ + 1) z - (2 * (ℓ + 1) * z - 2 * b) * lapl u ℓ z = 0 := by
    refine extend ?_ fun q hq => ?_
    · refine AnalyticOnNhd.sub (AnalyticOnNhd.mul (fun z _ => by fun_prop) (analytic_F u _))
        (AnalyticOnNhd.mul (fun z _ => by fun_prop) (analytic_F u _))
    · have h1 := h q hq
      rw [show X ^ ℓ * (C (2 * ((ℓ : ℝ) + 1) * q - 2 * b) - C (q ^ 2 + Λ) * X)
          = C (2 * ((ℓ : ℝ) + 1) * q - 2 * b) * X ^ ℓ + C (-(q ^ 2 + Λ)) * (X ^ (ℓ + 1) : ℝ[X]) by
          rw [C_neg]; ring, expL2_add, expL2_smul, expL2_smul, inner_add_left, inner_smul_left, inner_smul_left,
        ← F_real, ← F_real, Complex.conj_ofReal, Complex.conj_ofReal] at h1
      push_cast at h1
      linear_combination -h1
  refine eq_zero_of_F (k := ℓ) ?_
  rcases hΛ.eq_or_lt with rfl | hΛ
  · refine extend (analytic_F u ℓ) fun q hq => ?_
    have := laplace_zero (u := u) (ℓ := ℓ) (b := b) (fun z hz => by
      have := hode z hz
      rw [Complex.ofReal_zero, add_zero] at this
      exact sub_eq_zero.1 this) q⁻¹ (inv_pos.2 hq)
    simpa using this
  · set ω := √Λ with hω
    have hω0 : 0 < ω := Real.sqrt_pos.2 hΛ
    have hω2 : (ω : ℂ) ^ 2 = Λ := by exact_mod_cast Real.sq_sqrt hΛ.le
    have h1 := laplace_pos (u := u) (ℓ := ℓ) (b := b) hω0 hb (fun z hz => by
      rw [hω2]; exact sub_eq_zero.1 (hode z hz))
    -- shift the ray to the real axis
    have h2 : ∀ z ∈ H, lapl u ℓ (z + ω * Complex.I) = 0 := by
      refine extend (fun z hz => ?_) fun q hq => h1 q hq
      have hz' : z + ω * Complex.I ∈ H := by
        show 0 < (z + ω * Complex.I).re
        simpa using (show 0 < z.re from hz)
      exact (analytic_F u ℓ _ hz').comp_of_eq (by fun_prop) rfl
    intro z hz
    have := h2 (z - ω * Complex.I) (by
      show 0 < (z - ω * Complex.I).re
      simpa using (show 0 < z.re from hz))
    simpa using this

end QOU.Transcendental.Observations.CoulombLaplace
