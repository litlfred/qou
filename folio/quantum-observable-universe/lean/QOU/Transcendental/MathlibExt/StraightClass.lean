import QOU.Transcendental.MathlibExt.StraightClass.ClassMapStraight

/-!
# The class of an invariant form given by straight simplices

Let `A` be a real C*-algebra and let a group `Γ` act on the positive cone of `A` through `f : Γ → Aˣ`.
Integrating a closed invariant `p`-form over the straight simplices whose vertices are in one orbit gives a
linear form on `H_p(Γ, ℚ)`. It does not depend on the orbit, and it is natural in `Γ`.

Archimedean step: T3 `MathlibExt.HermitianSquares.straightClass_map`
-/

set_option autoImplicit false

namespace MathlibExt.HermitianSquares

open OrderedClique SmoothForms StandardForm Set

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  {A' : Type} [NormedRing A'] [NormedAlgebra ℝ A'] [StarRing A'] [StarModule ℝ A']
  [CStarRing A'] [FiniteDimensional ℝ A'] [CompleteSpace A']
  {Γ Γ' : Type} [Group Γ] [Group Γ']

/-- The linear forms are natural. -/
theorem straightClass_map (hA : Convex ℝ (squares A)) (f : Γ →* Aˣ) (α : Γ' →* Γ) {p : ℕ}
    (β : (action A).isotropyInvariants (1 : Aˣ →* (ℝ →L[ℝ] ℝ)) p 1) (z) :
    straightClass hA f β (KTheory.homologyMap ℚ α p z) = straightClass hA (f.comp α) β z := by
  refine (classMap_map (k := ℚ) (V := Γ') (W := Γ) univ_sublistClosed (fun _ _ _ => trivial) univ_sublistClosed
    (fun _ _ _ => trivial) α (fun v => α v) (fun g v => map_mul α g v) (fun _ _ => trivial)
    (isCocycle_straight hA f (orbitPt f) (orbitPt_smul f) β univ) (fun i _ => acyc_univ i) (fun i _ => acyc_univ i)
    trivial trivial z).trans ?_
  refine fullMap_congr (funext fun l => ?_) _
    (isCocycle_straight hA (f.comp α) (orbitPt (f.comp α)) (orbitPt_smul (f.comp α)) β univ) _
  exact congrArg (listIntegral hA p (invForm β)) (by rw [List.map_map]; rfl)

end MathlibExt.HermitianSquares
