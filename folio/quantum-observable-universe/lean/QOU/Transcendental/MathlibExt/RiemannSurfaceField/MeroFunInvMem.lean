/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroFunAlgebraMapEq

set_option autoImplicit false

/-!
# The field of meromorphic functions on a Riemann surface: `inv_mem`

Archimedean step: T3 `inv_mem`
-/

open Filter Topology

namespace RiemannSurfaceField

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace MeroFun

variable {X}

theorem inv_mem (g : meroSubring X) : (g : Germ (codiscrete X) ℂ)⁻¹ ∈ meroSubring X := by
  obtain ⟨_, f, hf, rfl⟩ := g
  exact ⟨f⁻¹, fun p => MeromorphicAt.inv (hf p), rfl⟩

end MeroFun

end RiemannSurfaceField
