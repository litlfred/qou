/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.SurfaceFunctionField.IsEmbeddingQuotMul

set_option autoImplicit false

/-!
# The meromorphic functions on a projective curve: `IsEmbedding.quot_div`

Archimedean step: T3 `IsEmbedding.quot_div`
-/

open Filter Topology RiemannRoch MvPolynomial

open scoped Manifold ContDiff

namespace RiemannSurfaceField

section relations

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [T1Space X] [ConnectedSpace X] {ι : Type*}
  {F : X → X → ι → ℂ} (h : IsEmbedding F)

theorem IsEmbedding.quot_div {p : X} {l : ι} (hl : F p p l ≠ 0) (i j : ι) : h.quot i l / h.quot j l = h.quot i j := by
  rw [div_eq_mul_inv, h.quot_inv, h.quot_mul hl]

end relations

end RiemannSurfaceField
