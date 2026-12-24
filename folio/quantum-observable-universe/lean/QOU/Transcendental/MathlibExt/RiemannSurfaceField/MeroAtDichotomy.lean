/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.OrderAtEqTop

set_option autoImplicit false

/-!
# Meromorphic functions on a Riemann surface, in the charts: `MeroAt.dichotomy`

Archimedean step: T3 `MeroAt.dichotomy`
-/

open Filter Topology

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

theorem MeroAt.dichotomy {p : X} {f : X → ℂ} (hf : MeroAt f p) : (∀ᶠ x in 𝓝[≠] p, f x = 0) ∨ ∀ᶠ x in 𝓝[≠] p, f x ≠ 0 :=
  (MeromorphicAt.eventually_eq_zero_or_eventually_ne_zero hf).imp (eventually_coord (Q := fun w => w = 0)).1
    (eventually_coord (Q := fun w => w ≠ 0)).1

end RiemannSurfaceField
