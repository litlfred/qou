import QOU.Transcendental.MathlibExt.InvariantFormsComparison.DConst

/-!
# Group cohomology as the cohomology of invariant forms, step 4 of 8: `exists_d_eq`

The overview is in `QOU.Transcendental.MathlibExt.InvariantFormsComparison`.

Archimedean step: T3 `SmoothForms.exists_d_eq`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace CategoryTheory CategoryTheory.Limits
open scoped Topology ContDiff

section

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {U : Opens E}

variable [CompleteSpace F] {p : E}

/-- The Poincaré lemma for smooth forms on a star-shaped open set. -/
theorem exists_d_eq (hp : StarConvex ℝ p (U : Set E)) {n : ℕ} (η : smoothForms F U (n + 1))
    (h : d η = 0) : ∃ ζ : smoothForms F U n, d ζ = η := by
  obtain ⟨ζ, h₁, h₂⟩ := Poincare.exists_extDeriv_eq (m := ⊤) U.isOpen hp le_top η.2.1
    fun x hx => by rw [← d_apply η hx, h]; rfl
  refine ⟨ofFun ζ h₁, ext fun x hx => ?_⟩
  rw [d_apply _ hx, (ofFun_eventuallyEq h₁ hx).extDeriv_eq, h₂ x hx]

end

end MathlibExt.SmoothForms
