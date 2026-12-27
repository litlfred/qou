import QOU.Transcendental.MathlibExt.StraightTraceClass.TraceStraightComp

/-!
# The straight classes of the standard trace forms, step 6 of 9: `traceStraight_eq_zero_of_commute`

The overview is in `QOU.Transcendental.MathlibExt.StraightTraceClass`.

Archimedean step: T3 `MathlibExt.HermitianSquares.traceStraight_eq_zero_of_commute`
-/

set_option autoImplicit false

namespace MathlibExt.HermitianSquares

open OrderedClique SmoothForms StandardForm Set

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  {A' : Type} [NormedRing A'] [NormedAlgebra ℝ A'] [StarRing A'] [StarModule ℝ A']
  [CStarRing A'] [FiniteDimensional ℝ A'] [CompleteSpace A']
  {Γ Γ' : Type} [Group Γ] [Group Γ']

section Traces

/-- The classes vanish in degree at least two when the algebra is commutative. -/
theorem traceStraight_eq_zero_of_commute (hA : Convex ℝ (squares A)) (f : Γ →* Aˣ) (h : ∀ a b : A, a * b = b * a)
    {p : ℕ} (hp : 2 ≤ p) (τ : traces A) (z) : traceStraight hA f p τ z = 0 := by
  obtain ⟨p, rfl⟩ := Nat.exists_eq_add_of_le' hp
  have h₀ : traceInvariants (p + 2) τ = 0 := by
    refine Subtype.ext (ContinuousAlternatingMap.ext fun v => ?_)
    exact (congrArg τ.1 (standardForm_eq_zero_of_commute p _ fun i j => h _ _)).trans (map_zero _)
  rw [traceStraight, h₀, straightClass_zero]

end Traces

end MathlibExt.HermitianSquares
