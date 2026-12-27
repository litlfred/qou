/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.IsEmbeddingExistsCoordinate

set_option autoImplicit false

/-!
# Values of meromorphic functions: `IsEmbedding.ne_zero_of_values`

Archimedean step: T3 `IsEmbedding.ne_zero_of_values`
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
/-- A coordinate with a value at `q` for all quotients with denominator `xₗ` does not have `xₗ = 0` at `q`. -/
theorem IsEmbedding.ne_zero_of_values {q₀ q : Y} {l : Fin n} (h0 : G q₀ q₀ l ≠ 0) {c : Fin n → ℂ}
    (hc : ∀ i, HasValue q (hG.quot i l) (c i)) : G q q l ≠ 0 := fun hq => by
  obtain ⟨-, j, hj, -⟩ := hG.immersion q
  have h1 := hasValue_ofMap.1 (hc j)
  have h2 := hG.tendsto_ratio hj l
  rw [hq, zero_div] at h2
  have h3 := h1.mul h2
  rw [mul_zero] at h3
  have := punctured_neBot q
  refine one_ne_zero (tendsto_nhds_unique (tendsto_const_nhds.congr' ?_) h3)
  filter_upwards [hG.eventually_coord_ne h0 q, hG.eventually_coord_ne hj q] with x a b
  rw [ratio, ratio, div_mul_div_cancel₀ a, div_self b]

end maps

end RiemannSurfaceField
