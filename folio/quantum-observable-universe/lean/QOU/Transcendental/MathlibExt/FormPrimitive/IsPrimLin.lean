/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.FormPrimitive.IsPrimAlongComp

/-!
# A linear combination of primitives

Archimedean step: T2 `IsPrim.lin`
-/

set_option autoImplicit false
open Filter Topology
open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {Z : Type*} [TopologicalSpace Z]

variable {ω ω' : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {f : Z → X} {G G' : Z → ℂ}

theorem IsPrim.lin {W W' : X → ℂ} {p : X} (h : IsPrim ω W p) (h' : IsPrim ω' W' p) (a b : ℂ) :
    IsPrim (a • ω + b • ω') (fun x => a * W x + b * W' x) p := by
  filter_upwards [h, h'] with x h1 h2
  exact (h1.const_smul a).add (h2.const_smul b)

end MathlibExt.FormPrimitive
