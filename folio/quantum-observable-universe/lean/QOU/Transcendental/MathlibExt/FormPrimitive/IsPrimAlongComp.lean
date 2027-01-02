/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.FormPrimitive.SubConst
import Mathlib.Topology.Connected.Clopen

/-!
# The composition of a primitive along a map with a map

Archimedean step: T2 `IsPrimAlong.comp`
-/

set_option autoImplicit false
open Filter Topology
open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {Z : Type*} [TopologicalSpace Z]

/-- **`G` is a primitive of `ω` along the map `f`.** -/
def IsPrimAlong (ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ) (f : Z → X) (G : Z → ℂ) : Prop :=
  ∀ z, ∃ W, IsPrim ω W (f z) ∧ ∀ᶠ w in 𝓝 z, G w = W (f w)

variable {ω ω' : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {f : Z → X} {G G' : Z → ℂ}

theorem IsPrimAlong.comp (h : IsPrimAlong ω f G) {Y : Type*} [TopologicalSpace Y] {g : Y → Z}
    (hg : Continuous g) : IsPrimAlong ω (f ∘ g) (G ∘ g) := fun y => by
  obtain ⟨W, hW, e⟩ := h (g y)
  exact ⟨W, hW, hg.continuousAt.eventually e⟩

end MathlibExt.FormPrimitive
