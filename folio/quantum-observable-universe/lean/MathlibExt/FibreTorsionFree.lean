import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic
import Mathlib.CategoryTheory.Monoidal.Functor
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Hom-spaces seen through a faithful linear fibre functor

Let `F : C ⥤ ModuleCat R` be a faithful `R`-linear functor.

* `eq_zero_of_smul_eq_zero_of_fibre`: a scalar that is not a zero divisor cancels on morphisms into
  `Y` when `F Y` is free.
* `fibreTensorBasis`: a finite basis of `F V` gives one of `F (V ⊗ V)`, for `F` monoidal.
* `eq_zero_of_smul_id_eq_smul_factor_unit`: if `F V` has a basis of two elements, `V ⊗ V` does not
  factor through `𝟙`, not even after multiplication by a scalar `u ≠ 0`.
* `eq_zero_of_smul_cupCap_eq_zero`: no scalar `u ≠ 0` kills the cup-cap of a snake pair.
* `endCoeff`, `formCoeff`, `coformCoeff`: the coefficients of a two-strand endomorphism, a form and
  a coform in a basis of `F V`, with the relations among them; `slide_coeff` and `snake_coeff` carry
  a slide relation and a snake identity to coordinates, `eq_of_endCoeff` goes back.
-/

set_option autoImplicit false

namespace MathlibExt.FibreTorsionFree

open CategoryTheory MonoidalCategory Module

universe u v w

variable {R : Type w} [CommRing R]

variable {C : Type u} [Category.{v} C] (F : C ⥤ ModuleCat.{w} R)

/-- A scalar that is not a zero divisor cancels on morphisms into an object with free fibre. -/
theorem eq_zero_of_smul_eq_zero_of_fibre [Preadditive C] [Linear R C] [F.Faithful]
    [F.Additive] [F.Linear R] {X Y : C} {ι : Type*} (b : Basis ι R (F.obj Y)) {c : R}
    (hc : c ∈ nonZeroDivisors R) {f : X ⟶ Y} (h : c • f = 0) : f = 0 := by
  apply F.map_injective
  have h' : c • F.map f = 0 := by rw [← F.map_smul, h, F.map_zero]
  rw [F.map_zero]
  ext x
  have hx : c • (F.map f).hom x = 0 := by
    have := congrArg (fun g => g.hom x) h'
    simpa using this
  refine b.ext_elem fun i => ?_
  have hi := congrArg (fun v => b.repr v i) hx
  simp only [map_smul, Finsupp.smul_apply, smul_eq_mul, map_zero, Finsupp.zero_apply] at hi
  simpa using (mul_left_mem_nonZeroDivisors_eq_zero_iff hc).1 hi

variable [MonoidalCategory C] [F.Monoidal]

/-- The fibre of `V ⊗ V` is free with basis the products of basis vectors. -/
noncomputable def fibreTensorBasis {V : C} {n : ℕ} (b : Basis (Fin n) R (F.obj V)) :
    Basis (Fin n × Fin n) R (F.obj (V ⊗ V)) :=
  (b.tensorProduct b).map (Functor.Monoidal.μIso F V V).toLinearEquiv

/-! ### Coordinates of two-strand morphisms

For a finite basis `b` of `F(V)`: the coefficients of an endomorphism of `V ⊗ V`, of a form
`V ⊗ V ⟶ 𝟙` and of a coform `𝟙 ⟶ V ⊗ V`, and the relations among them. -/

section Coordinates

open Functor.LaxMonoidal Functor.OplaxMonoidal

variable {V : C} {n : ℕ} (b : Basis (Fin n) R (F.obj V))

/-- A two-strand endomorphism on `F(V) ⊗ F(V)`. -/
noncomputable abbrev fibreEnd (f : V ⊗ V ⟶ V ⊗ V) : F.obj V ⊗ F.obj V ⟶ F.obj V ⊗ F.obj V :=
  μ F V V ≫ F.map f ≫ δ F V V

/-- A form on `F(V) ⊗ F(V)`. -/
noncomputable abbrev fibreForm (e : V ⊗ V ⟶ 𝟙_ C) : F.obj V ⊗ F.obj V ⟶ 𝟙_ (ModuleCat.{w} R) :=
  μ F V V ≫ F.map e ≫ Functor.OplaxMonoidal.η F

/-- A coform in `F(V) ⊗ F(V)`. -/
noncomputable abbrev fibreCoform (h : 𝟙_ C ⟶ V ⊗ V) : 𝟙_ (ModuleCat.{w} R) ⟶ F.obj V ⊗ F.obj V :=
  Functor.LaxMonoidal.ε F ≫ F.map h ≫ δ F V V

/-- The coefficient of `b k ⊗ b l` in the image of `b i ⊗ b j`. -/
noncomputable def endCoeff (f : V ⊗ V ⟶ V ⊗ V) (k l i j : Fin n) : R :=
  (b.tensorProduct b).repr ((fibreEnd F f).hom (TensorProduct.tmul R (b i) (b j))) (k, l)

/-- The value of a form on `b i ⊗ b j`. -/
noncomputable def formCoeff (e : V ⊗ V ⟶ 𝟙_ C) (i j : Fin n) : R :=
  (fibreForm F e).hom (TensorProduct.tmul R (b i) (b j))

/-- The coefficient of `b k ⊗ b l` in a coform. -/
noncomputable def coformCoeff (h : 𝟙_ C ⟶ V ⊗ V) (k l : Fin n) : R :=
  (b.tensorProduct b).repr ((fibreCoform F h).hom (1 : R)) (k, l)

theorem fibreEnd_tmul (f : V ⊗ V ⟶ V ⊗ V) (i j : Fin n) :
    (fibreEnd F f).hom (TensorProduct.tmul R (b i) (b j)) =
      ∑ k, ∑ l, endCoeff F b f k l i j • TensorProduct.tmul R (b k) (b l) := by
  conv_lhs => rw [← (b.tensorProduct b).sum_repr ((fibreEnd F f).hom _)]
  rw [Fintype.sum_prod_type]
  simp only [Basis.tensorProduct_apply]
  rfl

theorem fibreCoform_one (h : 𝟙_ C ⟶ V ⊗ V) :
    (fibreCoform F h).hom (1 : R) =
      ∑ k, ∑ l, coformCoeff F b h k l • TensorProduct.tmul R (b k) (b l) := by
  conv_lhs => rw [← (b.tensorProduct b).sum_repr ((fibreCoform F h).hom _)]
  rw [Fintype.sum_prod_type]
  simp only [Basis.tensorProduct_apply]
  rfl

/-- A faithful fibre functor detects two-strand morphisms by their coefficients. -/
theorem eq_of_endCoeff [F.Faithful] {f g : V ⊗ V ⟶ V ⊗ V}
    (h : endCoeff F b f = endCoeff F b g) : f = g := by
  apply F.map_injective
  have h1 : fibreEnd F f = fibreEnd F g := by
    apply ModuleCat.hom_ext
    refine (b.tensorProduct b).ext fun ⟨i, j⟩ => ?_
    rw [Basis.tensorProduct_apply]
    show (fibreEnd F f).hom _ = (fibreEnd F g).hom _
    rw [fibreEnd_tmul F b, fibreEnd_tmul F b, h]
  have h2 := congrArg (fun φ => δ F V V ≫ φ ≫ μ F V V) h1
  simpa using h2

theorem fibreEnd_comp (f g : V ⊗ V ⟶ V ⊗ V) : fibreEnd F (f ≫ g) = fibreEnd F f ≫ fibreEnd F g := by
  simp [fibreEnd]

theorem endCoeff_comp (f g : V ⊗ V ⟶ V ⊗ V) (k l i j : Fin n) :
    endCoeff F b (f ≫ g) k l i j =
      ∑ p, ∑ q, endCoeff F b g k l p q * endCoeff F b f p q i j := by
  rw [endCoeff, fibreEnd_comp, ModuleCat.hom_comp, LinearMap.comp_apply, fibreEnd_tmul F b]
  simp only [map_sum, map_smul, Finsupp.coe_finset_sum, Finset.sum_apply, Finsupp.smul_apply,
    smul_eq_mul]
  exact Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun q _ => mul_comm _ _

theorem endCoeff_id (k l i j : Fin n) :
    endCoeff F b (𝟙 (V ⊗ V)) k l i j = if k = i ∧ l = j then 1 else 0 := by
  have : fibreEnd F (𝟙 (V ⊗ V)) = 𝟙 _ := by simp [fibreEnd]
  rw [endCoeff, this, ModuleCat.hom_id, LinearMap.id_apply, ← Basis.tensorProduct_apply,
    Basis.repr_self, Finsupp.single_apply]
  simp only [Prod.mk.injEq, eq_comm]

theorem endCoeff_add [Preadditive C] [F.Additive] (f g : V ⊗ V ⟶ V ⊗ V) (k l i j : Fin n) :
    endCoeff F b (f + g) k l i j = endCoeff F b f k l i j + endCoeff F b g k l i j := by
  have : fibreEnd F (f + g) = fibreEnd F f + fibreEnd F g := by
    simp [fibreEnd, Preadditive.add_comp, Preadditive.comp_add]
  rw [endCoeff, this, ModuleCat.hom_add, LinearMap.add_apply, map_add, Finsupp.add_apply]
  rfl

theorem endCoeff_smul [Preadditive C] [Linear R C] [F.Additive] [F.Linear R] (r : R)
    (f : V ⊗ V ⟶ V ⊗ V) (k l i j : Fin n) :
    endCoeff F b (r • f) k l i j = r * endCoeff F b f k l i j := by
  have : fibreEnd F (r • f) = r • fibreEnd F f := by
    simp [fibreEnd, F.map_smul, Linear.smul_comp, Linear.comp_smul]
  rw [endCoeff, this, ModuleCat.hom_smul, LinearMap.smul_apply, map_smul, Finsupp.smul_apply]
  rfl

theorem endCoeff_comp_form (f : V ⊗ V ⟶ V ⊗ V) (e : V ⊗ V ⟶ 𝟙_ C) (i j : Fin n) :
    formCoeff F b (f ≫ e) i j = ∑ k, ∑ l, endCoeff F b f k l i j * formCoeff F b e k l := by
  have : fibreForm F (f ≫ e) = fibreEnd F f ≫ fibreForm F e := by simp [fibreEnd, fibreForm]
  rw [formCoeff, this, ModuleCat.hom_comp, LinearMap.comp_apply, fibreEnd_tmul F b]
  simp only [map_sum, map_smul]
  rfl

theorem formCoeff_smul [Preadditive C] [Linear R C] [F.Additive] [F.Linear R] (r : R)
    (e : V ⊗ V ⟶ 𝟙_ C) (i j : Fin n) : formCoeff F b (r • e) i j = r * formCoeff F b e i j := by
  have : fibreForm F (r • e) = r • fibreForm F e := by
    simp [fibreForm, F.map_smul, Linear.smul_comp, Linear.comp_smul]
  rw [formCoeff, this, ModuleCat.hom_smul, LinearMap.smul_apply]
  rfl

theorem endCoeff_form_coform (e : V ⊗ V ⟶ 𝟙_ C) (h : 𝟙_ C ⟶ V ⊗ V) (k l i j : Fin n) :
    endCoeff F b (e ≫ h) k l i j = formCoeff F b e i j * coformCoeff F b h k l := by
  have : fibreEnd F (e ≫ h) = fibreForm F e ≫ fibreCoform F h := by
    simp [fibreEnd, fibreForm, fibreCoform]
  rw [endCoeff, this, ModuleCat.hom_comp, LinearMap.comp_apply]
  have h1 : (fibreForm F e).hom (TensorProduct.tmul R (b i) (b j)) =
      formCoeff F b e i j • (1 : R) := by simp [formCoeff]
  rw [h1, map_smul, map_smul, Finsupp.smul_apply, smul_eq_mul]
  rfl

/-- The loop value in coordinates. -/
theorem coform_comp_form (e : V ⊗ V ⟶ 𝟙_ C) (h : 𝟙_ C ⟶ V ⊗ V) :
    ∑ i, ∑ j, formCoeff F b e i j * coformCoeff F b h i j =
      (Functor.LaxMonoidal.ε F ≫ F.map (h ≫ e) ≫ Functor.OplaxMonoidal.η F).hom (1 : R) := by
  have h1 : Functor.LaxMonoidal.ε F ≫ F.map (h ≫ e) ≫ Functor.OplaxMonoidal.η F =
      fibreCoform F h ≫ fibreForm F e := by simp [fibreForm, fibreCoform]
  rw [h1, ModuleCat.hom_comp, LinearMap.comp_apply, fibreCoform_one F b]
  simp only [map_sum, map_smul]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => mul_comm _ _

/-- An endomorphism of the unit is its value on the fibre, times the identity. -/
theorem eq_loopScalarOf_smul [Preadditive C] [Linear R C] [F.Faithful] [F.Additive] [F.Linear R]
    (f : 𝟙_ C ⟶ 𝟙_ C) :
    f = (Functor.LaxMonoidal.ε F ≫ F.map f ≫ Functor.OplaxMonoidal.η F).hom (1 : R) •
      𝟙 (𝟙_ C) := by
  apply F.map_injective
  set φ := Functor.LaxMonoidal.ε F ≫ F.map f ≫ Functor.OplaxMonoidal.η F with hφ
  have h1 : φ = φ.hom (1 : R) • 𝟙 _ := by
    apply ModuleCat.hom_ext
    refine LinearMap.ext_ring ?_
    simp only [ModuleCat.hom_smul, ModuleCat.hom_id, LinearMap.smul_apply]
    exact (mul_one _).symm
  have h2 : F.map f = Functor.OplaxMonoidal.η F ≫ φ ≫ Functor.LaxMonoidal.ε F := by simp [hφ]
  rw [F.map_smul, F.map_id, h2]
  conv_lhs => rw [h1]
  rw [Linear.smul_comp, Linear.comp_smul, Category.id_comp, Functor.Monoidal.η_ε]

theorem repr_form_right (e : V ⊗ V ⟶ 𝟙_ C) (m x y z : Fin n) :
    b.repr ((ρ_ (F.obj V)).hom.hom ((F.obj V ◁ fibreForm F e).hom
      ((α_ (F.obj V) (F.obj V) (F.obj V)).hom.hom
        (TensorProduct.tmul R (TensorProduct.tmul R (b x) (b y)) (b z))))) m =
      if x = m then formCoeff F b e y z else 0 := by
  rw [ModuleCat.MonoidalCategory.associator_hom_apply,
    ModuleCat.MonoidalCategory.whiskerLeft_apply (F.obj V) (fibreForm F e) (b x)
      (TensorProduct.tmul R (b y) (b z)),
    ModuleCat.MonoidalCategory.rightUnitor_hom_apply, map_smul, Finsupp.smul_apply,
    Basis.repr_self, Finsupp.single_apply, smul_eq_mul, mul_ite, mul_one, mul_zero]
  rfl

/-- **A slide relation in coordinates.** -/
theorem slide_coeff (e : V ⊗ V ⟶ 𝟙_ C) (f f' : V ⊗ V ⟶ V ⊗ V)
    (hs : f ▷ V ≫ (α_ V V V).hom ≫ V ◁ e ≫ (ρ_ V).hom =
      (α_ V V V).hom ≫ V ◁ f' ≫ (α_ V V V).inv ≫ e ▷ V ≫ (λ_ V).hom) (i j k m : Fin n) :
    ∑ l, endCoeff F b f m l i j * formCoeff F b e l k =
      ∑ l, formCoeff F b e i l * endCoeff F b f' l m j k := by
  have h := congrArg (fun φ => μ F V V ▷ F.obj V ≫ μ F (V ⊗ V) V ≫ F.map φ) hs
  simp only [Functor.map_comp, Functor.Monoidal.map_whiskerLeft,
    Functor.Monoidal.map_whiskerRight, Functor.Monoidal.map_leftUnitor,
    Functor.Monoidal.map_rightUnitor, Functor.Monoidal.map_associator,
    Functor.Monoidal.map_associator_inv, Category.assoc, Functor.Monoidal.μ_δ_assoc] at h
  have hT : fibreEnd F f ▷ F.obj V ≫ (α_ _ _ _).hom ≫ F.obj V ◁ fibreForm F e ≫ (ρ_ _).hom =
      (α_ _ _ _).hom ≫ F.obj V ◁ fibreEnd F f' ≫ (α_ _ _ _).inv ≫ fibreForm F e ▷ F.obj V ≫
        (λ_ _).hom := by
    simp only [fibreEnd, fibreForm, MonoidalCategory.comp_whiskerRight,
      MonoidalCategory.whiskerLeft_comp, Category.assoc]
    simpa using h
  have hK := congrArg (fun φ : (F.obj V ⊗ F.obj V) ⊗ F.obj V ⟶ F.obj V =>
    b.repr (φ.hom (TensorProduct.tmul R (TensorProduct.tmul R (b i) (b j)) (b k))) m) hT
  simp only [ModuleCat.hom_comp, LinearMap.comp_apply] at hK
  rw [ModuleCat.MonoidalCategory.whiskerRight_apply (fibreEnd F f) (F.obj V)
      (TensorProduct.tmul R (b i) (b j)) (b k),
    ModuleCat.MonoidalCategory.associator_hom_apply,
    ModuleCat.MonoidalCategory.whiskerLeft_apply (F.obj V) (fibreEnd F f') (b i)
      (TensorProduct.tmul R (b j) (b k)),
    fibreEnd_tmul F b, fibreEnd_tmul F b] at hK
  simp only [TensorProduct.sum_tmul, TensorProduct.tmul_sum, TensorProduct.tmul_smul,
    ← TensorProduct.smul_tmul', map_sum, map_smul] at hK
  have e2 : ∀ x y z : Fin n, b.repr ((λ_ (F.obj V)).hom.hom ((fibreForm F e ▷ F.obj V).hom
      ((α_ (F.obj V) (F.obj V) (F.obj V)).inv.hom
        (TensorProduct.tmul R (b x) (TensorProduct.tmul R (b y) (b z)))))) m =
      if z = m then formCoeff F b e x y else 0 := by
    intro x y z
    rw [ModuleCat.MonoidalCategory.associator_inv_apply,
      ModuleCat.MonoidalCategory.whiskerRight_apply (fibreForm F e) (F.obj V)
        (TensorProduct.tmul R (b x) (b y)) (b z),
      ModuleCat.MonoidalCategory.leftUnitor_hom_apply, map_smul, Finsupp.smul_apply,
      Basis.repr_self, Finsupp.single_apply, smul_eq_mul, mul_ite, mul_one, mul_zero]
    rfl
  simp only [Finsupp.coe_finset_sum, Finset.sum_apply, Finsupp.smul_apply, repr_form_right, e2,
    smul_eq_mul, mul_ite, mul_zero] at hK
  rw [Finset.sum_comm] at hK
  simpa [Finset.sum_ite_eq', mul_comm] using hK

/-- **The left snake identity in coordinates.** -/
theorem snake_coeff (e : V ⊗ V ⟶ 𝟙_ C) (h : 𝟙_ C ⟶ V ⊗ V)
    (hs : (λ_ V).inv ≫ h ▷ V ≫ (α_ V V V).hom ≫ V ◁ e ≫ (ρ_ V).hom = 𝟙 V) (i m : Fin n) :
    ∑ l, coformCoeff F b h m l * formCoeff F b e l i = if m = i then 1 else 0 := by
  have hT : (λ_ (F.obj V)).inv ≫ fibreCoform F h ▷ F.obj V ≫ (α_ _ _ _).hom ≫
      F.obj V ◁ fibreForm F e ≫ (ρ_ (F.obj V)).hom = 𝟙 (F.obj V) := by
    have := congrArg F.map hs
    simp only [Functor.map_comp, Functor.Monoidal.map_whiskerLeft,
      Functor.Monoidal.map_whiskerRight, Functor.Monoidal.map_leftUnitor_inv,
      Functor.Monoidal.map_rightUnitor, Functor.Monoidal.map_associator] at this
    rw [CategoryTheory.Functor.map_id] at this
    rw [← this]
    simp only [MonoidalCategory.comp_whiskerRight, MonoidalCategory.whiskerLeft_comp,
      Category.assoc, Functor.Monoidal.μ_δ_assoc]
  have hK := congrArg (fun φ : F.obj V ⟶ F.obj V => b.repr (φ.hom (b i)) m) hT
  simp only [ModuleCat.hom_comp, LinearMap.comp_apply] at hK
  rw [ModuleCat.MonoidalCategory.leftUnitor_inv_apply,
    ModuleCat.MonoidalCategory.whiskerRight_apply (fibreCoform F h) (F.obj V) (1 : R) (b i),
    fibreCoform_one F b] at hK
  simp only [TensorProduct.sum_tmul, ← TensorProduct.smul_tmul', map_sum, map_smul,
    Finsupp.coe_finset_sum, Finset.sum_apply, Finsupp.smul_apply, repr_form_right, smul_eq_mul,
    mul_ite, mul_zero, ModuleCat.hom_id, LinearMap.id_apply, Basis.repr_self,
    Finsupp.single_apply] at hK
  rw [Finset.sum_comm] at hK
  simpa [eq_comm] using hK

/-- `V ⊗ V` does not factor through `𝟙` when the fibre of `V` has rank two, not even after multiplication by a scalar `u ≠ 0`. -/
theorem eq_zero_of_smul_id_eq_smul_factor_unit [Preadditive C] [Linear R C] [F.Additive] [F.Linear R]
    {V : C} (b : Basis (Fin 2) R (F.obj V)) (f : V ⊗ V ⟶ 𝟙_ C) (g : 𝟙_ C ⟶ V ⊗ V) {u : R}
    (h : u • 𝟙 (V ⊗ V) = u • (f ≫ g)) : u = 0 := by
  have e : ∀ k l i j, u * (if k = i ∧ l = j then 1 else 0) = u * (formCoeff F b f i j * coformCoeff F b g k l) := by
    intro k l i j
    rw [← endCoeff_id F b, ← endCoeff_smul, h, endCoeff_smul, endCoeff_form_coform]
  have e0 := e 0 0 0 0; have e1 := e 0 1 0 1; have e2 := e 0 0 0 1
  simp at e0 e1 e2
  linear_combination e0 + formCoeff F b f 0 0 * coformCoeff F b g 0 0 * e1 -
    formCoeff F b f 0 0 * coformCoeff F b g 0 1 * e2

include b in
/-- A scalar that kills the cup-cap of a snake pair is zero. -/
theorem eq_zero_of_smul_cupCap_eq_zero [Preadditive C] [Linear R C] [F.Additive] [F.Linear R] [NeZero n]
    (e : V ⊗ V ⟶ 𝟙_ C) (h : 𝟙_ C ⟶ V ⊗ V)
    (hs : (λ_ V).inv ≫ h ▷ V ≫ (α_ V V V).hom ≫ V ◁ e ≫ (ρ_ V).hom = 𝟙 V) {u : R}
    (hu : u • (e ≫ h) = 0) : u = 0 := by
  have h1 : ∀ l, u * (coformCoeff F b h 0 l * formCoeff F b e l 0) = 0 := by
    intro l
    rw [mul_comm (coformCoeff F b h 0 l), ← endCoeff_form_coform, ← endCoeff_smul, hu, ← zero_smul R (𝟙 (V ⊗ V)),
      endCoeff_smul, zero_mul]
  have h2 := congrArg (u * ·) (snake_coeff F b e h hs 0 0)
  simp only [Finset.mul_sum, h1, Finset.sum_const_zero, if_true, mul_one] at h2
  exact h2.symm

end Coordinates

end MathlibExt.FibreTorsionFree
