import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Identities.IsUpper

/-!
# Identities between forms: `zero_or_zero`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `zero_or_zero`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries Asymptotics Equiv BringSchottkyRelation
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits
  MathlibExt.BringSchottkyPolynomial MathlibExt.BringSchottkyCoefficients
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {k : ℕ} {c d e : ℂ} {G : Fin 3 → ℂ → ℂ}

/-- Of two holomorphic functions on the half-plane with product zero one is zero. -/
theorem zero_or_zero {f g : ℂ → ℂ} (hf : ∀ τ : ℂ, 0 < τ.im → DifferentiableAt ℂ f τ)
    (hg : ∀ τ : ℂ, 0 < τ.im → DifferentiableAt ℂ g τ) (h : ∀ τ : ℂ, 0 < τ.im → f τ * g τ = 0) :
    (∀ τ : ℂ, 0 < τ.im → f τ = 0) ∨ ∀ τ : ℂ, 0 < τ.im → g τ = 0 := by
  have a : ∀ {f : ℂ → ℂ}, (∀ τ : ℂ, 0 < τ.im → DifferentiableAt ℂ f τ) →
      AnalyticOnNhd ℂ f {τ : ℂ | 0 < τ.im} := fun hf =>
    DifferentiableOn.analyticOnNhd (fun z hz => (hf z hz).differentiableWithinAt) isUpper.1
  exact (a hf).eq_zero_or_eq_zero_of_mul_eq_zero (a hg) h isUpper.2

end

end MathlibExt.BringSchottkyZeros
