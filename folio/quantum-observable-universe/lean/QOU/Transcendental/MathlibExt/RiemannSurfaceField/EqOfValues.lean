/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.HasValuePull

set_option autoImplicit false

/-!
# Biholomorphic maps and the field of meromorphic functions: `eq_of_values`

Archimedean step: T3 `eq_of_values`
-/

open Filter Topology RiemannRoch

open scoped Manifold

namespace RiemannSurfaceField

section iso

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [T1Space X] [ConnectedSpace X] [CompactSpace X]
  [IsManifold 𝓘(ℂ) 1 X] [TopologicalSpace Y] [ChartedSpace ℂ Y] [T1Space Y] [ConnectedSpace Y] [CompactSpace Y]
  [IsManifold 𝓘(ℂ) 1 Y] {m n : ℕ} {F : X → X → Fin m → ℂ} (hF : IsEmbedding F) {G : Y → Y → Fin n → ℂ} (hG : IsEmbedding G)

include hG in
omit [CompactSpace Y] [IsManifold 𝓘(ℂ) 1 Y] in
/-- The values of the meromorphic functions determine the point. -/
theorem eq_of_values {q q' : Y} (h : ∀ f c, HasValue q f c → HasValue q' f c) : q = q' := by
  obtain ⟨-, l, hl, -⟩ := hG.immersion q
  have h1 := fun i => h _ _ (hG.hasValue_quot hl i)
  have h2 := hG.ne_zero_of_values hl h1
  refine hG.inj q q' (G q q l / G q' q' l) (funext fun i => ?_)
  have h3 := (h1 i).unique (hG.hasValue_quot h2 i)
  rw [Pi.smul_apply, smul_eq_mul]
  field_simp at h3 ⊢
  linear_combination h3

end iso

end RiemannSurfaceField
