import QOU.Transcendental.MathlibExt.CompactSurface.Orders.OrderComp

/-!
# Orders do not depend on the coordinate: `deriv_ne_zero_of_inverse`

One step towards `ordAt_comp`; see `Orders.lean`.

Archimedean step: T3 deriv_ne_zero_of_inverse
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology
open scoped Manifold ContDiff

namespace CompactSurface

section plane

/-- A map with a differentiable inverse has a nonzero derivative. -/
theorem deriv_ne_zero_of_inverse {τ σ : ℂ → ℂ} {w₀ : ℂ} (hτ : DifferentiableAt ℂ τ w₀)
    (hσ : DifferentiableAt ℂ σ (τ w₀)) (h : ∀ᶠ w in 𝓝 w₀, σ (τ w) = w) : deriv τ w₀ ≠ 0 := by
  intro h0
  have h1 := (hσ.hasDerivAt.comp w₀ hτ.hasDerivAt)
  rw [h0, mul_zero] at h1
  have h2 : HasDerivAt (fun w : ℂ => w) 0 w₀ :=
    h1.congr_of_eventuallyEq (h.mono fun w hw => hw.symm)
  exact one_ne_zero ((hasDerivAt_id w₀).unique h2)

end plane

end CompactSurface
