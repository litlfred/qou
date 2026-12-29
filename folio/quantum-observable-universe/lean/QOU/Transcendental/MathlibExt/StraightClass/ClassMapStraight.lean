import QOU.Transcendental.MathlibExt.StraightClass.OrbitPtSmul

/-!
# The class of an invariant form given by straight simplices, step 10 of 11: `classMap_straight`

The overview is in `QOU.Transcendental.MathlibExt.StraightClass`.

Archimedean step: T3 `MathlibExt.HermitianSquares.classMap_straight`
-/

set_option autoImplicit false

namespace MathlibExt.HermitianSquares

open OrderedClique SmoothForms StandardForm Set

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  {A' : Type} [NormedRing A'] [NormedAlgebra ℝ A'] [StarRing A'] [StarModule ℝ A']
  [CStarRing A'] [FiniteDimensional ℝ A'] [CompleteSpace A']
  {Γ Γ' : Type} [Group Γ] [Group Γ']

/-- **The linear form on the rational homology of a group `Γ` with a homomorphism to `Aˣ` that is given by the integrals
of an invariant form over straight simplices.** The group need not be discrete. -/
noncomputable def straightClass (hA : Convex ℝ (squares A)) (f : Γ →* Aˣ) {p : ℕ}
    (β : (action A).isotropyInvariants (1 : Aˣ →* (ℝ →L[ℝ] ℝ)) p 1) :
    groupHomology (Rep.trivial ℚ Γ ℚ) p →ₗ[ℚ] ℝ :=
  fullMap (isCocycle_straight hA f (orbitPt f) (orbitPt_smul f) β univ)

/-- The cone, as a `Γ`-set. -/
def ConePt (_ : Γ →* Aˣ) : Type := cone A

noncomputable instance (f : Γ →* Aˣ) : MulAction Γ (ConePt f) where
  smul g x := actPt (f g) x
  one_smul x := by
    change actPt (f 1) x = x
    rw [map_one]
    exact Subtype.ext ((action A).one_act _ (Subtype.prop (show cone A from x)))
  mul_smul g h x := by
    change actPt (f (g * h)) x = actPt (f g) (actPt (f h) x)
    rw [map_mul]
    exact actPt_mul _ _ _

instance (f : Γ →* Aˣ) : Nonempty (ConePt f) := ⟨(⟨1, one_mem_squares⟩ : cone A)⟩

/-- **Every equivariant map from a `Γ`-set gives the same linear form.** -/
theorem classMap_straight (hA : Convex ℝ (squares A)) (f : Γ →* Aˣ) {V : Type} [MulAction Γ V] (x : V → cone A)
    (hx : ∀ g v, x (g • v) = actPt (f g) (x v)) {p : ℕ}
    (β : (action A).isotropyInvariants (1 : Aˣ →* (ℝ →L[ℝ] ℝ)) p 1) {T : Set (List V)} (hT : SublistClosed T)
    (hG : ∀ g : Γ, ∀ l ∈ T, l.map (g • ·) ∈ T) (hT' : ∀ i ≤ p + 1, Acyc ℚ T i) (h₀ : [] ∈ T) (z) :
    classMap hT hG (isCocycle_straight hA f x hx β T) hT' h₀ z = straightClass hA f β z := by
  have hc := isCocycle_straight hA f (V := ConePt f) (fun x : ConePt f => (show cone A from x)) (fun _ _ => rfl) β univ
  have h (W : Type) [MulAction Γ W] (y : W → cone A) (hy : ∀ g v, y (g • v) = actPt (f g) (y v)) (S : Set (List W))
      (hS : SublistClosed S) (hG : ∀ g : Γ, ∀ l ∈ S, l.map (g • ·) ∈ S) (hS' : ∀ i ≤ p + 1, Acyc ℚ S i) (h₀ : [] ∈ S) :
      classMap hS hG (isCocycle_straight hA f y hy β S) hS' h₀ z = fullMap hc (KTheory.homologyMap ℚ (MonoidHom.id Γ) p z) := by
    refine Eq.trans ?_ (classMap_map (k := ℚ) (V := W) (W := ConePt f) hS hG univ_sublistClosed (fun _ _ _ => trivial)
      (MonoidHom.id Γ) y hy (fun _ _ => trivial) hc hS' (fun i _ => acyc_univ i) h₀ trivial z).symm
    refine classMap_congr _ _ (funext fun l => ?_) _ _ _ _ _
    exact congrArg (listIntegral hA p (invForm β)) (List.map_id (α := cone A) (l.map y)).symm
  exact (h V x hx T hT hG hT' h₀).trans (h Γ (orbitPt f) (orbitPt_smul f) univ univ_sublistClosed (fun _ _ _ => trivial)
    (fun i _ => acyc_univ i) trivial).symm

end MathlibExt.HermitianSquares
