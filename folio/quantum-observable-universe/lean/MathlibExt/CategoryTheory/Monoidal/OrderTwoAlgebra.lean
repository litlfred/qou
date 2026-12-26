import MathlibExt.CategoryTheory.Monoidal.SeparableAlgebra
import Mathlib.CategoryTheory.Preadditive.Biproducts
import Mathlib.CategoryTheory.Monoidal.Braided.Basic

/-!
# The algebra `1 ⊕ g` of an object of order two

Let `g` be an object of a monoidal category with a pairing `φ : g ⊗ g ⟶ 1` that is associative,
`φ ▷ g = g ◁ φ` up to the associator and the unitors. Then `1 ⊕ g` is an algebra (`algebra`).

* `assoc_of_braiding`: in a braided category the pairing is associative as soon as the braiding of
  `g` with itself is the identity;
* `isCommMonObj`: the algebra is then commutative;
* `isCommMonObj_iff`: for an invertible pairing it is commutative only then;
* `separable`: it is separable when `φ` is an isomorphism and `2` is invertible.

-- Ref: [kirillov-ostrik2002] Theorem 6.1, type `D_{even}`.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory MonObj Limits

namespace CategoryTheory.SeparableAlgebra

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-! ## Separability from a central element -/

/-- An algebra with a central element `e : 1 ⟶ A ⊗ A` that multiplies to the unit is separable. -/
theorem separable_of_central {A : C} [MonObj A] (e : 𝟙_ C ⟶ A ⊗ A) (h1 : e ≫ μ[A] = η[A])
    (hc : (ρ_ A).inv ≫ A ◁ e ≫ (α_ A A A).inv ≫ μ[A] ▷ A =
      (λ_ A).inv ≫ e ▷ A ≫ (α_ A A A).hom ≫ A ◁ μ[A]) : Separable A := by
  refine ⟨(ρ_ A).inv ≫ A ◁ e ≫ (α_ A A A).inv ≫ μ[A] ▷ A, ?_, ?_, ?_⟩
  · simp only [Category.assoc]
    rw [mul_assoc, Iso.inv_hom_id_assoc, ← MonoidalCategory.whiskerLeft_comp_assoc, h1, mul_one,
      Iso.inv_hom_id]
  · calc _ = A ◁ (ρ_ A).inv ≫ A ◁ A ◁ e ≫ (α_ A A (A ⊗ A)).inv ≫ (α_ (A ⊗ A) A A).inv ≫
          ((α_ A A A).hom ≫ A ◁ μ[A] ≫ μ[A]) ▷ A := by monoidal
      _ = A ◁ (ρ_ A).inv ≫ A ◁ A ◁ e ≫ (α_ A A (A ⊗ A)).inv ≫ (α_ (A ⊗ A) A A).inv ≫
          (μ[A] ▷ A ≫ μ[A]) ▷ A := by rw [mul_assoc]
      _ = (ρ_ (A ⊗ A)).inv ≫ ((A ⊗ A) ◁ e ≫ μ[A] ▷ (A ⊗ A)) ≫ (α_ A A A).inv ≫ μ[A] ▷ A := by
          monoidal
      _ = _ := by rw [whisker_exchange]; monoidal
  · rw [hc]
    calc _ = (λ_ A).inv ▷ A ≫ e ▷ A ▷ A ≫ (α_ A A A).hom ▷ A ≫ (α_ A (A ⊗ A) A).hom ≫
          A ◁ (μ[A] ▷ A ≫ μ[A]) := by monoidal
      _ = (λ_ A).inv ▷ A ≫ e ▷ A ▷ A ≫ (α_ A A A).hom ▷ A ≫ (α_ A (A ⊗ A) A).hom ≫
          A ◁ ((α_ A A A).hom ≫ A ◁ μ[A] ≫ μ[A]) := by rw [mul_assoc]
      _ = (λ_ (A ⊗ A)).inv ≫ (e ▷ (A ⊗ A) ≫ (A ⊗ A) ◁ μ[A]) ≫ (α_ A A A).hom ≫ A ◁ μ[A] := by
          monoidal
      _ = _ := by rw [← whisker_exchange]; monoidal

end CategoryTheory.SeparableAlgebra

namespace CategoryTheory.OrderTwo

open SeparableAlgebra

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] {g : C}

/-- The pairing `φ : g ⊗ g ⟶ 1` is associative. -/
def Assoc (φ : g ⊗ g ⟶ 𝟙_ C) : Prop :=
  φ ▷ g ≫ (λ_ g).hom = (α_ g g g).hom ≫ g ◁ φ ≫ (ρ_ g).hom

/-- **A trivial self-braiding makes every pairing associative.** -/
theorem assoc_of_braiding [BraidedCategory C] (φ : g ⊗ g ⟶ 𝟙_ C) (h : (β_ g g).hom = 𝟙 _) :
    Assoc φ := by
  have h1 : (β_ g (g ⊗ g)).hom = (α_ g g g).inv := by
    rw [BraidedCategory.braiding_tensor_right_hom, h]; simp
  have h2 := BraidedCategory.braiding_naturality_right g φ
  rw [h1] at h2
  have h3 := congrArg (fun f => (α_ g g g).hom ≫ f ≫ (λ_ g).hom) h2
  simp only [Category.assoc, Iso.hom_inv_id_assoc, braiding_leftUnitor] at h3
  exact h3.symm

variable [Preadditive C] {b : BinaryBicone (𝟙_ C) g}

/-- Morphisms out of the image of `1 ⊕ g` under an additive functor are determined on the two
summands. -/
theorem map_ext {D : Type*} [Category D] [Preadditive D] (F : C ⥤ D) [F.Additive]
    (hb : b.IsBilimit) {X : D} {f f' : F.obj b.pt ⟶ X} (h0 : F.map b.inl ≫ f = F.map b.inl ≫ f')
    (h1 : F.map b.inr ≫ f = F.map b.inr ≫ f') : f = f' := by
  rw [← Category.id_comp f, ← Category.id_comp f', ← F.map_id, ← IsBilimit.binary_total hb]
  simp only [Functor.map_add, Functor.map_comp, Preadditive.add_comp, Category.assoc, h0, h1]

variable [MonoidalPreadditive C]

theorem right_ext (hb : b.IsBilimit) {X Z : C} {f f' : b.pt ⊗ Z ⟶ X}
    (h0 : b.inl ▷ Z ≫ f = b.inl ▷ Z ≫ f') (h1 : b.inr ▷ Z ≫ f = b.inr ▷ Z ≫ f') : f = f' :=
  map_ext (tensorRight Z) hb h0 h1

theorem left_ext (hb : b.IsBilimit) {X Z : C} {f f' : Z ⊗ b.pt ⟶ X}
    (h0 : Z ◁ b.inl ≫ f = Z ◁ b.inl ≫ f') (h1 : Z ◁ b.inr ≫ f = Z ◁ b.inr ≫ f') : f = f' :=
  map_ext (tensorLeft Z) hb h0 h1

variable (b) in
/-- The multiplication of `1 ⊕ g`: the unitors, and `φ` on `g ⊗ g`. -/
def mul (φ : g ⊗ g ⟶ 𝟙_ C) : b.pt ⊗ b.pt ⟶ b.pt :=
  b.fst ▷ b.pt ≫ (λ_ b.pt).hom +
    b.snd ▷ b.pt ≫ (g ◁ b.fst ≫ (ρ_ g).hom ≫ b.inr + g ◁ b.snd ≫ φ ≫ b.inl)

variable (φ : g ⊗ g ⟶ 𝟙_ C)

@[reassoc]
theorem inl_mul : b.inl ▷ b.pt ≫ mul b φ = (λ_ b.pt).hom := by
  simp only [mul, Preadditive.comp_add, ← comp_whiskerRight_assoc, BinaryBicone.inl_fst,
    BinaryBicone.inl_snd]
  simp

@[reassoc]
theorem inr_inr_mul : b.inr ▷ b.pt ≫ mul b φ =
    g ◁ b.fst ≫ (ρ_ g).hom ≫ b.inr + g ◁ b.snd ≫ φ ≫ b.inl := by
  simp only [mul, Preadditive.comp_add, ← comp_whiskerRight_assoc, BinaryBicone.inr_fst,
    BinaryBicone.inr_snd]
  simp

@[reassoc]
theorem mul_inl (hb : b.IsBilimit) : b.pt ◁ b.inl ≫ mul b φ = (ρ_ b.pt).hom := by
  refine right_ext hb ?_ ?_
  · rw [← whisker_exchange_assoc, inl_mul, leftUnitor_naturality, rightUnitor_naturality,
      unitors_equal]
  · rw [← whisker_exchange_assoc, inr_inr_mul, rightUnitor_naturality]
    simp [← MonoidalCategory.whiskerLeft_comp_assoc]

@[reassoc]
theorem inr_mul_inr : g ◁ b.inr ≫ b.inr ▷ b.pt ≫ mul b φ = φ ≫ b.inl := by
  rw [inr_inr_mul]
  simp [← MonoidalCategory.whiskerLeft_comp_assoc]

@[reassoc]
theorem inr_mul_inl (hb : b.IsBilimit) :
    g ◁ b.inl ≫ b.inr ▷ b.pt ≫ mul b φ = (ρ_ g).hom ≫ b.inr := by
  rw [whisker_exchange_assoc, mul_inl φ hb, rightUnitor_naturality]

theorem mul_assoc' (hb : b.IsBilimit) (hφ : Assoc φ) :
    (α_ b.pt b.pt b.pt).inv ≫ mul b φ ▷ b.pt ≫ mul b φ = b.pt ◁ mul b φ ≫ mul b φ := by
  refine right_ext hb ?_ ?_
  · rw [associator_inv_naturality_left_assoc, ← comp_whiskerRight_assoc, inl_mul,
      ← whisker_exchange_assoc, inl_mul]
    simp
  refine map_ext (tensorRight b.pt ⋙ tensorLeft g) hb ?_ ?_
  · change g ◁ b.inl ▷ b.pt ≫ _ = g ◁ b.inl ▷ b.pt ≫ _
    calc _ = (α_ _ _ _).inv ≫ (g ◁ b.inl ≫ b.inr ▷ b.pt ≫ mul b φ) ▷ b.pt ≫ mul b φ := by monoidal
      _ = g ◁ (λ_ _).hom ≫ b.inr ▷ b.pt ≫ mul b φ := by rw [inr_mul_inl φ hb]; monoidal
      _ = _ := by rw [← inl_mul φ, MonoidalCategory.whiskerLeft_comp_assoc, whisker_exchange_assoc]
  change g ◁ b.inr ▷ b.pt ≫ _ = g ◁ b.inr ▷ b.pt ≫ _
  refine map_ext (tensorLeft g ⋙ tensorLeft g) hb ?_ ?_
  · change g ◁ g ◁ b.inl ≫ _ = g ◁ g ◁ b.inl ≫ _
    calc _ = (α_ _ _ _).inv ≫ (g ⊗ g) ◁ b.inl ≫ (g ◁ b.inr ≫ b.inr ▷ b.pt ≫ mul b φ) ▷ b.pt ≫
          mul b φ := by monoidal
      _ = (α_ _ _ _).inv ≫ (φ ≫ b.inl) ▷ 𝟙_ C ≫ (ρ_ _).hom := by
          rw [inr_mul_inr, whisker_exchange_assoc, mul_inl φ hb]
      _ = g ◁ (ρ_ g).hom ≫ g ◁ b.inr ≫ b.inr ▷ b.pt ≫ mul b φ := by rw [inr_mul_inr]; monoidal
      _ = g ◁ (g ◁ b.inl ≫ b.inr ▷ b.pt ≫ mul b φ) ≫ b.inr ▷ b.pt ≫ mul b φ := by
          rw [inr_mul_inl φ hb]; monoidal
      _ = _ := by
          simp only [MonoidalCategory.whiskerLeft_comp, Category.assoc]
          rw [whisker_exchange_assoc]
  · change g ◁ g ◁ b.inr ≫ _ = g ◁ g ◁ b.inr ≫ _
    calc _ = (α_ _ _ _).inv ≫ (g ⊗ g) ◁ b.inr ≫ (g ◁ b.inr ≫ b.inr ▷ b.pt ≫ mul b φ) ▷ b.pt ≫
          mul b φ := by monoidal
      _ = (α_ _ _ _).inv ≫ φ ▷ g ≫ 𝟙_ C ◁ b.inr ≫ b.inl ▷ b.pt ≫ mul b φ := by
          rw [inr_mul_inr, whisker_exchange_assoc, comp_whiskerRight_assoc, whisker_exchange_assoc]
      _ = (α_ _ _ _).inv ≫ (φ ▷ g ≫ (λ_ g).hom) ≫ b.inr := by rw [inl_mul]; monoidal
      _ = g ◁ φ ≫ (ρ_ g).hom ≫ b.inr := by rw [hφ]; simp
      _ = g ◁ (g ◁ b.inr ≫ b.inr ▷ b.pt ≫ mul b φ) ≫ b.inr ▷ b.pt ≫ mul b φ := by
          rw [inr_mul_inr, MonoidalCategory.whiskerLeft_comp_assoc, inr_mul_inl φ hb]
      _ = _ := by
          simp only [MonoidalCategory.whiskerLeft_comp, Category.assoc]
          rw [whisker_exchange_assoc]

/-- **The algebra `1 ⊕ g`** of an associative pairing. -/
@[reducible] def algebra (hb : b.IsBilimit) (hφ : Assoc φ) : MonObj b.pt where
  one := b.inl
  mul := mul b φ
  one_mul := inl_mul φ
  mul_one := mul_inl φ hb
  mul_assoc := by rw [← mul_assoc' φ hb hφ, Iso.hom_inv_id_assoc]

/-! ## Commutativity -/

section Braided

variable [BraidedCategory C]

/-- **The algebra `1 ⊕ g` is commutative** when `φ` is symmetric for the braiding. -/
theorem isCommMonObj (hb : b.IsBilimit) (hφ : Assoc φ) (h : (β_ g g).hom ≫ φ = φ) :
    @IsCommMonObj C _ _ _ b.pt (algebra φ hb hφ) := by
  letI := algebra φ hb hφ
  refine ⟨?_⟩
  change (β_ b.pt b.pt).hom ≫ mul b φ = mul b φ
  refine right_ext hb ?_ ?_
  · rw [BraidedCategory.braiding_naturality_left_assoc, mul_inl φ hb, inl_mul,
      braiding_rightUnitor]
  refine left_ext hb ?_ ?_
  · rw [BraidedCategory.braiding_naturality_left_assoc,
      BraidedCategory.braiding_naturality_right_assoc, whisker_exchange_assoc, mul_inl φ hb,
      ← whisker_exchange_assoc, inl_mul]
    simp
  · rw [BraidedCategory.braiding_naturality_left_assoc,
      BraidedCategory.braiding_naturality_right_assoc, ← whisker_exchange_assoc, inr_mul_inr,
      reassoc_of% h]

/-- For an invertible pairing the algebra is commutative exactly when the braiding of `g` with
itself is the identity. -/
theorem isCommMonObj_iff [IsIso φ] (hb : b.IsBilimit) (hφ : Assoc φ) :
    @IsCommMonObj C _ _ _ b.pt (algebra φ hb hφ) ↔ (β_ g g).hom = 𝟙 _ := by
  letI := algebra φ hb hφ
  refine ⟨fun hc => ?_, fun h => isCommMonObj φ hb hφ (by rw [h, Category.id_comp])⟩
  have h1 : (β_ b.pt b.pt).hom ≫ mul b φ = mul b φ := hc.mul_comm
  have h2 := congrArg (fun f => g ◁ b.inr ≫ b.inr ▷ b.pt ≫ f ≫ b.fst) h1
  simp only [Category.assoc] at h2
  rw [BraidedCategory.braiding_naturality_left_assoc,
    BraidedCategory.braiding_naturality_right_assoc, ← whisker_exchange_assoc,
    inr_mul_inr_assoc, BinaryBicone.inl_fst, Category.comp_id] at h2
  rw [← cancel_mono φ, h2, Category.id_comp]

end Braided

/-! ## Separability -/

section Separable

omit [Preadditive C] [MonoidalPreadditive C] in
/-- `φ⁻¹` is a coevaluation for `φ`. -/
theorem zigzag_left [IsIso φ] (hφ : Assoc φ) :
    (ρ_ g).inv ≫ g ◁ inv φ ≫ (α_ g g g).inv ≫ φ ▷ g = (λ_ g).inv := by
  rw [← cancel_mono (λ_ g).hom]
  simp only [Category.assoc, Iso.inv_hom_id]
  rw [hφ, Iso.inv_hom_id_assoc, ← MonoidalCategory.whiskerLeft_comp_assoc, IsIso.inv_hom_id]
  simp

omit [Preadditive C] [MonoidalPreadditive C] in
theorem zigzag_right [IsIso φ] (hφ : Assoc φ) :
    (λ_ g).inv ≫ inv φ ▷ g ≫ (α_ g g g).hom ≫ g ◁ φ = (ρ_ g).inv := by
  rw [← cancel_mono (ρ_ g).hom]
  simp only [Category.assoc, Iso.inv_hom_id]
  rw [← hφ, ← comp_whiskerRight_assoc, IsIso.inv_hom_id]
  simp

/-- `T(e)`: the central element on the right of `g`. -/
theorem left_unit_unit (hb : b.IsBilimit) :
    (ρ_ g).inv ≫ g ◁ ((λ_ (𝟙_ C)).inv ≫ 𝟙_ C ◁ b.inl ≫ b.inl ▷ b.pt) ≫
      b.inr ▷ (b.pt ⊗ b.pt) ≫ (α_ _ _ _).inv ≫ mul b φ ▷ b.pt =
      (ρ_ g).inv ≫ g ◁ b.inl ≫ b.inr ▷ b.pt := by
  calc _ = (ρ_ g).inv ≫ (ρ_ g).inv ▷ 𝟙_ C ≫ (g ⊗ 𝟙_ C) ◁ b.inl ≫
        (g ◁ b.inl ≫ b.inr ▷ b.pt ≫ mul b φ) ▷ b.pt := by monoidal
    _ = _ := by rw [inr_mul_inl φ hb]; monoidal

theorem left_inv_inv [IsIso φ] (hφ : Assoc φ) :
    (ρ_ g).inv ≫ g ◁ (inv φ ≫ g ◁ b.inr ≫ b.inr ▷ b.pt) ≫
      b.inr ▷ (b.pt ⊗ b.pt) ≫ (α_ _ _ _).inv ≫ mul b φ ▷ b.pt =
      (λ_ g).inv ≫ 𝟙_ C ◁ b.inr ≫ b.inl ▷ b.pt := by
  calc _ = (ρ_ g).inv ≫ g ◁ inv φ ≫ (α_ g g g).inv ≫ (g ⊗ g) ◁ b.inr ≫
        (g ◁ b.inr ≫ b.inr ▷ b.pt ≫ mul b φ) ▷ b.pt := by monoidal
    _ = ((ρ_ g).inv ≫ g ◁ inv φ ≫ (α_ g g g).inv ≫ φ ▷ g) ≫ 𝟙_ C ◁ b.inr ≫ b.inl ▷ b.pt := by
        rw [inr_mul_inr, comp_whiskerRight, whisker_exchange_assoc]
        simp only [Category.assoc]
    _ = _ := by rw [zigzag_left φ hφ]

theorem right_unit_unit :
    (λ_ g).inv ≫ ((λ_ (𝟙_ C)).inv ≫ 𝟙_ C ◁ b.inl ≫ b.inl ▷ b.pt) ▷ g ≫
      (b.pt ⊗ b.pt) ◁ b.inr ≫ (α_ _ _ _).hom ≫ b.pt ◁ mul b φ =
      (λ_ g).inv ≫ 𝟙_ C ◁ b.inr ≫ b.inl ▷ b.pt := by
  have h : b.inl ▷ g ≫ b.pt ◁ b.inr ≫ mul b φ = (λ_ g).hom ≫ b.inr := by
    rw [← whisker_exchange_assoc, inl_mul, leftUnitor_naturality]
  calc _ = (λ_ g).inv ≫ (λ_ (𝟙_ C)).inv ▷ g ≫ (α_ _ _ _).hom ≫
        (𝟙_ C ◁ b.inl ▷ g ≫ b.inl ▷ (b.pt ⊗ g)) ≫ b.pt ◁ (b.pt ◁ b.inr ≫ mul b φ) := by monoidal
    _ = (λ_ g).inv ≫ (λ_ (𝟙_ C)).inv ▷ g ≫ (α_ _ _ _).hom ≫
        b.inl ▷ (𝟙_ C ⊗ g) ≫ b.pt ◁ (b.inl ▷ g ≫ b.pt ◁ b.inr ≫ mul b φ) := by
        rw [whisker_exchange]; simp only [MonoidalCategory.whiskerLeft_comp, Category.assoc]
    _ = _ := by rw [h, whisker_exchange]; monoidal

theorem right_inv_inv [IsIso φ] (hφ : Assoc φ) :
    (λ_ g).inv ≫ (inv φ ≫ g ◁ b.inr ≫ b.inr ▷ b.pt) ▷ g ≫
      (b.pt ⊗ b.pt) ◁ b.inr ≫ (α_ _ _ _).hom ≫ b.pt ◁ mul b φ =
      (ρ_ g).inv ≫ g ◁ b.inl ≫ b.inr ▷ b.pt := by
  have h : b.inr ▷ g ≫ b.pt ◁ b.inr ≫ mul b φ = φ ≫ b.inl := by
    rw [← whisker_exchange_assoc, inr_mul_inr]
  calc _ = (λ_ g).inv ≫ inv φ ▷ g ≫ (α_ _ _ _).hom ≫
        (g ◁ b.inr ▷ g ≫ b.inr ▷ (b.pt ⊗ g)) ≫ b.pt ◁ (b.pt ◁ b.inr ≫ mul b φ) := by monoidal
    _ = (λ_ g).inv ≫ inv φ ▷ g ≫ (α_ _ _ _).hom ≫
        b.inr ▷ (g ⊗ g) ≫ b.pt ◁ (b.inr ▷ g ≫ b.pt ◁ b.inr ≫ mul b φ) := by
        rw [whisker_exchange]; simp only [MonoidalCategory.whiskerLeft_comp, Category.assoc]
    _ = ((λ_ g).inv ≫ inv φ ▷ g ≫ (α_ _ _ _).hom ≫ g ◁ φ) ≫ g ◁ b.inl ≫ b.inr ▷ b.pt := by
        rw [h, ← whisker_exchange]; simp only [MonoidalCategory.whiskerLeft_comp, Category.assoc]
    _ = _ := by rw [zigzag_right φ hφ]

variable {R : Type*} [CommRing R] [Invertible (2 : R)] [Linear R C] [MonoidalLinear R C]

variable (b) in
/-- The central element `(1 ⊗ 1 + φ⁻¹) / 2`. -/
noncomputable def casimir (R : Type*) [CommRing R] [Invertible (2 : R)] [Linear R C] [IsIso φ] :
    𝟙_ C ⟶ b.pt ⊗ b.pt :=
  (⅟2 : R) • ((λ_ (𝟙_ C)).inv ≫ 𝟙_ C ◁ b.inl ≫ b.inl ▷ b.pt + inv φ ≫ g ◁ b.inr ≫ b.inr ▷ b.pt)

variable (R) in
omit [MonoidalLinear R C] in
theorem casimir_mul [IsIso φ] : casimir b φ R ≫ mul b φ = b.inl := by
  rw [casimir, Linear.smul_comp, Preadditive.add_comp]
  simp only [Category.assoc, inl_mul, inr_mul_inr, IsIso.inv_hom_id_assoc]
  simp only [leftUnitor_naturality, Iso.inv_hom_id_assoc]
  rw [← two_smul R b.inl, smul_smul, invOf_mul_self, one_smul]

/-- **The algebra `1 ⊕ g` is separable** when `φ` is an isomorphism and `2` is invertible. -/
theorem separable (R : Type*) [CommRing R] [Invertible (2 : R)] [Linear R C] [MonoidalLinear R C]
    [IsIso φ] (hb : b.IsBilimit) (hφ : Assoc φ) :
    @Separable C _ _ b.pt (algebra φ hb hφ) := by
  letI := algebra φ hb hφ
  refine separable_of_central (casimir b φ R) (casimir_mul φ R) ?_
  change (ρ_ b.pt).inv ≫ b.pt ◁ casimir b φ R ≫ (α_ _ _ _).inv ≫ mul b φ ▷ b.pt =
    (λ_ b.pt).inv ≫ casimir b φ R ▷ b.pt ≫ (α_ _ _ _).hom ≫ b.pt ◁ mul b φ
  refine map_ext (𝟭 C) hb ?_ ?_
  · change b.inl ≫ _ = b.inl ≫ _
    calc _ = (ρ_ (𝟙_ C)).inv ≫ (b.inl ▷ 𝟙_ C ≫ b.pt ◁ casimir b φ R) ≫ (α_ _ _ _).inv ≫
          mul b φ ▷ b.pt := by monoidal
      _ = (ρ_ (𝟙_ C)).inv ≫ 𝟙_ C ◁ casimir b φ R ≫ (α_ _ _ _).inv ≫
          (b.inl ▷ b.pt ≫ mul b φ) ▷ b.pt := by rw [← whisker_exchange]; monoidal
      _ = (λ_ (𝟙_ C)).inv ≫ casimir b φ R ▷ 𝟙_ C ≫ (α_ _ _ _).hom ≫
          b.pt ◁ (b.pt ◁ b.inl ≫ mul b φ) := by rw [inl_mul, mul_inl φ hb]; monoidal
      _ = (λ_ (𝟙_ C)).inv ≫ (casimir b φ R ▷ 𝟙_ C ≫ (b.pt ⊗ b.pt) ◁ b.inl) ≫ (α_ _ _ _).hom ≫
          b.pt ◁ mul b φ := by monoidal
      _ = _ := by rw [← whisker_exchange]; monoidal
  · change b.inr ≫ _ = b.inr ≫ _
    calc _ = (ρ_ g).inv ≫ (b.inr ▷ 𝟙_ C ≫ b.pt ◁ casimir b φ R) ≫ (α_ _ _ _).inv ≫
          mul b φ ▷ b.pt := by monoidal
      _ = (ρ_ g).inv ≫ g ◁ casimir b φ R ≫ b.inr ▷ (b.pt ⊗ b.pt) ≫ (α_ _ _ _).inv ≫
          mul b φ ▷ b.pt := by rw [← whisker_exchange]; simp only [Category.assoc]
      _ = (λ_ g).inv ≫ casimir b φ R ▷ g ≫ (b.pt ⊗ b.pt) ◁ b.inr ≫ (α_ _ _ _).hom ≫
          b.pt ◁ mul b φ := by
          have l1 := left_unit_unit φ hb
          have l2 := left_inv_inv (b := b) φ hφ
          have r1 := right_unit_unit (b := b) φ
          have r2 := right_inv_inv (b := b) φ hφ
          simp only [casimir, MonoidalLinear.whiskerLeft_smul, MonoidalLinear.smul_whiskerRight,
            MonoidalPreadditive.whiskerLeft_add, MonoidalPreadditive.add_whiskerRight,
            Linear.smul_comp, Linear.comp_smul, Preadditive.add_comp, Preadditive.comp_add]
          rw [l1, l2, r1, r2, add_comm]
      _ = (λ_ g).inv ≫ (𝟙_ C ◁ b.inr ≫ casimir b φ R ▷ b.pt) ≫ (α_ _ _ _).hom ≫
          b.pt ◁ mul b φ := by rw [whisker_exchange]; simp only [Category.assoc]
      _ = _ := by monoidal

end Separable

end CategoryTheory.OrderTwo
