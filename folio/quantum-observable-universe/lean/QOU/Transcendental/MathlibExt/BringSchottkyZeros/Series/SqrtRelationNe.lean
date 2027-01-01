import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Series.SchottkyNe

/-!
# Convergence of the theta constants: `sqrt_relation_ne`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `sqrt_relation_ne`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries BringSiegelFixedLine BringSchottkyRelation
  MathlibExt.BringSchottkyCoefficients
open MathlibExt.SingularModuli
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {f g : PowerSeries ℤ} {F G : ℂ → ℂ}

/-- No choice of square roots, continuous or not, satisfies the Schottky relation on the whole
half-plane. -/
theorem sqrt_relation_ne {x y z : ℂ → ℂ}
    (hx : ∀ τ : ℂ, 0 < τ.im → x τ ^ 2 = prodP ![0, 0, 0, 0] 0 τ)
    (hy : ∀ τ : ℂ, 0 < τ.im → y τ ^ 2 = prodP ![0, 0, 0, 1] 0 τ)
    (hz : ∀ τ : ℂ, 0 < τ.im → z τ ^ 2 = prodP ![0, 0, 0, 0] 1 τ) :
    ∃ τ : ℂ, 0 < τ.im ∧ x τ ≠ y τ + z τ := by
  obtain ⟨τ, hτ, h⟩ := schottky_ne
  refine ⟨τ, hτ, fun e => h ?_⟩
  rw [← hx τ hτ, ← hy τ hτ, ← hz τ hτ, norm3_sq, e]
  ring

end

end MathlibExt.BringSchottkyZeros
