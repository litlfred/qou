/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.IsEmbeddingExistsOrderOne
import QOU.MathlibExt.FunctionPoints.Points

set_option autoImplicit false

/-!
# Quotients of homogeneous coordinates: `quot_inv`

Archimedean step: T3 `quot_inv`
-/

open Filter Topology RiemannRoch

open scoped Manifold

namespace RiemannSurfaceField.IsEmbedding

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [T1Space X] [CompactSpace X] [ConnectedSpace X]
  [IsManifold 𝓘(ℂ) 1 X] {ι : Type*} {F : X → X → ι → ℂ} (h : IsEmbedding F)

/-- The quotient of two homogeneous coordinates as a meromorphic function. -/
noncomputable def quot (i j : ι) : MeroFun X := MeroFun.ofMap (ratio F i j) (h.mero_ratio i j)

omit [T1Space X] [CompactSpace X] [ConnectedSpace X] [IsManifold 𝓘(ℂ) 1 X] in
theorem quot_inv (i j : ι) : (h.quot i j)⁻¹ = h.quot j i :=
  MeroFun.ofMap_inv.trans (MeroFun.ofMap_eq.2 fun _ => .of_forall fun _ => inv_div _ _)

end RiemannSurfaceField.IsEmbedding
