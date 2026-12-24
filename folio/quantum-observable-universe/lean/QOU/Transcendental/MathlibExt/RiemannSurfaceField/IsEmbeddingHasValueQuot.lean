/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.HasValueMap

set_option autoImplicit false

/-!
# Values of meromorphic functions: `IsEmbedding.hasValue_quot`

Archimedean step: T3 `IsEmbedding.hasValue_quot`
-/

open Filter Topology

open scoped Manifold

namespace RiemannSurfaceField

section maps

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [T1Space X] [ConnectedSpace X]
  [TopologicalSpace Y] [ChartedSpace ℂ Y] [T1Space Y] [ConnectedSpace Y] [CompactSpace Y]
  {n : ℕ} {G : Y → Y → Fin n → ℂ} (hG : IsEmbedding G) {φ : X → Y} {e : MeroFun Y →ₐ[ℂ] MeroFun X}
  (he : ∀ p f, MeroFun.ordAt p (e f) = MeroFun.ordAt (φ p) f)

include hG

omit [CompactSpace Y] in
theorem IsEmbedding.hasValue_quot {q : Y} {l : Fin n} (hl : G q q l ≠ 0) (i : Fin n) :
    HasValue q (hG.quot i l) (G q q i / G q q l) :=
  hasValue_ofMap.2 (hG.tendsto_ratio hl i)

end maps

end RiemannSurfaceField
