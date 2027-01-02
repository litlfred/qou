/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.AnnulusStrand

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# One strand in the annulus

Two facts for the last step: a turn of the strand `F` is a turn of `E` in the other direction, up to
crossings, a new pair of strands and the closing of a pair (`turn_dual`), and the affine algebra on one
strand is commutative (`AnnulusStrand.comm`).
-/

namespace MathlibExt.AffineTower

variable {R : Type*} [CommRing R] {A : ℕ → Type*} [∀ n, Ring (A n)] [∀ n, Algebra R (A n)]
  (T : AffineTower R A)

/-- If the first algebra is central in the second, then the affine algebra on one strand commutes. -/
theorem one_comm (cen : ∀ (u : A 0) (g : A 1), T.ι 0 u * g = g * T.ι 0 u) {a b : A 1}
    (ha : a ∈ T.P 1) (hb : b ∈ T.P 1) : a * b = b * a := by
  have hP : T.P 1 = Algebra.adjoin R ((((T.P 0).map (T.ι 0) : Subalgebra R (A 1)) : Set (A 1)) ∪
      {((T.X 0 : (A 1)ˣ) : A 1), (((T.X 0)⁻¹ : (A 1)ˣ) : A 1)}) := rfl
  rw [hP] at ha hb
  refine Set.centralizer_centralizer_comm_of_comm ?_ _
    (Algebra.adjoin_le_centralizer_centralizer R _ ha) _
    (Algebra.adjoin_le_centralizer_centralizer R _ hb)
  rintro a (⟨u, -, rfl⟩ | ha) b hb -
  all_goals change _ * _ = _ * _
  · exact cen u b
  rcases hb with ⟨u, -, rfl⟩ | hb
  · exact (cen u a).symm
  rcases ha with rfl | ha <;> rcases hb with rfl | hb
  · rfl
  · rw [Set.mem_singleton_iff.1 hb, Units.mul_inv, Units.inv_mul]
  · rw [Set.mem_singleton_iff.1 ha, Units.mul_inv, Units.inv_mul]
  · rw [Set.mem_singleton_iff.1 ha, Set.mem_singleton_iff.1 hb]

end MathlibExt.AffineTower

namespace MathlibExt.HTr

open CategoryTheory MonoidalCategory BraidedCategory

universe r v u

variable {R : Type r} [CommRing R] {C : Type u} [Category.{v} C]
  [Preadditive C] [Linear R C] [MonoidalCategory C] [MonoidalPreadditive C]
  [MonoidalLinear R C] [BraidedCategory C]

theorem incl_add {X Y : C} (f g : X ⟶ Y) :
    (incl (R := R)).map (f + g) = incl.map f + incl.map g := by
  change ofHom R _ = ofHom R _ + ofHom R _
  unfold ofHom
  rw [← cls_add]
  simp
  rfl

theorem incl_zero {X Y : C} : (incl (R := R)).map (0 : X ⟶ Y) = 0 := by
  have := incl_smul (R := R) (0 : R) (0 : X ⟶ Y)
  rwa [zero_smul, zero_smul] at this

theorem turn_unit : turn R (𝟙_ C) = 𝟙 (⟨𝟙_ C⟩ : HTr R C) := by
  change cls R (𝟙_ C) _ = ofHom R _
  unfold ofHom
  refine congrArg (cls R (𝟙_ C)) ?_
  change _ = (ρ_ (𝟙_ C)).hom ≫ 𝟙 _ ≫ (λ_ (𝟙_ C)).inv
  rw [Category.id_comp, ← unitors_equal, Iso.hom_inv_id]

theorem snake {D : Type u} [Category.{v} D] [MonoidalCategory D] {E F : D} (a : F ⟶ F)
    (n : 𝟙_ D ⟶ E ⊗ F) (e : F ⊗ E ⟶ 𝟙_ D)
    (z : (ρ_ F).inv ≫ F ◁ n ≫ (α_ F E F).inv ≫ e ▷ F ≫ (λ_ F).hom = 𝟙 _) :
    (ρ_ F).inv ≫ F ◁ n ≫ (α_ F E F).inv ≫ (a ▷ E ≫ e) ▷ F ≫ (λ_ F).hom = a := by
  rw [comp_whiskerRight, Category.assoc, ← associator_inv_naturality_left_assoc,
    whisker_exchange_assoc, ← rightUnitor_inv_naturality_assoc, z, Category.comp_id]

variable {E F : C} [ExactPairing F E] [ExactPairing E F]

theorem turn_dual (ev : ε_ E F = (β_ E F).inv ≫ ε_ F E) : turn R F =
    (incl (R := R)).map ((ρ_ F).inv ≫ F ◁ η_ E F ≫ (α_ F E F).inv ≫ (β_ F E).hom ▷ F) ≫
      turnInv (R := R) F E ▷ (⟨F⟩ : HTr R C) ▷ (⟨F⟩ : HTr R C) ≫
        incl.map (ε_ F E ▷ F ≫ (λ_ F).hom) := by
  have h : (incl (R := R)).map (ε_ F E) = turn R (E ⊗ F) ≫ incl.map (ε_ F E) := by
    rw [← turn_natural, turn_unit]; exact (Category.comp_id _).symm
  rw [turn_tensor, Category.assoc, Category.assoc, Category.assoc, ← incl.map_comp, ← ev] at h
  have h2 : (turn R F ▷ (⟨E⟩ : HTr R C)) ≫ incl.map (ε_ E F) =
      incl.map (β_ F E).hom ≫ turnInv (R := R) F E ▷ (⟨F⟩ : HTr R C) ≫ incl.map (ε_ F E) := by
    rw [h, ← comp_whiskerRight_assoc, turnInv_turn, id_whiskerRight, Category.id_comp,
      ← Functor.map_comp_assoc, Iso.hom_inv_id, incl.map_id]
    exact (Category.id_comp _).symm
  have h3 := congrArg (fun f => (ρ_ (⟨F⟩ : HTr R C)).inv ≫ (⟨F⟩ : HTr R C) ◁ incl.map (η_ E F) ≫
    (α_ (⟨F⟩ : HTr R C) ⟨E⟩ ⟨F⟩).inv ≫ f ▷ (⟨F⟩ : HTr R C) ≫ (λ_ (⟨F⟩ : HTr R C)).hom) h2
  refine Eq.trans ?_ (h3.trans ?_)
  · symm
    have z : (ρ_ (⟨F⟩ : HTr R C)).inv ≫ (⟨F⟩ : HTr R C) ◁ incl.map (η_ E F) ≫
        (α_ (⟨F⟩ : HTr R C) ⟨E⟩ ⟨F⟩).inv ≫ incl.map (ε_ E F) ▷ (⟨F⟩ : HTr R C) ≫
          (λ_ (⟨F⟩ : HTr R C)).hom = 𝟙 _ := by
      refine carry (?_ : (ρ_ F).inv ≫ F ◁ η_ E F ≫ (α_ F E F).inv ≫ ε_ E F ▷ F ≫ (λ_ F).hom = 𝟙 _)
        (by carry_tac) rfl
      rw [ExactPairing.coevaluation_evaluation_assoc]; simp
    exact snake (turn R F) (incl.map (η_ E F)) (incl.map (ε_ E F)) z
  · beta_reduce
    rw [incl.map_comp, incl.map_comp, incl.map_comp, incl.map_comp, comp_whiskerRight, comp_whiskerRight,
      ← incl_whiskerLeft, ← incl_whiskerRight, ← incl_whiskerRight]
    simp only [Category.assoc]
    rfl

namespace AnnulusStrand

variable (H : AnnulusStrand R E F)

/-- **The affine algebra on one strand is commutative.** -/
theorem comm (x y : (⟨E⟩ : HTr R C) ⟶ ⟨E⟩)
    (hx : (End.of ((𝟙_ (HTr R C)) ◁ x : 𝟙_ (HTr R C) ⊗ ⟨E⟩ ⟶ _) : End (Strand.U (⟨E⟩ : HTr R C) 1)) ∈ H.strand.tower.P 1)
    (hy : (End.of ((𝟙_ (HTr R C)) ◁ y : 𝟙_ (HTr R C) ⊗ ⟨E⟩ ⟶ _) : End (Strand.U (⟨E⟩ : HTr R C) 1)) ∈ H.strand.tower.P 1) :
    x ≫ y = y ≫ x := by
  have key : ∀ a ∈ H.strand.tower.P 1, ∀ b ∈ H.strand.tower.P 1, a * b = b * a := by
    have full : ∀ g : End (Strand.U (⟨E⟩ : HTr R C) 1), ∃ g' : (⟨E⟩ : HTr R C) ⟶ ⟨E⟩,
        g = End.of ((𝟙_ (HTr R C)) ◁ g') := fun g =>
      ⟨(λ_ _).inv ≫ g.asHom ≫ (λ_ _).hom, by
        refine End.ext ?_
        change g.asHom = 𝟙_ (HTr R C) ◁ _
        rw [← cancel_mono (λ_ (⟨E⟩ : HTr R C)).hom, leftUnitor_naturality]
        simp only [← Category.assoc, Iso.hom_inv_id]
        exact congrArg (· ≫ _) (Category.id_comp g.asHom).symm⟩
    have cen : ∀ (u : End (Strand.U (⟨E⟩ : HTr R C) 0)) (g : End (Strand.U (⟨E⟩ : HTr R C) 1)),
        H.strand.tower.ι 0 u * g = g * H.strand.tower.ι 0 u := by
      intro u g
      obtain ⟨g', rfl⟩ := full g
      exact End.ext (whisker_exchange u.asHom g')
    exact fun a ha b hb => H.strand.tower.one_comm cen ha hb
  have h := key _ hy _ hx
  have h' : (𝟙_ (HTr R C)) ◁ (x ≫ y) = (𝟙_ (HTr R C)) ◁ (y ≫ x) := by
    rw [MonoidalCategory.whiskerLeft_comp, MonoidalCategory.whiskerLeft_comp]; exact congrArg End.asHom h
  have h2 := congrArg (fun f => (λ_ _).inv ≫ f ≫ (λ_ _).hom) h'
  simpa using h2

end AnnulusStrand

end MathlibExt.HTr
