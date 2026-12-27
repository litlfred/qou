/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.MeroAtComp

set_option autoImplicit false

/-!
# Biholomorphic maps and the field of meromorphic functions: `MeroAt.comp_biholo`

Archimedean step: T3 `MeroAt.comp_biholo`
-/

open Filter Topology RiemannRoch

open scoped Manifold

namespace RiemannSurfaceField

section pull

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [TopologicalSpace Y] [ChartedSpace ℂ Y]

/-- A meromorphic function composed with a biholomorphic map is meromorphic. -/
theorem MeroAt.comp_biholo [IsManifold 𝓘(ℂ) 1 X] [IsManifold 𝓘(ℂ) 1 Y] {φ : X ≃ₜ Y} (hφ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ) {f : Y → ℂ} {p : X}
    (hf : MeroAt f (φ p)) : MeroAt (f ∘ φ) p :=
  RiemannSurfaceQuotient.meroAt_comp hφ hf

end pull

end RiemannSurfaceField
