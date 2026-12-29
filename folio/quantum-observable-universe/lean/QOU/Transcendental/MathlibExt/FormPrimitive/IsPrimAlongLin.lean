/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.FormPrimitive.IsPrimLin

/-!
# A linear combination of primitives along a map

Archimedean step: T2 `IsPrimAlong.lin`
-/

set_option autoImplicit false
open Filter Topology
open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {Z : Type*} [TopologicalSpace Z]

variable {ω ω' : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {f : Z → X} {G G' : Z → ℂ}

theorem IsPrimAlong.lin (h : IsPrimAlong ω f G) (h' : IsPrimAlong ω' f G') (a b : ℂ) :
    IsPrimAlong (a • ω + b • ω') f fun z => a * G z + b * G' z := fun z => by
  obtain ⟨W, hW, e⟩ := h z
  obtain ⟨W', hW', e'⟩ := h' z
  refine ⟨_, hW.lin hW' a b, ?_⟩
  filter_upwards [e, e'] with w h1 h2
  rw [h1, h2]

end MathlibExt.FormPrimitive
