import MathlibExt.RibbonPartialTrace

/-!
# The braiding of an object with itself in a ribbon category

* `ptrR_braiding`: the partial trace of the braiding of `X` with itself is the twist of `X`;
* `braiding_self_eq_id`: if that braiding is a scalar, `X` has trivial twist and quantum dimension
  `1`, then the braiding is the identity.

-- Ref: [turaev1994] Turaev, Quantum Invariants of Knots and 3-Manifolds, de Gruyter 1994, Ch. I §2
-/

set_option autoImplicit false

namespace MathlibExt

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory

namespace RibbonTrace

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C] [RightRigidCategory C]
  [RibbonCategory C]

/-- **A curl is a twist**: closing one strand of the braiding of `X` with itself gives the twist. -/
theorem ptrR_braiding (X : C) : ptrR (β_ X X).hom = twist X := by
  have h : X ◁ η_ X Xᘁ ≫ (β_ X (X ⊗ Xᘁ)).hom = (ρ_ X).hom ≫ (λ_ X).inv ≫ η_ X Xᘁ ▷ X := by
    rw [braiding_naturality_right, braiding_tensorUnit_right, Category.assoc]
  calc ptrR (β_ X X).hom
      = twist X ≫ (𝟙 X ⊗≫ X ◁ η_ X Xᘁ ⊗≫ (β_ X X).hom ▷ Xᘁ ⊗≫ X ◁ (β_ X Xᘁ).hom ⊗≫
          X ◁ ε_ X Xᘁ ⊗≫ 𝟙 X) := by
        rw [ptrR, ← braiding_naturality_left, rcap]
        calc _ = 𝟙 X ⊗≫ (X ◁ η_ X Xᘁ ≫ twist X ▷ (X ⊗ Xᘁ)) ⊗≫ (β_ X X).hom ▷ Xᘁ ⊗≫
              X ◁ (β_ X Xᘁ).hom ⊗≫ X ◁ ε_ X Xᘁ ⊗≫ 𝟙 X := by monoidal
          _ = _ := by rw [whisker_exchange]; monoidal
    _ = twist X ≫ (𝟙 X ⊗≫ (X ◁ η_ X Xᘁ ≫ (β_ X (X ⊗ Xᘁ)).hom) ⊗≫ X ◁ ε_ X Xᘁ ⊗≫ 𝟙 X) := by
        rw [braiding_tensor_right_hom]; monoidal
    _ = twist X ≫ (𝟙 X ⊗≫ ((λ_ X).inv ≫ η_ X Xᘁ ▷ X ≫ (α_ X Xᘁ X).hom ≫ X ◁ ε_ X Xᘁ ≫
          (ρ_ X).hom) ⊗≫ 𝟙 X) := by rw [h]; monoidal
    _ = _ := by
        have := ExactPairing.evaluation_coevaluation X Xᘁ
        rw [reassoc_of% this]; monoidal

variable [Preadditive C] [MonoidalPreadditive C] {R : Type*} [CommRing R] [Linear R C]
  [MonoidalLinear R C]

theorem ptrR_smul {X Y : C} (r : R) (f : X ⊗ Y ⟶ X ⊗ Y) : ptrR (r • f) = r • ptrR f := by
  simp only [ptrR, monoidalComp, Linear.smul_comp, MonoidalLinear.smul_whiskerRight,
    Linear.comp_smul]

/-- If the braiding of `X` with itself is a scalar `u`, then the twist of `X` is `u` times the
quantum dimension. -/
theorem twist_of_braiding_smul {X : C} {u d : R} (hu : (β_ X X).hom = u • 𝟙 _)
    (hd : dimR X = d • 𝟙 _) : twist X = (u * d) • 𝟙 X := by
  rw [← ptrR_braiding, hu, ptrR_smul, ptrR_id, hd, MonoidalLinear.whiskerLeft_smul, mul_smul]
  congr 1
  simp only [monoidalComp, Linear.smul_comp, Linear.comp_smul]
  congr 1
  monoidal

/-- **A scalar braiding of an object of dimension `1` with itself is its twist.** So an object with
trivial twist and dimension `1` braids trivially with itself. -/
theorem braiding_self_eq_id {X : C} {u : R} (hu : (β_ X X).hom = u • 𝟙 _) (hd : dimR X = 𝟙 _)
    (hθ : twist X = 𝟙 X) (hX : Function.Injective fun r : R => r • 𝟙 X) :
    (β_ X X).hom = 𝟙 _ := by
  have h := twist_of_braiding_smul (d := (1 : R)) hu (by rw [hd, one_smul])
  have h1 : u = 1 := hX (by simpa only [mul_one, one_smul, hθ] using h.symm)
  rw [hu, h1, one_smul]

end RibbonTrace

end MathlibExt
