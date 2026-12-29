import QOU.Transcendental.MathlibExt.StableStraightClass

/-!
# Straight classes at a complex place, step 1 of 2: `levelStraight_two`

The overview is in `QOU.Transcendental.MathlibExt.StraightComplexPlace`.

Archimedean step: T3 `MathlibExt.BorelRegulator.levelStraight_two`
-/

set_option autoImplicit false

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module StableBloch CategoryTheory PlaneBlochMap

open QOU.Archimedean PlaneConfiguration

variable {R : Type} [CommRing R] {α β : Type} [Fintype (α ⊕ β)] (φ : ∀ w : α ⊕ β, R →+* PlaceField w)

/-- The homomorphism to `ℂ` at a complex place. -/
noncomputable def complexHomAt (w : β) : R →+* ℂ := φ (Sum.inr w)

/-- The imaginary part at a complex place. -/
noncomputable def imAt (w : β) : Dual ℝ (∀ v : α ⊕ β, PlaceField v) :=
  { toFun := fun z => Complex.im (z (Sum.inr w)), map_add' := fun _ _ => rfl, map_smul' := fun r z => by
      change Complex.im (r • (z (Sum.inr w) : ℂ)) = _
      rw [Complex.smul_im]; rfl }

/-- The component at a complex place. -/
noncomputable def compAt (w : β) : RealPoints (fun v : α ⊕ β => PlaceField v) (Fin 2) →⋆ₐ[ℝ] Plane :=
  Pi.evalStarAlgHom ℝ (fun v : α ⊕ β => EndAlgebra (PlaceField v) (Fin 2)) (Sum.inr w)

/-- **On `GL₂(R)` the form at a complex place is a multiple of the Bloch–Wigner function of the Bloch map.** -/
theorem levelStraight_two [ManyUnits R] {c : ℝ} (hc : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → crossIntegral z = c * FiveTermProof.blochD z) (w : β) (x) :
    levelStraight φ 2 3 (imAt w) x = c * dilogRat (complexHomAt φ w) (ratBloch ℚ (homologyMap ℚ (levelGLEquiv R 2).toMonoidHom 3 x)) := by
  let f : LinearMap.GeneralLinearGroup R (Fin 2 → R) →* Planeˣ := (Units.map (compAt (α := α) w : RealPoints (fun v : α ⊕ β => PlaceField v) (Fin 2) →* Plane)).comp (toRealPoints φ)
  rw [← traceStraight_eq (complexHomAt φ w) hc f (fun γ i => ?_)]
  · exact (traceStraight_comp convex_plane convex_squares (compAt w) f (levelEmbedding φ 2) (α := (levelGLEquiv R 2).toMonoidHom)
      (fun γ => rfl) 3 imTr x).symm
  · have h := DiscreteLinearGroup.extend_vec φ (Sum.inr w) γ.val (e₀ R)
    have h' := congrArg (fun x : EuclideanSpace (PlaceField (Sum.inr w : α ⊕ β)) (Fin 2) => x i) h
    rw [e₀, DiscreteLinearGroup.vec_single] at h'
    refine Eq.trans ?_ h'
    have b : (EuclideanSpace.basisFun (Fin 2) (PlaceField (Sum.inr w : α ⊕ β))).toBasis 0 = EuclideanSpace.single 0 1 := by
      rw [OrthonormalBasis.coe_toBasis, EuclideanSpace.basisFun_apply]
    rw [b]
    rfl

end MathlibExt.BorelRegulator
