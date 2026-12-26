import QOU.Transcendental.HyperbolicVolume.Neumann.UnfoldSum

/-!
# The integral of an invariant form with support in the translates of a set

Let `f dx ∧ dy ∧ dt` be invariant under `Γ`, with support in the translates of a set `N` that is disjoint from its translates. Then the
integral over a fundamental domain is the integral over `N`.

Archimedean step: T3 setIntegral_eq_of_disjoint
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **The integral over a fundamental domain is the integral over `N`.** -/
theorem setIntegral_eq_of_disjoint {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (hD : D ⊆ upperHalfSpace)
    (h : IsFundamentalDomain Γ D hypVolume) {f : (Fin 3 → ℝ) → ℂ}
    (hf : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, ((γ • p) 2 : ℂ) ^ 3 * f (γ • p) = (p 2 : ℂ) ^ 3 * f p)
    {N : Set (Fin 3 → ℝ)} (hN : MeasurableSet N) (hNU : N ⊆ upperHalfSpace) (hdis : ∀ γ : Γ, ∀ p ∈ N, γ • p ∈ N → γ = 1)
    (hsupp : ∀ p ∈ upperHalfSpace, f p ≠ 0 → ∃ γ : Γ, γ • p ∈ N) (hi : IntegrableOn f N) : ∫ p in D, f p = ∫ p in N, f p := by
  simpa using And.right <| setIntegral_sum_eq_of_disjoint (κ := Unit) hD h (f := fun _ => f) (fun _ => hf) (N := fun _ => N) (fun _ => hN) (fun _ => hNU)
    (fun _ => hdis) (fun _ => hsupp) fun _ => hi

end QOU.HyperbolicVolume.Neumann
