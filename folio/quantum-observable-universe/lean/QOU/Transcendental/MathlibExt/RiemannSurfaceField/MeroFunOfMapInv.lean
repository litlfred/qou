/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroFunInvMem

set_option autoImplicit false

/-!
# The field of meromorphic functions on a Riemann surface: `ofMap_inv`

Archimedean step: T3 `ofMap_inv`
-/

open Filter Topology

namespace RiemannSurfaceField

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace MeroFun

variable {X}

noncomputable instance : Inv (MeroFun X) := ⟨fun g => ⟨(g.1)⁻¹, inv_mem g⟩⟩

theorem ofMap_inv {f : X → ℂ} {hf} : (ofMap f hf)⁻¹ = ofMap f⁻¹ fun p => MeromorphicAt.inv (hf p) := rfl

end MeroFun

end RiemannSurfaceField
