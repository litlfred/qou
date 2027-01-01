import QOU.Transcendental.MathlibExt.StraightClass.DInvForm

/-!
# The class of an invariant form given by straight simplices, step 6 of 11: `listIntegral_actPt`

The overview is in `QOU.Transcendental.MathlibExt.StraightClass`.

Archimedean step: T3 `MathlibExt.HermitianSquares.listIntegral_actPt`
-/

set_option autoImplicit false

namespace MathlibExt.HermitianSquares

open OrderedClique SmoothForms StandardForm Set

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  {A' : Type} [NormedRing A'] [NormedAlgebra ℝ A'] [StarRing A'] [StarModule ℝ A']
  [CStarRing A'] [FiniteDimensional ℝ A'] [CompleteSpace A']
  {Γ Γ' : Type} [Group Γ] [Group Γ']

/-- The action of a unit on the points of the cone. -/
noncomputable def actPt (g : Aˣ) (x : cone A) : cone A := ⟨(action A).act g x, (action A).mapsTo g x.2⟩

/-- The integral of an invariant form does not change when the simplex is moved by a unit. -/
theorem listIntegral_actPt (hA : Convex ℝ (squares A)) {p : ℕ}
    (β : (action A).isotropyInvariants (1 : Aˣ →* (ℝ →L[ℝ] ℝ)) p 1) (g : Aˣ) (l : List (cone A)) :
    listIntegral hA p (invForm β) (l.map (actPt g)) = listIntegral hA p (invForm β) l := by
  have h := ((action A).mem_invariants_one_iff (invForm β)).1 ((invariantForms p).symm β).2 g
  conv_rhs => rw [← h]
  exact (listIntegral_pull hA hA (sandwich (g : A) (star (g : A))) ((action A).mapsTo g) p (invForm β) l).symm

end MathlibExt.HermitianSquares
