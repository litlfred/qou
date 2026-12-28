/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.FormPrimitive.IsTorusMapMemOfClosed
import QOU.Transcendental.MathlibExt.FormPrimitive.ExistsLift
import QOU.Transcendental.MathlibExt.FormPrimitive.PathIntegral
import QOU.Transcendental.MathlibExt.FormPrimitive.Sum

/-!
# Integrals along closed paths

If `ω` has a primitive modulo the group `Λ`, then its integral along a closed path is in `Λ`.

Archimedean step: T2 `periodSubgroup_le`
-/

set_option autoImplicit false

open Filter Topology unitInterval

open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]
  {ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {x y : X} {c : ℂ}

/-- **The periods of the forms `ω`**: the vectors of their integrals along one closed path through
`x`. -/
def periodSubgroup [IsManifold 𝓘(ℂ) 1 X] {n : ℕ} (ω : Fin n → ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ)
    (hω : ∀ c x, ∃ W, IsPrim (ω c) W x) (x : X) : AddSubgroup (Fin n → ℂ) where
  carrier := {v | ∃ γ : Path x x, ∀ c, HasIntegral (ω c) γ (v c)}
  zero_mem' := ⟨Path.refl x, fun c => HasIntegral.refl (hω c x)⟩
  add_mem' := by
    rintro v w ⟨γ, h⟩ ⟨γ', h'⟩
    exact ⟨γ.trans γ', fun c => (h c).trans (h' c)⟩
  neg_mem' := by
    rintro v ⟨γ, h⟩
    exact ⟨γ.symm, fun c => (h c).symm⟩

/-- The periods do not depend on the point. -/
theorem periodSubgroup_le [IsManifold 𝓘(ℂ) 1 X] {n : ℕ} {ω : Fin n → ∀ x : X,
    TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ}
    (hω : ∀ c x, ∃ W, IsPrim (ω c) W x) {δ : Path x y} {d : Fin n → ℂ}
    (hd : ∀ c, HasIntegral (ω c) δ (d c)) : periodSubgroup ω hω y ≤ periodSubgroup ω hω x := by
  rintro v ⟨γ, h⟩
  refine ⟨(δ.trans γ).trans δ.symm, fun c => ?_⟩
  have h1 := ((hd c).trans (h c)).trans (hd c).symm
  rwa [show d c + v c + -d c = v c by ring] at h1

end MathlibExt.FormPrimitive
