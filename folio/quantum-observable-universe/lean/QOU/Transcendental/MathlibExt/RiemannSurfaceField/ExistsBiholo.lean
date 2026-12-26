/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.ExistsPointMap

set_option autoImplicit false

/-!
# Biholomorphic maps and the field of meromorphic functions: `exists_biholo`

Archimedean step: T3 `exists_biholo`
-/

open Filter Topology RiemannRoch

open scoped Manifold

namespace RiemannSurfaceField

section iso

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [T1Space X] [ConnectedSpace X] [CompactSpace X]
  [IsManifold 𝓘(ℂ) 1 X] [TopologicalSpace Y] [ChartedSpace ℂ Y] [T1Space Y] [ConnectedSpace Y] [CompactSpace Y]
  [IsManifold 𝓘(ℂ) 1 Y] {m n : ℕ} {F : X → X → Fin m → ℂ} (hF : IsEmbedding F) {G : Y → Y → Fin n → ℂ} (hG : IsEmbedding G)

include hF hG in
/-- **An isomorphism of the fields of meromorphic functions comes from exactly one biholomorphic map.** -/
theorem exists_biholo (e : MeroFun Y ≃ₐ[ℂ] MeroFun X) : ∃ φ : X ≃ₜ Y, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ ∧
    MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ.symm ∧ ∀ p f, MeroFun.ordAt p (e f) = MeroFun.ordAt (φ p) f := by
  obtain ⟨φ, hφ⟩ := exists_point_map hF hG e
  obtain ⟨ψ, hψ⟩ := exists_point_map hG hF e.symm
  have d1 : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ := mdifferentiable_of_ord hG (e := (e : MeroFun Y →ₐ[ℂ] MeroFun X)) hφ
  have d2 : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) ψ := mdifferentiable_of_ord hF (e := (e.symm : MeroFun X →ₐ[ℂ] MeroFun Y)) hψ
  refine ⟨⟨⟨φ, ψ, fun p => hF.field_and_points.2.1 (funext fun f => ?_), fun q => hG.field_and_points.2.1 (funext fun f => ?_)⟩,
    d1.continuous, d2.continuous⟩, d1, d2, hφ⟩
  · beta_reduce
    rw [← hψ, ← hφ, e.apply_symm_apply]
  · beta_reduce
    rw [← hφ, ← hψ, e.symm_apply_apply]

end iso

end RiemannSurfaceField
