import MathlibExt.RibbonVerlinde
import Mathlib.CategoryTheory.Monoidal.Mon_

/-!
# Algebra objects from presheaves with a product

* `PresheafAlgebra C`: a presheaf on a monoidal category `C` with a natural, associative and unital
  product `F X × F Y → F (X ⊗ Y)`;
* `PresheafAlgebra.Rep`: an object `A` with a universal element;
* `PresheafAlgebra.Rep.monObj`: such an `A` is a monoid object;
* `PresheafAlgebra.Rep.mul_comm_of`: it is commutative when the universal element commutes with
  itself;
* `LinPresheaf K C`: a presheaf of `K`-modules on a preadditive category;
* `LinPresheaf.bijective_of_family`: when every object is a sum of retracts of members of a family
  `V` with only scalars as endomorphisms and no morphisms between different members, and the module
  `F (V l)` has a basis with `n l` elements for every `l`, then a direct sum of `n l` copies of
  every `V l` represents `F`.

-- Ref: [kirillov-ostrik2002] https://arxiv.org/abs/math/0101219, §3
-- Ref: [ostrik2003] https://arxiv.org/abs/math/0111139, §3.2
-/

set_option autoImplicit false

universe w

namespace CategoryTheory

open MonoidalCategory

/-- A presheaf with a natural, associative and unital product. -/
structure PresheafAlgebra (C : Type*) [Category C] [MonoidalCategory C] where
  /-- the elements over `X` -/
  obj : C → Type w
  /-- restriction along a morphism -/
  res : ∀ {X Y : C}, (X ⟶ Y) → obj Y → obj X
  res_id : ∀ {X : C} (x : obj X), res (𝟙 X) x = x
  res_comp : ∀ {X Y Z : C} (f : X ⟶ Y) (g : Y ⟶ Z) (z : obj Z), res (f ≫ g) z = res f (res g z)
  /-- the product -/
  mul : ∀ {X Y : C}, obj X → obj Y → obj (X ⊗ Y)
  /-- the unit -/
  one : obj (𝟙_ C)
  res_mul : ∀ {X X' Y Y' : C} (f : X ⟶ X') (g : Y ⟶ Y') (x : obj X') (y : obj Y'),
    res (f ⊗ₘ g) (mul x y) = mul (res f x) (res g y)
  assoc : ∀ {X Y Z : C} (x : obj X) (y : obj Y) (z : obj Z),
    res (α_ X Y Z).hom (mul x (mul y z)) = mul (mul x y) z
  one_mul : ∀ {X : C} (x : obj X), res (λ_ X).hom x = mul one x
  mul_one : ∀ {X : C} (x : obj X), res (ρ_ X).hom x = mul x one

namespace PresheafAlgebra

variable {C : Type*} [Category C] [MonoidalCategory C] (F : PresheafAlgebra.{w} C)

/-- `A` represents `F` with the universal element `u`. -/
structure Rep (A : C) where
  /-- the universal element -/
  u : F.obj A
  bij : ∀ X : C, Function.Bijective fun f : X ⟶ A => F.res f u

namespace Rep

variable {F} {A : C} (R : F.Rep A)

/-- The morphism to `A` of an element. -/
noncomputable def lift {X : C} (x : F.obj X) : X ⟶ A := (R.bij X).2 x |>.choose

@[simp] theorem res_lift {X : C} (x : F.obj X) : F.res (R.lift x) R.u = x :=
  ((R.bij X).2 x).choose_spec

theorem hom_ext {X : C} {f g : X ⟶ A} (h : F.res f R.u = F.res g R.u) : f = g := (R.bij X).1 h

/-- The multiplication corresponds to the square of the universal element. -/
noncomputable def mul : A ⊗ A ⟶ A := R.lift (F.mul R.u R.u)

/-- The unit. -/
noncomputable def one : 𝟙_ C ⟶ A := R.lift F.one

theorem res_mul_u : F.res R.mul R.u = F.mul R.u R.u := R.res_lift _

theorem res_one_u : F.res R.one R.u = F.one := R.res_lift _

/-- **An object that represents a presheaf with a product is an algebra.** -/
@[reducible]
noncomputable def monObj : MonObj A where
  one := R.one
  mul := R.mul
  one_mul := R.hom_ext (by
    rw [F.res_comp, res_mul_u, ← tensorHom_id, F.res_mul, res_one_u, F.res_id, F.one_mul])
  mul_one := R.hom_ext (by
    rw [F.res_comp, res_mul_u, ← id_tensorHom, F.res_mul, res_one_u, F.res_id, F.mul_one])
  mul_assoc := R.hom_ext (by
    rw [F.res_comp, res_mul_u, ← tensorHom_id, F.res_mul, res_mul_u, F.res_id, F.res_comp,
      F.res_comp, res_mul_u, ← id_tensorHom, F.res_mul, res_mul_u, F.res_id, F.assoc])

/-- The product with any morphism in place of the braiding. -/
theorem comp_mul_of {b : A ⊗ A ⟶ A ⊗ A} (h : F.res b (F.mul R.u R.u) = F.mul R.u R.u) :
    b ≫ R.mul = R.mul :=
  R.hom_ext (by rw [F.res_comp, res_mul_u, h])

end Rep

end PresheafAlgebra

/-! ### Linear presheaves -/

/-- A presheaf of `K`-modules, additive on morphisms. -/
structure LinPresheaf (K : Type*) [CommRing K] (C : Type*) [Category C] [Preadditive C]
    [Linear K C] where
  /-- the elements over `X` -/
  obj : C → Type w
  [grp : ∀ X, AddCommGroup (obj X)]
  [mod : ∀ X, Module K (obj X)]
  /-- restriction along a morphism -/
  res : ∀ {X Y : C}, (X ⟶ Y) → (obj Y →ₗ[K] obj X)
  res_id : ∀ {X : C} (x : obj X), res (𝟙 X) x = x
  res_comp : ∀ {X Y Z : C} (f : X ⟶ Y) (g : Y ⟶ Z) (z : obj Z), res (f ≫ g) z = res f (res g z)
  res_add : ∀ {X Y : C} (f g : X ⟶ Y) (y : obj Y), res (f + g) y = res f y + res g y
  res_smul : ∀ {X Y : C} (c : K) (f : X ⟶ Y) (y : obj Y), res (c • f) y = c • res f y

namespace LinPresheaf

attribute [instance] LinPresheaf.grp LinPresheaf.mod

variable {K : Type*} [CommRing K] {C : Type*} [Category C] [Preadditive C] [Linear K C]
  (F : LinPresheaf.{w} K C)

theorem res_zero {X Y : C} (y : F.obj Y) : F.res (0 : X ⟶ Y) y = 0 := by
  have := F.res_smul (0 : K) (0 : X ⟶ Y) y
  rwa [zero_smul, zero_smul] at this

theorem res_sum {J : Type*} (s : Finset J) {X Y : C} (f : J → (X ⟶ Y)) (y : F.obj Y) :
    F.res (∑ j ∈ s, f j) y = ∑ j ∈ s, F.res (f j) y := by
  induction s using Finset.cons_induction with
  | empty => simp [res_zero]
  | cons a s ha ih => rw [Finset.sum_cons, Finset.sum_cons, F.res_add, ih]

/-- Isomorphic objects have isomorphic modules. -/
def isoEquiv {X Y : C} (e : X ≅ Y) : F.obj Y ≃ₗ[K] F.obj X :=
  LinearEquiv.ofLinear (F.res e.hom) (F.res e.inv)
    (LinearMap.ext fun x => by simp [← F.res_comp, F.res_id])
    (LinearMap.ext fun x => by simp [← F.res_comp, F.res_id])

/-- A universal element for a family is universal for everything that the family dominates. -/
theorem bijective_of_dominated {A : C} (u : F.obj A) {J : Type*} [Fintype J] {W : J → C}
    (hW : ∀ j, Function.Bijective fun f : W j ⟶ A => F.res f u) {X : C}
    (i : ∀ j, W j ⟶ X) (r : ∀ j, X ⟶ W j) (h : ∑ j, r j ≫ i j = 𝟙 X) :
    Function.Bijective fun f : X ⟶ A => F.res f u := by
  constructor
  · intro f g hfg
    have h1 : ∀ j, i j ≫ f = i j ≫ g := fun j => (hW j).1 (by
      show F.res _ u = F.res _ u
      rw [F.res_comp, F.res_comp]; exact congrArg _ hfg)
    rw [← Category.id_comp f, ← Category.id_comp g, ← h, Preadditive.sum_comp,
      Preadditive.sum_comp]
    exact Finset.sum_congr rfl fun j _ => by rw [Category.assoc, Category.assoc, h1]
  · intro x
    choose g hg using fun j => (hW j).2 (F.res (i j) x)
    refine ⟨∑ j, r j ≫ g j, ?_⟩
    show F.res _ u = x
    rw [F.res_sum]
    simp_rw [F.res_comp]
    have : ∀ j, F.res (g j) u = F.res (i j) x := hg
    simp_rw [this, ← F.res_comp, ← F.res_sum, h, F.res_id]

variable {I : Type*} [Fintype I] [DecidableEq I] {V : I → C} {n : I → ℕ}

/-- The element of `F A` made from elements of the `F (V l)`. -/
noncomputable def univ {A : C} (r : ∀ l, Fin (n l) → (A ⟶ V l)) (e : ∀ l, Fin (n l) → F.obj (V l)) :
    F.obj A := ∑ l, ∑ a, F.res (r l a) (e l a)

omit [DecidableEq I] in
/-- **A direct sum of members of a family of simple objects represents `F`** when the numbers of
summands are the ranks of `F` on the family. -/
theorem bijective_of_family (hend : ∀ l, Function.Surjective fun c : K => c • 𝟙 (V l))
    (hhom : ∀ l m, l ≠ m → ∀ f : V l ⟶ V m, f = 0) {A : C}
    (i : ∀ l, Fin (n l) → (V l ⟶ A)) (r : ∀ l, Fin (n l) → (A ⟶ V l))
    (hir : ∀ l a b, i l a ≫ r l b = if a = b then 𝟙 (V l) else 0)
    (hs : ∑ l, ∑ a, r l a ≫ i l a = 𝟙 A) (e : ∀ l, Fin (n l) → F.obj (V l))
    (he : ∀ l, (∀ x, ∃ c : Fin (n l) → K, ∑ a, c a • e l a = x) ∧
      ∀ c : Fin (n l) → K, ∑ a, c a • e l a = 0 → c = 0) (m : I) :
    Function.Bijective fun f : V m ⟶ A => F.res f (F.univ r e) := by
  have key : ∀ (f : V m ⟶ A) (c : Fin (n m) → K), (∀ a, f ≫ r m a = c a • 𝟙 (V m)) →
      F.res f (F.univ r e) = ∑ a, c a • e m a := fun f c hc => by
    rw [univ, map_sum, Finset.sum_eq_single m]
    · rw [map_sum]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [← F.res_comp, hc, F.res_smul, F.res_id]
    · intro l _ hl
      rw [map_sum]
      refine Finset.sum_eq_zero fun a _ => ?_
      rw [← F.res_comp, hhom m l (Ne.symm hl) (f ≫ r l a), F.res_zero]
    · simp
  have hf : ∀ f : V m ⟶ A, f = ∑ a, (f ≫ r m a) ≫ i m a := fun f => by
    conv_lhs => rw [← Category.comp_id f, ← hs, Preadditive.comp_sum]
    rw [Finset.sum_eq_single m]
    · rw [Preadditive.comp_sum]; simp_rw [Category.assoc]
    · intro l _ hl
      rw [Preadditive.comp_sum]
      refine Finset.sum_eq_zero fun a _ => ?_
      rw [← Category.assoc, hhom m l (Ne.symm hl) (f ≫ r l a), Limits.zero_comp]
    · simp
  constructor
  · intro f g hfg
    choose c hc using fun a => hend m (f ≫ r m a)
    choose d hd using fun a => hend m (g ≫ r m a)
    have h1 : F.res f (F.univ r e) = F.res g (F.univ r e) := hfg
    rw [key f c fun a => (hc a).symm, key g d fun a => (hd a).symm, ← sub_eq_zero,
      ← Finset.sum_sub_distrib] at h1
    simp_rw [← sub_smul] at h1
    have h2 := (he m).2 (fun a => c a - d a) h1
    rw [hf f, hf g]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [← hc a, ← hd a, sub_eq_zero.1 (congrFun h2 a)]
  · intro x
    obtain ⟨c, hc⟩ := (he m).1 x
    refine ⟨∑ a, c a • i m a, ?_⟩
    refine (key _ c fun a => ?_).trans hc
    rw [Preadditive.sum_comp, Finset.sum_eq_single a]
    · rw [Linear.smul_comp, hir, if_pos rfl]
    · intro b _ hb; rw [Linear.smul_comp, hir, if_neg hb, smul_zero]
    · simp

end LinPresheaf

end CategoryTheory
