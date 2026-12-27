/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.MeroAtComp
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroFunAlgebraMapEq

set_option autoImplicit false

/-!
# Quotients of Riemann surfaces: `pullback_ofMap`

`pullback`: the composition of meromorphic functions with a holomorphic map.

Archimedean step: T3 `pullback_ofMap`
-/

open Filter Topology RiemannSurfaceField

open scoped Manifold ContDiff

namespace RiemannSurfaceQuotient

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [TopologicalSpace Y] [ChartedSpace ℂ Y]
  [IsManifold 𝓘(ℂ) 1 X] [IsManifold 𝓘(ℂ) 1 Y] {π : X → Y}

/-- The composition of meromorphic functions with a holomorphic map. -/
def pullback (hπ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) π) (hp : ∀ p, Tendsto π (𝓝[≠] p) (𝓝[≠] (π p))) : MeroFun Y →ₐ[ℂ] MeroFun X where
  toFun g := ⟨g.1.compTendsto π fun _ hs =>
      eventually_codiscrete.2 fun p => (hp p).eventually (eventually_codiscrete.1 hs (π p)), by
    obtain ⟨_, f, hf, rfl⟩ := g
    exact ⟨f ∘ π, fun p => meroAt_comp hπ (hf (π p)), rfl⟩⟩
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

theorem pullback_ofMap (hπ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) π) (hp : ∀ p, Tendsto π (𝓝[≠] p) (𝓝[≠] (π p))) (f : Y → ℂ) (hf) :
    pullback hπ hp (MeroFun.ofMap f hf) = MeroFun.ofMap (f ∘ π) fun p => meroAt_comp hπ (hf (π p)) := rfl

end RiemannSurfaceQuotient
