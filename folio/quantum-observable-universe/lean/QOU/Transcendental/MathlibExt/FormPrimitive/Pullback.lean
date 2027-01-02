/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.FormPrimitive.Along

/-!
# Primitives along a map, for a pullback and for a sum of forms

A primitive of `ω` along `φ ∘ f` is a primitive of the pullback `φ^* ω` along `f`.

Archimedean step: T2 `IsPrimAlong.pullback`
-/

set_option autoImplicit false
open Filter Topology
open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {Z : Type*} [TopologicalSpace Z]
  {ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {f : Z → X} {G : Z → ℂ}

theorem IsPrimAlong.pullback {φ : X → X} (hφ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ)
    (h : IsPrimAlong ω (φ ∘ f) G) :
    IsPrimAlong (fun x => (ω (φ x)).comp (mfderiv 𝓘(ℂ) 𝓘(ℂ) φ x)) f G := fun z => by
  obtain ⟨W, hW, e⟩ := h z
  refine ⟨W ∘ φ, ?_, e⟩
  filter_upwards [(hφ (f z)).continuousAt.eventually hW] with x hx
  exact HasMFDerivAt.comp x hx (hφ x).hasMFDerivAt

end MathlibExt.FormPrimitive
