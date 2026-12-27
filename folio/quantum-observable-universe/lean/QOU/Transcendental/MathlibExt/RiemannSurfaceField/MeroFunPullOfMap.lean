/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroAtCompBiholo

set_option autoImplicit false

/-!
# Biholomorphic maps and the field of meromorphic functions: `MeroFun.pull_ofMap`

Archimedean step: T3 `MeroFun.pull_ofMap`
-/

open Filter Topology RiemannRoch

open scoped Manifold

namespace RiemannSurfaceField

section pull

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [TopologicalSpace Y] [ChartedSpace ℂ Y]

/-- The composition of meromorphic functions with a biholomorphic map. -/
def MeroFun.pull [IsManifold 𝓘(ℂ) 1 X] [IsManifold 𝓘(ℂ) 1 Y] (φ : X ≃ₜ Y) (hφ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ) : MeroFun Y →ₐ[ℂ] MeroFun X where
  toFun g := ⟨g.1.compTendsto φ (homeo_codiscrete φ), by
    obtain ⟨_, f, hf, rfl⟩ := g
    exact ⟨f ∘ φ, fun p => (hf (φ p)).comp_biholo hφ, rfl⟩⟩
  map_one' := rfl
  map_mul' a b := by
    obtain ⟨_, f, hf, rfl⟩ := a
    obtain ⟨_, g, hg, rfl⟩ := b
    rfl
  map_zero' := rfl
  map_add' a b := by
    obtain ⟨_, f, hf, rfl⟩ := a
    obtain ⟨_, g, hg, rfl⟩ := b
    rfl
  commutes' _ := rfl

theorem MeroFun.pull_ofMap [IsManifold 𝓘(ℂ) 1 X] [IsManifold 𝓘(ℂ) 1 Y] (φ : X ≃ₜ Y) (hφ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ) (f : Y → ℂ) (hf) :
    MeroFun.pull φ hφ (MeroFun.ofMap f hf) = MeroFun.ofMap (f ∘ φ) fun p => (hf (φ p)).comp_biholo hφ := rfl

end pull

end RiemannSurfaceField
