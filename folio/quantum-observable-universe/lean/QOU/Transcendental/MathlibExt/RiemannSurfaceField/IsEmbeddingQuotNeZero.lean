/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.IsEmbeddingQuotInv

set_option autoImplicit false

/-!
# Quotients of homogeneous coordinates: `quot_ne_zero`

Archimedean step: T3 `quot_ne_zero`
-/

open Filter Topology RiemannRoch

open scoped Manifold

namespace RiemannSurfaceField.IsEmbedding

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [T1Space X] [CompactSpace X] [ConnectedSpace X]
  [IsManifold 𝓘(ℂ) 1 X] {ι : Type*} {F : X → X → ι → ℂ} (h : IsEmbedding F)

omit [CompactSpace X] [IsManifold 𝓘(ℂ) 1 X] in
theorem quot_ne_zero {p q : X} {i j : ι} (hi : F p p i ≠ 0) (hj : F q q j ≠ 0) : h.quot i j ≠ 0 := fun h0 => by
  have h1 := MeroFun.ofMap_eq_zero.1 h0 p
  have := punctured_neBot p
  obtain ⟨x, a, b, c⟩ := (h1.and ((h.eventually_coord_ne hi p).and (h.eventually_coord_ne hj p))).exists
  exact div_ne_zero b c a

end RiemannSurfaceField.IsEmbedding
