/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.FormPrimitive.IsPrimAddConst

/-!
# The integral along a constant path

Archimedean step: T2 `HasIntegral.refl`
-/

set_option autoImplicit false

open Filter Topology

open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]
  {ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {x y z : X} {c d : ℂ}

open unitInterval

/-- **The integral of `ω` along the path `γ` is `c`.** -/
def HasIntegral (ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ) (γ : Path x y) (c : ℂ) : Prop :=
  ∃ G : I → ℂ, IsPrimAlong ω γ G ∧ G 1 - G 0 = c

theorem HasIntegral.refl (hω : ∃ W, IsPrim ω W x) : HasIntegral ω (Path.refl x) 0 := by
  obtain ⟨W, hW⟩ := hω
  exact ⟨fun _ => W x, fun _ => ⟨W, hW, Eventually.of_forall fun _ => rfl⟩, sub_self _⟩

end MathlibExt.FormPrimitive
