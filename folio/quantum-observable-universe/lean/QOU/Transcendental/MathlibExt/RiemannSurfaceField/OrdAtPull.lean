/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.CompactSurface.Pullback.PullOrdAt
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.BiholoEquiv

set_option autoImplicit false

/-!
# Every compact Riemann surface and its function field: `ordAt_pull`

Archimedean step: T3 `ordAt_pull`
-/

open Filter Topology RiemannSurfaceField RiemannRoch Polynomial
open scoped Manifold ContDiff

namespace RiemannSurfaceField

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X] [CompactSpace X] [ConnectedSpace X]

/-- The order is not changed by a biholomorphic map. -/
theorem ordAt_pull (φ : X ≃ₜ X) (h1 : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ) (h2 : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ.symm) (p : X) (f : MeroFun X) :
    MeroFun.ordAt p (MeroFun.pull φ h1 f) = MeroFun.ordAt (φ p) f := by
  obtain ⟨f, hf, rfl⟩ := f.exists_ofMap
  rw [MeroFun.pull_ofMap, MeroFun.ordAt_mk, MeroFun.ordAt_mk]
  exact congrArg _ (CompactSurface.pull_ordAt φ h1 h2 ⟨f, hf⟩ p).2

end RiemannSurfaceField
