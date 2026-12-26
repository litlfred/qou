/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.HasValueExistsLift

set_option autoImplicit false

/-!
# Values of meromorphic functions: `hasValue_map`

Archimedean step: T3 `hasValue_map`
-/

open Filter Topology

open scoped Manifold

namespace RiemannSurfaceField

section maps

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [T1Space X] [ConnectedSpace X]
  [TopologicalSpace Y] [ChartedSpace ℂ Y] [T1Space Y] [ConnectedSpace Y] [CompactSpace Y]
  {n : ℕ} {G : Y → Y → Fin n → ℂ} (hG : IsEmbedding G) {φ : X → Y} {e : MeroFun Y →ₐ[ℂ] MeroFun X}
  (he : ∀ p f, MeroFun.ordAt p (e f) = MeroFun.ordAt (φ p) f)

include he in
omit [CompactSpace Y] in
theorem hasValue_map {p : X} {f : MeroFun Y} {c : ℂ} : HasValue p (e f) c ↔ HasValue (φ p) f c := by
  rw [HasValue, HasValue, ← he, map_sub, e.commutes, ← map_eq_zero_iff e e.toRingHom.injective, map_sub, e.commutes]

end maps

end RiemannSurfaceField
