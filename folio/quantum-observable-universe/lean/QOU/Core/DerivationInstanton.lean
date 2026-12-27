import QOU.Core.CategoricalInstanton
import Mathlib.CategoryTheory.Preadditive.Biproducts

/-!
# Instantons from four derivations

Let `A` be a Frobenius–Hopf object of a braided preadditive category `C` with biadditive `⊗` and
finite biproducts. Take the forms of flat four-space: one-forms with basis `dx₀, …, dx₃`, and
two-forms with basis `dx₀∧dx₁, dx₀∧dx₂, dx₀∧dx₃` and `dx₂∧dx₃, dx₃∧dx₁, dx₁∧dx₂`, as biproducts of
copies of the unit. The Euclidean Hodge star exchanges the two halves.

Four derivations `D₀, …, D₃` of `A` give the connection `∇ = ∑ₘ Dₘ ⊗ dxₘ` (`connection`). The
coefficient of `dxₘ∧dxₙ` in its curvature is the commutator `[Dₘ, Dₙ]` (`curvature_component`), so
`∇` is self-dual exactly when (`selfDual_iff`)

`[D₀, D₁] = [D₂, D₃]`, `[D₀, D₂] = [D₃, D₁]`, `[D₀, D₃] = [D₁, D₂]`,

the self-duality equations for a gauge field that does not depend on the point.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory Limits

namespace QOU.DerivationInstanton

universe u v

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C]
  [MonoidalPreadditive C] [BraidedCategory C] [HasFiniteBiproducts C]

/-! ### The forms of flat four-space -/

variable (C) in
/-- Constant one-forms on four-space. -/
noncomputable abbrev OneForms : C := ⨁ fun _ : Fin 4 => 𝟙_ C

variable (C) in
/-- Constant two-forms: `inl k` is `dx₀∧dx_{k+1}`, `inr k` is its image under the star. -/
noncomputable abbrev TwoForms : C := ⨁ fun _ : Fin 3 ⊕ Fin 3 => 𝟙_ C

/-- The basis form `dxₘ`. -/
noncomputable abbrev dx (m : Fin 4) : 𝟙_ C ⟶ OneForms C := biproduct.ι (fun _ : Fin 4 => 𝟙_ C) m

/-- The coordinate `dxₘ ↦ 1` of a one-form. -/
noncomputable abbrev coord (m : Fin 4) : OneForms C ⟶ 𝟙_ C := biproduct.π (fun _ : Fin 4 => 𝟙_ C) m

/-- The coordinates of a two-form. -/
noncomputable abbrev coord₂ (κ : Fin 3 ⊕ Fin 3) : TwoForms C ⟶ 𝟙_ C :=
  biproduct.π (fun _ : Fin 3 ⊕ Fin 3 => 𝟙_ C) κ

/-- `ω ⊗ η ↦ ωₘ ηₙ`. -/
noncomputable def coordPair (m n : Fin 4) : OneForms C ⊗ OneForms C ⟶ 𝟙_ C :=
  (coord m ⊗ₘ coord n) ≫ (λ_ (𝟙_ C)).hom

/-- The planes of the six basis two-forms. -/
def plane : Fin 3 ⊕ Fin 3 → Fin 4 × Fin 4
  | .inl k => (0, k.succ)
  | .inr k => (![2, 3, 1] k, ![3, 1, 2] k)

/-- The wedge product, `(ω ∧ η)ₘₙ = ωₘ ηₙ - ωₙ ηₘ`. -/
noncomputable def wedge : OneForms C ⊗ OneForms C ⟶ TwoForms C :=
  biproduct.lift fun κ => coordPair (plane κ).1 (plane κ).2 - coordPair (plane κ).2 (plane κ).1

omit [Preadditive C] [MonoidalPreadditive C] [HasFiniteBiproducts C] in
lemma braiding_unit : (β_ (𝟙_ C) (𝟙_ C)).hom = 𝟙 _ := by
  rw [braiding_tensorUnit_left, unitors_equal, Iso.hom_inv_id]

omit [MonoidalPreadditive C] in
lemma braiding_coordPair (m n : Fin 4) :
    (β_ (OneForms C) (OneForms C)).hom ≫ coordPair m n = coordPair n m := by
  rw [coordPair, ← BraidedCategory.braiding_naturality_assoc, braiding_unit, Category.id_comp,
    coordPair]

omit [MonoidalPreadditive C] in
theorem wedge_antisymm :
    (β_ (OneForms C) (OneForms C)).hom ≫ wedge = -(wedge : _ ⟶ TwoForms C) := by
  refine biproduct.hom_ext _ _ fun κ => ?_
  rw [Category.assoc, Preadditive.neg_comp, wedge, biproduct.lift_π, Preadditive.comp_sub,
    braiding_coordPair, braiding_coordPair, neg_sub]

variable (C) in
/-- The Euclidean Hodge star on two-forms. -/
noncomputable def hodge : CatHodgeInvolution (TwoForms C) where
  star := biproduct.lift fun κ => coord₂ κ.swap
  star_sq := by
    refine biproduct.hom_ext _ _ fun κ => ?_
    rw [Category.assoc, biproduct.lift_π, biproduct.lift_π, Sum.swap_swap, Category.id_comp]

/-! ### The connection -/

variable {fh : FrobeniusHopfData C}

/-- `D : A ⟶ A` is a derivation: `D(ab) = D(a) b + a D(b)`. -/
def IsDer (fh : FrobeniusHopfData C) (D : fh.obj ⟶ fh.obj) : Prop :=
  fh.mul ≫ D = D ▷ fh.obj ≫ fh.mul + fh.obj ◁ D ≫ fh.mul

/-- `a ↦ a ⊗ dxₘ`. -/
noncomputable def tag (X : C) (m : Fin 4) : X ⟶ X ⊗ OneForms C := (ρ_ X).inv ≫ X ◁ dx m

/-- `∇ = ∑ₘ Dₘ ⊗ dxₘ`. -/
noncomputable def nabla (D : Fin 4 → (fh.obj ⟶ fh.obj)) : fh.obj ⟶ fh.obj ⊗ OneForms C :=
  ∑ m, D m ≫ tag fh.obj m

omit [MonoidalPreadditive C] [BraidedCategory C] in
lemma tag_naturality {X Y : C} (f : X ⟶ Y) (m : Fin 4) :
    tag X m ≫ f ▷ OneForms C = f ≫ tag Y m := by
  rw [tag, tag, Category.assoc, whisker_exchange, rightUnitor_inv_naturality_assoc]

omit [MonoidalPreadditive C] in
lemma tag_left (X Y : C) (m : Fin 4) :
    tag X m ▷ Y ≫ (α_ _ _ _).hom ≫ X ◁ (β_ (OneForms C) Y).hom ≫ (α_ _ _ _).inv =
      tag (X ⊗ Y) m := by
  have h : dx m ▷ Y ≫ (β_ (OneForms C) Y).hom = (λ_ Y).hom ≫ (ρ_ Y).inv ≫ Y ◁ dx m := by
    rw [BraidedCategory.braiding_naturality_left, braiding_tensorUnit_left, Category.assoc]
  calc _ = (ρ_ X).inv ▷ Y ≫ (α_ _ _ _).hom ≫ X ◁ (dx m ▷ Y ≫ (β_ (OneForms C) Y).hom) ≫
        (α_ _ _ _).inv := by rw [tag]; monoidal
    _ = _ := by rw [h, tag]; monoidal

omit [MonoidalPreadditive C] [BraidedCategory C] in
lemma tag_right (X Y : C) (m : Fin 4) :
    X ◁ tag Y m ≫ (α_ _ _ _).inv = tag (X ⊗ Y) m := by
  rw [tag, tag]; monoidal

/-- The connection `∇ = ∑ₘ Dₘ ⊗ dxₘ` of four derivations. -/
noncomputable def connection (D : Fin 4 → (fh.obj ⟶ fh.obj)) (hD : ∀ m, IsDer fh (D m)) :
    LeibnizConnection fh where
  Omega1 := OneForms C
  nabla := nabla D
  leibniz_rhs := fh.mul ≫ nabla D
  leibniz := rfl
  isLeibniz := by
    rw [CategoricalConnection.isLeibniz_iff, CategoricalConnection.leibnizSum_eq]
    have h1 : nabla D ▷ fh.obj ≫ (α_ _ _ _).hom ≫ fh.obj ◁ (β_ (OneForms C) fh.obj).hom ≫
        (α_ _ _ _).inv ≫ fh.mul ▷ OneForms C = ∑ m, (D m ▷ fh.obj ≫ fh.mul) ≫ tag fh.obj m := by
      rw [nabla, sum_whiskerRight, Preadditive.sum_comp]
      refine Finset.sum_congr rfl fun m _ => ?_
      have := tag_left fh.obj fh.obj m =≫ fh.mul ▷ OneForms C
      simp only [Category.assoc] at this
      rw [comp_whiskerRight, Category.assoc, this, tag_naturality, Category.assoc]
    have h2 : fh.obj ◁ nabla D ≫ (α_ _ _ _).inv ≫ fh.mul ▷ OneForms C =
        ∑ m, (fh.obj ◁ D m ≫ fh.mul) ≫ tag fh.obj m := by
      rw [nabla, whiskerLeft_sum, Preadditive.sum_comp]
      refine Finset.sum_congr rfl fun m _ => ?_
      have := tag_right fh.obj fh.obj m =≫ fh.mul ▷ OneForms C
      simp only [Category.assoc] at this
      rw [whiskerLeft_comp, Category.assoc, this, tag_naturality, Category.assoc]
    have h3 : fh.mul ≫ nabla D = ∑ m, (D m ▷ fh.obj ≫ fh.mul) ≫ tag fh.obj m +
        ∑ m, (fh.obj ◁ D m ≫ fh.mul) ≫ tag fh.obj m := by
      rw [nabla, Preadditive.comp_sum, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun m _ => ?_
      rw [← Category.assoc, hD m, Preadditive.add_comp]
    exact h3.trans (congrArg₂ (· + ·) h1 h2).symm

/-! ### The curvature -/

/-- The commutator `[D, D'] = D D' - D' D` of endomorphisms, `D D'` meaning `D'` first. -/
def comm {X : C} (D D' : X ⟶ X) : X ⟶ X := D' ≫ D - D ≫ D'

lemma nabla_coord (D : Fin 4 → (fh.obj ⟶ fh.obj)) (m : Fin 4) :
    nabla D ≫ fh.obj ◁ coord m ≫ (ρ_ fh.obj).hom = D m := by
  rw [nabla, Preadditive.sum_comp, Finset.sum_eq_single m]
  · rw [tag, Category.assoc, Category.assoc, ← whiskerLeft_comp_assoc, biproduct.ι_π_self]
    simp
  · intro n _ hn
    rw [tag, Category.assoc, Category.assoc, ← whiskerLeft_comp_assoc, biproduct.ι_π_ne _ hn]
    simp
  · intro h; exact absurd (Finset.mem_univ m) h

lemma nabla_sq_coordPair (D : Fin 4 → (fh.obj ⟶ fh.obj)) (m n : Fin 4) :
    nabla D ≫ nabla D ▷ OneForms C ≫ (α_ _ _ _).hom ≫ fh.obj ◁ coordPair m n ≫
      (ρ_ fh.obj).hom = D n ≫ D m := by
  calc _ = nabla D ≫ (nabla D ▷ OneForms C ≫ (fh.obj ⊗ OneForms C) ◁ coord n) ≫
        (ρ_ _).hom ≫ fh.obj ◁ coord m ≫ (ρ_ fh.obj).hom := by
        rw [coordPair, tensorHom_def']; monoidal
    _ = (nabla D ≫ fh.obj ◁ coord n ≫ (ρ_ fh.obj).hom) ≫
        (nabla D ≫ fh.obj ◁ coord m ≫ (ρ_ fh.obj).hom) := by
        rw [← whisker_exchange]; monoidal
    _ = _ := by rw [nabla_coord, nabla_coord]

omit [BraidedCategory C] [HasFiniteBiproducts C] in
lemma whiskerLeft_sub (X : C) {Y Z : C} (f g : Y ⟶ Z) : X ◁ (f - g) = X ◁ f - X ◁ g := by
  rw [eq_sub_iff_add_eq, ← MonoidalPreadditive.whiskerLeft_add, sub_add_cancel]

/-- **The coefficient of `dxₘ∧dxₙ` in the curvature is `[Dₘ, Dₙ]`.** -/
theorem curvature_component (D : Fin 4 → (fh.obj ⟶ fh.obj)) (hD : ∀ m, IsDer fh (D m))
    (κ : Fin 3 ⊕ Fin 3) :
    (connection D hD).curvature wedge 0 ≫ fh.obj ◁ coord₂ κ ≫ (ρ_ fh.obj).hom =
      comm (D (plane κ).1) (D (plane κ).2) := by
  change (nabla D ≫ (nabla D ▷ OneForms C ≫ (α_ _ _ _).hom ≫ fh.obj ◁ wedge +
    fh.obj ◁ (0 : OneForms C ⟶ TwoForms C))) ≫ _ = _
  rw [MonoidalPreadditive.whiskerLeft_zero, add_zero]
  simp only [Category.assoc]
  rw [← whiskerLeft_comp_assoc, wedge, biproduct.lift_π, whiskerLeft_sub, Preadditive.sub_comp]
  simp only [Preadditive.comp_sub]
  rw [nabla_sq_coordPair, nabla_sq_coordPair, comm]

omit [BraidedCategory C] in
/-- An `X`-valued two-form is determined by its coefficients. -/
theorem twoForm_ext {Y X : C} {f g : Y ⟶ X ⊗ TwoForms C}
    (h : ∀ κ, f ≫ X ◁ coord₂ κ ≫ (ρ_ X).hom = g ≫ X ◁ coord₂ κ ≫ (ρ_ X).hom) : f = g := by
  have h' : ∀ κ, f ≫ X ◁ coord₂ κ = g ≫ X ◁ coord₂ κ := fun κ => by
    have := h κ
    rwa [← Category.assoc, ← Category.assoc, cancel_mono] at this
  have e : 𝟙 (X ⊗ TwoForms C) = ∑ κ, X ◁ coord₂ κ ≫
      X ◁ biproduct.ι (fun _ : Fin 3 ⊕ Fin 3 => 𝟙_ C) κ := by
    simp only [← whiskerLeft_comp]
    rw [← whiskerLeft_sum, biproduct.total, whiskerLeft_id]
  rw [← Category.comp_id f, ← Category.comp_id g, e, Preadditive.comp_sum, Preadditive.comp_sum]
  exact Finset.sum_congr rfl fun κ _ => by rw [← Category.assoc, h' κ, Category.assoc]

/-- **The self-duality equations.** The Hodge star fixes the curvature of `∇ = ∑ₘ Dₘ ⊗ dxₘ`
exactly when `[D₀, D₁] = [D₂, D₃]`, `[D₀, D₂] = [D₃, D₁]` and `[D₀, D₃] = [D₁, D₂]`. -/
theorem selfDual_iff (D : Fin 4 → (fh.obj ⟶ fh.obj)) (hD : ∀ m, IsDer fh (D m)) :
    (connection D hD).curvature wedge 0 ≫ fh.obj ◁ (hodge C).star =
        (connection D hD).curvature wedge 0 ↔
      comm (D 0) (D 1) = comm (D 2) (D 3) ∧ comm (D 0) (D 2) = comm (D 3) (D 1) ∧
        comm (D 0) (D 3) = comm (D 1) (D 2) := by
  have hs : ∀ κ, ((connection D hD).curvature wedge 0 ≫ fh.obj ◁ (hodge C).star) ≫
      fh.obj ◁ coord₂ κ ≫ (ρ_ fh.obj).hom = comm (D (plane κ.swap).1) (D (plane κ.swap).2) := by
    intro κ
    rw [Category.assoc, ← whiskerLeft_comp_assoc, hodge, biproduct.lift_π]
    exact curvature_component D hD κ.swap
  constructor
  · intro h
    have key : ∀ κ, comm (D (plane κ.swap).1) (D (plane κ.swap).2) =
        comm (D (plane κ).1) (D (plane κ).2) := fun κ => by
      rw [← hs κ, h, curvature_component]
    exact ⟨key (.inr 0), key (.inr 1), key (.inr 2)⟩
  · rintro ⟨h1, h2, h3⟩
    refine twoForm_ext fun κ => (hs κ).trans (Eq.trans ?_ (curvature_component D hD κ).symm)
    rcases κ with k | k <;> fin_cases k
    exacts [h1.symm, h2.symm, h3.symm, h1, h2, h3]

/-- **Four derivations that satisfy the self-duality equations give an instanton.** -/
noncomputable def instanton (D : Fin 4 → (fh.obj ⟶ fh.obj)) (hD : ∀ m, IsDer fh (D m))
    (h : comm (D 0) (D 1) = comm (D 2) (D 3) ∧ comm (D 0) (D 2) = comm (D 3) (D 1) ∧
      comm (D 0) (D 3) = comm (D 1) (D 2)) : CategoricalInstanton fh where
  connection := connection D hD
  Omega2 := TwoForms C
  wedge := wedge
  wedge_antisymm := wedge_antisymm
  dOmega := 0
  hodge := hodge C
  self_dual := (selfDual_iff D hD).2 h

/-- The curvature vanishes only if `D₀` commutes with `D₁`. -/
theorem comm_eq_zero (D : Fin 4 → (fh.obj ⟶ fh.obj)) (hD : ∀ m, IsDer fh (D m))
    (h : comm (D 0) (D 1) = comm (D 2) (D 3) ∧ comm (D 0) (D 2) = comm (D 3) (D 1) ∧
      comm (D 0) (D 3) = comm (D 1) (D 2)) (h0 : (instanton D hD h).curvature = 0) :
    comm (D 0) (D 1) = 0 := by
  refine (curvature_component D hD (.inl 0)).symm.trans ?_
  rw [show (connection D hD).curvature wedge 0 = 0 from h0, zero_comp]

end QOU.DerivationInstanton
