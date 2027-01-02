/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.FormPrimitive.IsPrimAlongLin

/-!
# A primitive along a map plus a constant

Archimedean step: T2 `IsPrimAlong.add_const`
-/

set_option autoImplicit false
open Filter Topology
open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {Z : Type*} [TopologicalSpace Z]

variable {ω ω' : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {f : Z → X} {G G' : Z → ℂ}

theorem IsPrimAlong.add_const (h : IsPrimAlong ω f G) (c : ℂ) :
    IsPrimAlong ω f fun z => G z + c := fun z => by
  obtain ⟨W, hW, e⟩ := h z
  refine ⟨fun x => W x + c, hW.mono fun x hx => ?_, e.mono fun w hw => by simp only [hw]⟩
  have := hx.add (hasMFDerivAt_const (I := 𝓘(ℂ)) (I' := 𝓘(ℂ)) c x)
  exact this.congr_mfderiv (add_zero _)

end MathlibExt.FormPrimitive
