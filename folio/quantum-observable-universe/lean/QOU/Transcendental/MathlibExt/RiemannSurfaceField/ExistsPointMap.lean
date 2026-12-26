/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.EqOfValues

set_option autoImplicit false

/-!
# Biholomorphic maps and the field of meromorphic functions: `exists_point_map`

Archimedean step: T3 `exists_point_map`
-/

open Filter Topology RiemannRoch

open scoped Manifold

namespace RiemannSurfaceField

section iso

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [T1Space X] [ConnectedSpace X] [CompactSpace X]
  [IsManifold 𝓘(ℂ) 1 X] [TopologicalSpace Y] [ChartedSpace ℂ Y] [T1Space Y] [ConnectedSpace Y] [CompactSpace Y]
  [IsManifold 𝓘(ℂ) 1 Y] {m n : ℕ} {F : X → X → Fin m → ℂ} (hF : IsEmbedding F) {G : Y → Y → Fin n → ℂ} (hG : IsEmbedding G)

include hF hG in
theorem exists_point_map (e : MeroFun Y ≃ₐ[ℂ] MeroFun X) : ∃ φ : X → Y, ∀ p f, MeroFun.ordAt p (e f) = MeroFun.ordAt (φ p) f := by
  have h1 : ∀ p : X, (fun f => MeroFun.ordAt p (e f)) ∈ curvePoints ℂ (MeroFun Y) := fun p => by
    have hp : MeroFun.ordAt p ∈ curvePoints ℂ (MeroFun X) := hF.field_and_points.2.2 ▸ ⟨p, rfl⟩
    have ne : ∀ {x}, x ≠ 0 → e x ≠ 0 := fun hx => (map_ne_zero_iff e e.injective).2 hx
    refine ⟨⟨fun x y hx hy => ?_, fun x y hx hy hxy => ?_, ?_⟩, ?_, fun c hc => ?_⟩
    · rw [map_mul]; exact hp.1.mul _ _ (ne hx) (ne hy)
    · rw [map_add]; exact hp.1.add _ _ (ne hx) (ne hy) (by rw [← map_add]; exact ne hxy)
    · obtain ⟨x, hx, h⟩ := hp.1.surj
      exact ⟨e.symm x, (map_ne_zero_iff _ e.symm.injective).2 hx, by rw [e.apply_symm_apply]; exact h⟩
    · beta_reduce; rw [map_zero]; exact hp.2.1
    · beta_reduce; rw [e.commutes]; exact hp.2.2 c hc
  rw [← hG.field_and_points.2.2] at h1
  choose φ hφ using h1
  exact ⟨φ, fun p f => (congrFun (hφ p) f).symm⟩

end iso

end RiemannSurfaceField
