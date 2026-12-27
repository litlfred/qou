import QOU.Transcendental.MathlibExt.StraightClass.ListIntegralActPt

/-!
# The class of an invariant form given by straight simplices, step 7 of 11: `isCocycle_straight`

The overview is in `QOU.Transcendental.MathlibExt.StraightClass`.

Archimedean step: T3 `MathlibExt.HermitianSquares.isCocycle_straight`
-/

set_option autoImplicit false

namespace MathlibExt.HermitianSquares

open OrderedClique SmoothForms StandardForm Set

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  {A' : Type} [NormedRing A'] [NormedAlgebra ℝ A'] [StarRing A'] [StarModule ℝ A']
  [CStarRing A'] [FiniteDimensional ℝ A'] [CompleteSpace A']
  {Γ Γ' : Type} [Group Γ] [Group Γ']

/-- **The cocycle of an invariant form**: the integrals over the straight simplices with vertices in the image of an
equivariant map from a `Γ`-set. -/
theorem isCocycle_straight (hA : Convex ℝ (squares A)) (f : Γ →* Aˣ) {V : Type} [MulAction Γ V] (x : V → cone A)
    (hx : ∀ g v, x (g • v) = actPt (f g) (x v)) {p : ℕ}
    (β : (action A).isotropyInvariants (1 : Aˣ →* (ℝ →L[ℝ] ℝ)) p 1) (T : Set (List V)) :
    IsCocycle ℚ Γ T p fun l => listIntegral hA p (invForm β) (l.map x) where
  smul g l _ := by
    rw [← listIntegral_actPt hA β (f g) (l.map x), List.map_map, List.map_map]
    exact congrArg _ (List.map_congr_left fun v _ => hx g v)
  bdry l hl := by
    have e := bdry_map (k := ℚ) x (Finsupp.single l 1)
    rw [Finsupp.mapDomain_single, bdry_single, bdry_single, one_smul, one_smul] at e
    rw [← value_map, ← e]
    exact value_bdryList_listIntegral hA p _ (d_invForm β) _ (by rw [List.length_map]; exact hl.2)

end MathlibExt.HermitianSquares
