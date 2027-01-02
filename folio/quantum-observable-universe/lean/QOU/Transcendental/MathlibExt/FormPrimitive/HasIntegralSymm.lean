/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.FormPrimitive.ExistsLift
import QOU.Transcendental.MathlibExt.FormPrimitive.PathIntegral
import QOU.Transcendental.MathlibExt.FormPrimitive.Sum

/-!
# The integral along the reversed path

Archimedean step: T2 `HasIntegral.symm`
-/

set_option autoImplicit false

open Filter Topology unitInterval

open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]
  {ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {x y : X} {c : ℂ}

theorem HasIntegral.symm {γ : Path x y} (h : HasIntegral ω γ c) : HasIntegral ω γ.symm (-c) := by
  obtain ⟨G, hG, rfl⟩ := h
  refine ⟨G ∘ σ, hG.comp unitInterval.continuous_symm, ?_⟩
  simp

end MathlibExt.FormPrimitive
