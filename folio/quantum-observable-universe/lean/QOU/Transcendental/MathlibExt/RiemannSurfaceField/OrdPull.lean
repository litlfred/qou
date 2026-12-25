/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.ExistsBiholo

set_option autoImplicit false

/-!
# Biholomorphic maps and the field of meromorphic functions: `ord_pull`

Archimedean step: T3 `ord_pull`
-/

open Filter Topology RiemannRoch

open scoped Manifold

namespace RiemannSurfaceField

section iso

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [T1Space X] [ConnectedSpace X] [CompactSpace X]
  [IsManifold 𝓘(ℂ) 1 X] [TopologicalSpace Y] [ChartedSpace ℂ Y] [T1Space Y] [ConnectedSpace Y] [CompactSpace Y]
  [IsManifold 𝓘(ℂ) 1 Y] {m n : ℕ} {F : X → X → Fin m → ℂ} (hF : IsEmbedding F) {G : Y → Y → Fin n → ℂ} (hG : IsEmbedding G)

/-- The orders of `f ∘ φ`, for a biholomorphic map `φ`. -/
theorem ord_pull (hF : IsEmbedding F) (hG : IsEmbedding G) (φ : X ≃ₜ Y) (h1 : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ)
    (h2 : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ.symm) (p : X) (f : MeroFun Y) :
    MeroFun.ordAt p (MeroFun.pull φ h1 f) = MeroFun.ordAt (φ p) f := by
  let e := MeroFun.pullEquiv φ h1 h2
  obtain ⟨φ', hφ'⟩ := exists_point_map hF hG e
  have h3 : φ p = φ' p := eq_of_values hG fun f c hc => by
    have := (hasValue_pull φ h1).2 hc
    exact (hasValue_map (e := (e : MeroFun Y →ₐ[ℂ] MeroFun X)) hφ').1 this
  rw [h3]
  exact hφ' p f

end iso

end RiemannSurfaceField
