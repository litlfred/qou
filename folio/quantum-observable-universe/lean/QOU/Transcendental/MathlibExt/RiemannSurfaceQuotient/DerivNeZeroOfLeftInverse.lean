/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Complex.Basic

set_option autoImplicit false

/-!
# Quotients of Riemann surfaces: `deriv_ne_zero_of_leftInverse`

Archimedean step: T3 `deriv_ne_zero_of_leftInverse`
-/

open Filter Topology

namespace RiemannSurfaceQuotient

/-- A function with a differentiable local inverse has a derivative that is not zero. -/
theorem deriv_ne_zero_of_leftInverse {A D : ℂ → ℂ} {a : ℂ} (hA : DifferentiableAt ℂ A a) (hD : DifferentiableAt ℂ D (A a))
    (h : ∀ᶠ z in 𝓝 a, D (A z) = z) : deriv A a ≠ 0 := fun h0 => by
  have h1 := (hD.hasDerivAt.comp a hA.hasDerivAt).deriv
  rw [Filter.EventuallyEq.deriv_eq (f₁ := D ∘ A) (f := id) h, deriv_id, h0, mul_zero] at h1
  exact one_ne_zero h1

end RiemannSurfaceQuotient
