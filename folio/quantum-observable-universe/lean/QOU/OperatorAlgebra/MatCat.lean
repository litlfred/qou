import QOU.OperatorAlgebra.DaggerConvolution
import Mathlib.CategoryTheory.Monoidal.Preadditive
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.LinearAlgebra.FiniteDimensional.Defs

/-!
# Matrices over a commutative `*`-ring form a dagger monoidal category

`MatCat R` has as objects the finite types `ι` and as morphisms `X ⟶ Y` the matrices
`Y.ι → X.ι → R`. Composition is the matrix product, the tensor product of objects is
`ι × κ` with the Kronecker product of matrices, and the dagger is the conjugate transpose.
Over `ℂ` these are the matrices of linear maps `ℓ²(ι) → ℓ²(κ)` in their standard bases;
`QOU.Transcendental.OperatorAlgebra.FinHilb` adds the operator norm. Everything here is
algebraic and holds over every commutative `*`-ring.

* `MatCat.instMonoidalCategory`, `MonoidalPreadditive`, `MonoidalLinear R`;
* `MatCat.instDaggerMonoidal`: the conjugate transpose is a dagger;
* `MatCat.end_unit_eq_smul`: every endomorphism of the unit is a scalar.

## Base ring (§7c)

Every commutative ring `R` with an involution `star` (`StarRing R`).
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory

namespace QOU.OperatorAlgebra

open DaggerMonoidal

universe u

/-- An object of `MatCat R`: a finite index type. -/
structure MatCat (R : Type u) : Type (u + 1) where
  /-- The index set. -/
  ι : Type u
  [fin : Fintype ι]
  [dec : DecidableEq ι]

attribute [instance] MatCat.fin MatCat.dec

namespace MatCat

variable {R : Type u} [CommRing R]

instance : Category (MatCat R) where
  Hom X Y := Y.ι → X.ι → R
  id X := fun j i => if j = i then 1 else 0
  comp f g := fun k i => ∑ j, g k j * f j i
  id_comp f := funext fun k => funext fun i => by
    simp only [mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  comp_id f := funext fun k => funext fun i => by
    simp only [ite_mul, one_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, if_true]
  assoc f g h := funext fun l => funext fun i => by
    simp only [Finset.mul_sum, Finset.sum_mul]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring

theorem comp_apply {X Y Z : MatCat R} (f : X ⟶ Y) (g : Y ⟶ Z) (k : Z.ι) (i : X.ι) :
    (f ≫ g) k i = ∑ j, g k j * f j i := rfl

theorem id_apply (X : MatCat R) (j i : X.ι) : (𝟙 X : X ⟶ X) j i = if j = i then 1 else 0 := rfl

@[ext]
theorem hom_ext {X Y : MatCat R} {f g : X ⟶ Y} (h : ∀ j i, f j i = g j i) : f = g :=
  funext fun j => funext fun i => h j i

instance (X Y : MatCat R) : AddCommGroup (X ⟶ Y) := inferInstanceAs (AddCommGroup (Y.ι → X.ι → R))

instance (X Y : MatCat R) : Module R (X ⟶ Y) := inferInstanceAs (Module R (Y.ι → X.ι → R))

theorem add_apply {X Y : MatCat R} (f g : X ⟶ Y) (j : Y.ι) (i : X.ι) :
    (f + g) j i = f j i + g j i := rfl

theorem smul_apply {X Y : MatCat R} (r : R) (f : X ⟶ Y) (j : Y.ι) (i : X.ι) :
    (r • f) j i = r * f j i := rfl

instance {K : Type u} [Field K] (X Y : MatCat K) : FiniteDimensional K (X ⟶ Y) :=
  inferInstanceAs (FiniteDimensional K (Y.ι → X.ι → K))

theorem zero_apply {X Y : MatCat R} (j : Y.ι) (i : X.ι) : (0 : X ⟶ Y) j i = 0 := rfl

instance : Preadditive (MatCat R) where
  homGroup X Y := inferInstance
  add_comp _ _ _ f f' g := hom_ext fun k i => by
    simp only [comp_apply, add_apply, mul_add, Finset.sum_add_distrib]
  comp_add _ _ _ f g g' := hom_ext fun k i => by
    simp only [comp_apply, add_apply, add_mul, Finset.sum_add_distrib]

instance : Linear R (MatCat R) where
  homModule _ _ := inferInstance
  smul_comp _ _ _ r f g := hom_ext fun k i => by
    simp only [comp_apply, smul_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => by ring
  comp_smul _ _ _ f r g := hom_ext fun k i => by
    simp only [comp_apply, smul_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => by ring

/-! ### Relabellings and the Kronecker product -/

/-- The permutation matrix of a relabelling `e`. -/
def perm {X Y : MatCat R} (e : X.ι ≃ Y.ι) : X ⟶ Y := fun j i => if j = e i then 1 else 0

theorem comp_perm {X Y Z : MatCat R} (e : X.ι ≃ Y.ι) (g : Y ⟶ Z) (l : Z.ι) (i : X.ι) :
    (perm e ≫ g) l i = g l (e i) := by
  simp [comp_apply, perm]

theorem perm_comp {X Y Z : MatCat R} (e : Y.ι ≃ Z.ι) (f : X ⟶ Y) (l : Z.ι) (i : X.ι) :
    (f ≫ perm e) l i = f (e.symm l) i := by
  simp only [comp_apply, perm, ite_mul, one_mul, zero_mul]
  rw [Finset.sum_eq_single (e.symm l)]
  · simp
  · intro j _ hj; rw [if_neg]; intro h; exact hj (by rw [h]; simp)
  · simp

theorem perm_trans {X Y Z : MatCat R} (e : X.ι ≃ Y.ι) (e' : Y.ι ≃ Z.ι) :
    perm e ≫ perm e' = perm (Y := Z) (e.trans e') :=
  hom_ext fun l i => by rw [comp_perm]; rfl

theorem perm_refl (X : MatCat R) : perm (Equiv.refl X.ι) = 𝟙 X := rfl

/-- The tensor product of objects: `ι × κ`. -/
abbrev tensorObj (X Y : MatCat R) : MatCat R := ⟨X.ι × Y.ι⟩

/-- The Kronecker product of matrices. -/
def tens {X Y X' Y' : MatCat R} (f : X ⟶ Y) (g : X' ⟶ Y') : tensorObj X X' ⟶ tensorObj Y Y' :=
  fun b a => f b.1 a.1 * g b.2 a.2

theorem tens_apply {X Y X' Y' : MatCat R} (f : X ⟶ Y) (g : X' ⟶ Y') (b : (tensorObj Y Y').ι)
    (a : (tensorObj X X').ι) : tens f g b a = f b.1 a.1 * g b.2 a.2 := rfl

theorem tens_comp {X Y Z X' Y' Z' : MatCat R} (f : X ⟶ Y) (g : Y ⟶ Z) (f' : X' ⟶ Y')
    (g' : Y' ⟶ Z') : tens (f ≫ g) (f' ≫ g') = tens f f' ≫ tens g g' :=
  hom_ext fun b a => by
    show (∑ j, g b.1 j * f j a.1) * (∑ j, g' b.2 j * f' j a.2) = ∑ c : Y.ι × Y'.ι, _ * _
    rw [Fintype.sum_prod_type, Finset.sum_mul_sum]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by
      simp only [tens_apply]; ring

theorem tens_perm {X Y X' Y' : MatCat R} (e : X.ι ≃ Y.ι) (e' : X'.ι ≃ Y'.ι) :
    tens (perm e) (perm e') = perm (X := tensorObj X X') (Y := tensorObj Y Y') (e.prodCongr e') :=
  hom_ext fun b a => by
    obtain ⟨b1, b2⟩ := b
    obtain ⟨a1, a2⟩ := a
    simp only [tens_apply, perm, Equiv.prodCongr_apply, Prod.map_apply, Prod.mk.injEq]
    split_ifs <;> simp_all

/-- The unit: a one-point index set. -/
abbrev unit : MatCat R := ⟨PUnit⟩

/-- The isomorphism of objects given by a relabelling. -/
def permIso {X Y : MatCat R} (e : X.ι ≃ Y.ι) : X ≅ Y where
  hom := perm e
  inv := perm e.symm
  hom_inv_id := by rw [perm_trans, Equiv.self_trans_symm]; rfl
  inv_hom_id := by rw [perm_trans, Equiv.symm_trans_self]; rfl

instance : MonoidalCategoryStruct (MatCat R) where
  tensorObj := tensorObj
  whiskerLeft X _ _ f := tens (𝟙 X) f
  whiskerRight f Y := tens f (𝟙 Y)
  tensorHom f g := tens f g
  tensorUnit := unit
  associator X Y Z := permIso (Equiv.prodAssoc X.ι Y.ι Z.ι)
  leftUnitor X := permIso (Equiv.punitProd X.ι)
  rightUnitor X := permIso (Equiv.prodPUnit X.ι)

instance : MonoidalCategory (MatCat R) :=
  MonoidalCategory.ofTensorHom
    (id_tensorHom := by intros; rfl)
    (tensorHom_id := by intros; rfl)
    (id_tensorHom_id := fun X Y => (tens_perm (Equiv.refl _) (Equiv.refl _)).trans rfl)
    (tensorHom_comp_tensorHom := fun f₁ f₂ g₁ g₂ => (tens_comp f₁ g₁ f₂ g₂).symm)
    (associator_naturality := fun f₁ f₂ f₃ => hom_ext fun b a => by
      show (tens (tens f₁ f₂) f₃ ≫ perm _) b a = (perm _ ≫ tens f₁ (tens f₂ f₃)) b a
      rw [perm_comp, comp_perm]
      rcases b with ⟨b1, b2, b3⟩
      rcases a with ⟨⟨a1, a2⟩, a3⟩
      exact mul_assoc _ _ _)
    (leftUnitor_naturality := fun f => hom_ext fun b a => by
      show (tens (𝟙 _) f ≫ perm _) b a = (perm _ ≫ f) b a
      rw [perm_comp, comp_perm]
      rcases a with ⟨⟨⟩, a⟩
      show (if (PUnit.unit : PUnit) = PUnit.unit then (1 : R) else 0) * _ = _
      rw [if_pos rfl, one_mul]; rfl)
    (rightUnitor_naturality := fun f => hom_ext fun b a => by
      show (tens f (𝟙 _) ≫ perm _) b a = (perm _ ≫ f) b a
      rw [perm_comp, comp_perm]
      rcases a with ⟨a, ⟨⟩⟩
      show _ * (if (PUnit.unit : PUnit) = PUnit.unit then (1 : R) else 0) = _
      rw [if_pos rfl, mul_one]; rfl)
    (pentagon := fun W X Y Z => by
      show tens (perm _) (𝟙 _) ≫ perm _ ≫ tens (𝟙 _) (perm _) = perm _ ≫ perm _
      rw [← perm_refl, ← perm_refl, tens_perm, tens_perm, perm_trans, perm_trans, perm_trans]
      rfl)
    (triangle := fun X Y => by
      show perm _ ≫ tens (𝟙 _) (perm _) = tens (perm _) (𝟙 _)
      rw [← perm_refl, ← perm_refl, tens_perm, tens_perm, perm_trans]
      rfl)

theorem tensorHom_eq {X₁ Y₁ X₂ Y₂ : MatCat R} (f : X₁ ⟶ Y₁) (g : X₂ ⟶ Y₂) :
    f ⊗ₘ g = tens f g := rfl

instance : MonoidalPreadditive (MatCat R) where
  whiskerLeft_zero := hom_ext fun _ _ => mul_zero _
  zero_whiskerRight := hom_ext fun _ _ => zero_mul _
  whiskerLeft_add _ _ := hom_ext fun _ _ => mul_add _ _ _
  add_whiskerRight _ _ := hom_ext fun _ _ => add_mul _ _ _

instance : MonoidalLinear R (MatCat R) where
  whiskerLeft_smul X _ _ r f := hom_ext fun b a => by
    rcases b with ⟨b1, b2⟩; rcases a with ⟨a1, a2⟩
    exact mul_left_comm ((𝟙 X : X ⟶ X) b1 a1) r (f b2 a2)
  smul_whiskerRight r _ _ f X := hom_ext fun b a => by
    rcases b with ⟨b1, b2⟩; rcases a with ⟨a1, a2⟩
    exact mul_assoc r (f b1 a1) ((𝟙 X : X ⟶ X) b2 a2)

/-! ### The conjugate transpose -/

variable [StarRing R]

/-- The conjugate transpose. -/
def dagM {X Y : MatCat R} (f : X ⟶ Y) : Y ⟶ X := fun i j => star (f j i)

theorem dagM_perm {X Y : MatCat R} (e : X.ι ≃ Y.ι) : dagM (perm e) = perm e.symm :=
  hom_ext fun i j => by
    simp only [dagM, perm]
    by_cases h : j = e i
    · rw [if_pos h, if_pos (by rw [h]; simp), star_one]
    · rw [if_neg h, if_neg (fun h' => h (by rw [h']; simp)), star_zero]

instance : DaggerMonoidal R (MatCat R) where
  dag := dagM
  dag_id X := hom_ext fun i j => by
    simp only [dagM, id_apply]
    by_cases h : i = j
    · subst h; simp
    · rw [if_neg (Ne.symm h), if_neg h, star_zero]
  dag_comp f g := hom_ext fun i k => by
    show starRingEnd R (∑ j, g k j * f j i) = ∑ j, starRingEnd R (f j i) * starRingEnd R (g k j)
    rw [map_sum]
    exact Finset.sum_congr rfl fun _ _ => by rw [map_mul, mul_comm]
  dag_dag f := hom_ext fun _ _ => star_star _
  dag_add f g := hom_ext fun _ _ => star_add _ _
  dag_smul r f := hom_ext fun _ _ => star_mul' _ _
  dag_tensor f g := hom_ext fun b a => by
    rcases b with ⟨b1, b2⟩; rcases a with ⟨a1, a2⟩
    exact star_mul' (f a1 b1) (g a2 b2)
  dag_associator X Y Z := dagM_perm (X := tensorObj (tensorObj X Y) Z)
    (Y := tensorObj X (tensorObj Y Z)) (Equiv.prodAssoc X.ι Y.ι Z.ι)
  dag_leftUnitor X := dagM_perm (X := tensorObj unit X) (Y := X) (Equiv.punitProd X.ι)
  dag_rightUnitor X := dagM_perm (X := tensorObj X unit) (Y := X) (Equiv.prodPUnit X.ι)

end MatCat

/-- **The unit is simple**: every endomorphism of the unit of `MatCat R` is a scalar. -/
theorem MatCat.end_unit_eq_smul {R : Type u} [CommRing R] (f : 𝟙_ (MatCat R) ⟶ 𝟙_ (MatCat R)) :
    f = f PUnit.unit PUnit.unit • 𝟙 (𝟙_ (MatCat R)) :=
  MatCat.hom_ext fun j i => by
    rcases j; rcases i
    show _ = _ * (if (PUnit.unit : PUnit) = PUnit.unit then (1 : R) else 0)
    rw [if_pos rfl, mul_one]

end QOU.OperatorAlgebra
