/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.FormPrimitive.HasIntegralSymm

/-!
# The integral of a linear combination of forms

Archimedean step: T2 `HasIntegral.sum`
-/

set_option autoImplicit false

open Filter Topology unitInterval

open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]
  {ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {x y : X} {c : ℂ}

theorem HasIntegral.sum {n : ℕ} {ω : Fin n → ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {γ : Path x y}
    {c : Fin n → ℂ} (h : ∀ j, HasIntegral (ω j) γ (c j)) (a : Fin n → ℂ) :
    HasIntegral (∑ j, a j • ω j) γ (∑ j, a j * c j) := by
  choose G hG hc using h
  refine ⟨_, IsPrimAlong.sum hG a, ?_⟩
  simp only [← hc, mul_sub, Finset.sum_sub_distrib]

end MathlibExt.FormPrimitive
