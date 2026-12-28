import QOU.Transcendental.MathlibExt.CauchyHeine.SectorCauchy
import QOU.Transcendental.MathlibExt.CauchyHeine.Defs

/-!
# A sector in the right half plane

One step of the chain in `CauchyHeine.lean`.

For `t > 0` the function `1/(τ + t)` is holomorphic on the right half plane, so the integral of
`g/(τ + t)` over the boundary of a sector there is `0`.

Archimedean step: T3 sectorBdry_right
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **A sector in the right half plane contributes nothing.** -/
theorem sectorBdry_right {r t α β B : ℝ} {g : ℂ → ℂ} (hr : 0 < r) (ht : 0 < t) (hαβ : α ≤ β)
    (h1 : -(Real.pi / 2) ≤ α) (h2 : β ≤ Real.pi / 2)
    (hg : ∀ ρ ∈ Ioc 0 r, ∀ θ ∈ Icc α β, DifferentiableAt ℂ g (ρ * exp (θ * I)) ∧
        ‖g (ρ * exp (θ * I))‖ ≤ B) : sectorBdry r α β (fun τ => g τ / (τ + t)) = 0 := by
  have pre : ∀ ρ θ : ℝ, ((ρ : ℂ) * exp (θ * I)).re = ρ * Real.cos θ := fun ρ θ => by
    rw [re_ofReal_mul, exp_ofReal_mul_I_re]
  have reR : ∀ ρ ∈ Ioc 0 r, ∀ θ ∈ Icc (-(Real.pi / 2)) (Real.pi / 2),
      0 ≤ ((ρ : ℂ) * exp (θ * I)).re := fun ρ hρ θ hθ => by
    rw [pre]; exact mul_nonneg hρ.1.le (Real.cos_nonneg_of_mem_Icc hθ)
  have far : ∀ τ : ℂ, 0 ≤ τ.re → t ≤ ‖τ + t‖ := fun τ h => by
    have := re_le_norm (τ + t); simp only [add_re, ofReal_re] at this; linarith
  have ne : ∀ τ : ℂ, 0 ≤ τ.re → τ + t ≠ 0 := fun τ h => norm_pos_iff.1 (ht.trans_le (far τ h))
  have re0 : ∀ ρ ∈ Ioc 0 r, ∀ θ ∈ Icc α β, 0 ≤ ((ρ : ℂ) * exp (θ * I)).re :=
    fun ρ hρ θ hθ => reR ρ hρ θ ⟨h1.trans hθ.1, hθ.2.trans h2⟩
  have d1 : ∀ ρ ∈ Ioc 0 r, ∀ θ ∈ Icc α β,
      DifferentiableAt ℂ (fun τ => g τ / (τ + t)) (ρ * exp (θ * I)) := fun ρ hρ θ hθ =>
    (hg ρ hρ θ hθ).1.div (differentiableAt_id.add_const _) (ne _ (re0 ρ hρ θ hθ))
  have d2 : ∀ ρ ∈ Ioc 0 r, ∀ θ ∈ Icc α β,
      ‖(fun τ => g τ / (τ + t)) (ρ * exp (θ * I))‖ ≤ B / t := fun ρ hρ θ hθ => by
    have h3 := (hg ρ hρ θ hθ).2
    have h4 := far _ (re0 ρ hρ θ hθ)
    change ‖g (ρ * exp (θ * I)) / (ρ * exp (θ * I) + t)‖ ≤ B / t
    rw [norm_div]
    exact div_le_div₀ ((norm_nonneg _).trans h3) h3 ht h4
  have k := sector_cauchy (h := fun τ => g τ / (τ + t)) (C := B / t) hr hαβ d1 d2
  unfold sectorBdry
  rw [k, sub_self]

end Complex.CauchyHeine
