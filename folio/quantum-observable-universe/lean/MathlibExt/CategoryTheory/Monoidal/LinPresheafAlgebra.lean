import MathlibExt.CategoryTheory.Monoidal.PresheafAlgebra
import MathlibExt.CategoryTheory.Monoidal.OrderTwoAlgebra
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.CategoryTheory.Monoidal.Linear

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Commutative and separable algebras from linear presheaves with a product

* `LinPresheafAlgebra K C`: a presheaf of `K`-modules with a bilinear, natural, associative and
  unital product;
* `Com x y`: the elements `x` and `y` commute up to the braiding;
* `isCommMonObj`: if `A` represents `F` and the restrictions of the universal element to the
  summands of `A` commute with each other, then `A` is commutative;
* `separable`: if every summand is self-dual with scalar endomorphisms, the square of every
  restriction reaches the unit, and the sum of the loop values is a unit, then `A` is separable.

-- Ref: [kirillov-ostrik2002] https://arxiv.org/abs/math/0101219, §3
-/

set_option autoImplicit false

universe w

namespace CategoryTheory

open MonoidalCategory Limits

/-- A presheaf of `K`-modules with a bilinear, natural, associative and unital product. -/
structure LinPresheafAlgebra (K : Type*) [CommRing K] (C : Type*) [Category C] [Preadditive C]
    [Linear K C] [MonoidalCategory C] extends LinPresheaf.{w} K C where
  /-- the product -/
  mul : ∀ {X Y : C}, obj X →ₗ[K] obj Y →ₗ[K] obj (X ⊗ Y)
  /-- the unit -/
  one : obj (𝟙_ C)
  res_mul : ∀ {X X' Y Y' : C} (f : X ⟶ X') (g : Y ⟶ Y') (x : obj X') (y : obj Y'),
    res (f ⊗ₘ g) (mul x y) = mul (res f x) (res g y)
  assoc : ∀ {X Y Z : C} (x : obj X) (y : obj Y) (z : obj Z),
    res (α_ X Y Z).hom (mul x (mul y z)) = mul (mul x y) z
  one_mul : ∀ {X : C} (x : obj X), res (λ_ X).hom x = mul one x
  mul_one : ∀ {X : C} (x : obj X), res (ρ_ X).hom x = mul x one

namespace LinPresheafAlgebra

variable {K : Type*} [CommRing K] {C : Type*} [Category C] [Preadditive C]
  [Linear K C] [MonoidalCategory C] (F : LinPresheafAlgebra.{w} K C)

/-- The underlying presheaf with a product. -/
def toAlg : PresheafAlgebra.{w} C where
  obj := F.obj
  res f := F.res f
  res_id := F.res_id
  res_comp := F.res_comp
  mul x y := F.mul x y
  one := F.one
  res_mul := F.res_mul
  assoc := F.assoc
  one_mul := F.one_mul
  mul_one := F.mul_one

/-- Two elements are equal when their restrictions along a dominating family are equal. -/
theorem ext_of_dominated {J : Type*} [Fintype J] {X : C} {W : J → C} (i : ∀ j, W j ⟶ X)
    (r : ∀ j, X ⟶ W j) (h : ∑ j, r j ≫ i j = 𝟙 X) {x y : F.obj X}
    (hxy : ∀ j, F.res (i j) x = F.res (i j) y) : x = y := by
  rw [← F.res_id x, ← F.res_id y, ← h, F.res_sum, F.res_sum]
  exact Finset.sum_congr rfl fun j _ => by rw [F.res_comp, F.res_comp, hxy]

section Braided

variable [BraidedCategory C]

/-- `x` and `y` commute up to the braiding. -/
def Com {X Y : C} (x : F.obj X) (y : F.obj Y) : Prop := F.res (β_ X Y).hom (F.mul y x) = F.mul x y

variable {F}

theorem Com.res {X Y X' Y' : C} {x : F.obj X} {y : F.obj Y} (h : F.Com x y) (f : X' ⟶ X)
    (g : Y' ⟶ Y) : F.Com (F.res f x) (F.res g y) := by
  unfold Com at h ⊢
  rw [← F.res_mul, ← F.res_mul, ← h, ← F.res_comp, ← F.res_comp,
    BraidedCategory.braiding_naturality]

theorem com_one {X : C} (x : F.obj X) : F.Com x F.one := by
  unfold Com
  rw [← F.one_mul, ← F.mul_one, ← F.res_comp, braiding_leftUnitor]

theorem one_com {X : C} (x : F.obj X) : F.Com F.one x := by
  unfold Com
  rw [← F.one_mul, ← F.mul_one, ← F.res_comp, braiding_rightUnitor]

theorem Com.smul_left {X Y : C} {x : F.obj X} {y : F.obj Y} (h : F.Com x y) (c : K) :
    F.Com (c • x) y := by
  unfold Com at h ⊢
  simp only [map_smul, LinearMap.smul_apply, h]

theorem Com.smul_right {X Y : C} {x : F.obj X} {y : F.obj Y} (h : F.Com x y) (c : K) :
    F.Com x (c • y) := by
  unfold Com at h ⊢
  simp only [map_smul, LinearMap.smul_apply, h]

variable [MonoidalPreadditive C]

/-- **Commutativity from the summands.** -/
theorem isCommMonObj {A : C} (R : F.toAlg.Rep A) {J : Type*} [Fintype J] {W : J → C}
    (i : ∀ j, W j ⟶ A) (r : ∀ j, A ⟶ W j) (hs : ∑ j, r j ≫ i j = 𝟙 A)
    (hc : ∀ j k, F.Com (F.res (i j) R.u) (F.res (i k) R.u)) :
    letI := R.monObj
    IsCommMonObj A := by
  letI := R.monObj
  have hs2 : ∑ p : J × J, (r p.1 ⊗ₘ r p.2) ≫ (i p.1 ⊗ₘ i p.2) = 𝟙 (A ⊗ A) := by
    simp_rw [tensorHom_comp_tensorHom]
    rw [Fintype.sum_prod_type]
    simp_rw [← tensor_sum, ← sum_tensor, hs]
    simp
  refine ⟨R.comp_mul_of ?_⟩
  refine F.ext_of_dominated (W := fun p : J × J => W p.1 ⊗ W p.2) (fun p => i p.1 ⊗ₘ i p.2)
    (fun p => r p.1 ⊗ₘ r p.2) hs2 fun p => ?_
  show F.res _ (F.res _ (F.mul R.u R.u)) = F.res _ (F.mul R.u R.u)
  rw [← F.res_comp, BraidedCategory.braiding_naturality, F.res_comp, F.res_mul, F.res_mul]
  exact hc p.1 p.2

/-! ### Commuting up to a scalar -/

omit [MonoidalPreadditive C] in
/-- `x` and `y` commute up to the braiding and the scalar `s`. -/
def ComS (F : LinPresheafAlgebra.{w} K C) {X Y : C} (s : K) (x : F.obj X) (y : F.obj Y) : Prop :=
  F.res (β_ X Y).hom (F.mul y x) = s • F.mul x y

omit [MonoidalPreadditive C] in
theorem ComS.com {X Y : C} {x : F.obj X} {y : F.obj Y} (h : F.ComS 1 x y) : F.Com x y := by
  unfold ComS at h; rw [one_smul] at h; exact h

omit [MonoidalPreadditive C] in
theorem Com.comS {X Y : C} {x : F.obj X} {y : F.obj Y} (h : F.Com x y) : F.ComS 1 x y := by
  unfold ComS; rw [one_smul]; exact h

omit [MonoidalPreadditive C] in
theorem ComS.smul {X Y : C} {s : K} {x : F.obj X} {y : F.obj Y} (h : F.ComS s x y) (c : K) :
    F.ComS s x (c • y) := by
  unfold ComS at h ⊢
  simp only [map_smul, LinearMap.smul_apply, h, smul_comm c s]

omit [MonoidalPreadditive C] in
theorem ComS.res_right {X Y Y' : C} {s : K} {x : F.obj X} {y : F.obj Y} (h : F.ComS s x y)
    (g : Y' ⟶ Y) : F.ComS s x (F.res g y) := by
  unfold ComS at h ⊢
  have h1 : F.mul x (F.res g y) = F.res (𝟙 X ⊗ₘ g) (F.mul x y) := by rw [F.res_mul, F.res_id]
  have h2 : F.mul (F.res g y) x = F.res (g ⊗ₘ 𝟙 X) (F.mul y x) := by rw [F.res_mul, F.res_id]
  rw [h1, h2, ← map_smul, ← h, ← F.res_comp, ← F.res_comp, BraidedCategory.braiding_naturality]

omit [MonoidalPreadditive C] in
/-- An element that commutes with `y` up to `s` and with `z` up to `t` commutes with the product
`y z` up to `s t`. -/
theorem ComS.mul {X Y Z : C} {s t : K} {x : F.obj X} {y : F.obj Y} {z : F.obj Z}
    (h : F.ComS s x y) (h' : F.ComS t x z) : F.ComS (s * t) x (F.mul y z) := by
  have ha : ∀ {P Q R : C} (p : F.obj P) (q : F.obj Q) (r : F.obj R),
      F.mul p (F.mul q r) = F.res (α_ P Q R).inv (F.mul (F.mul p q) r) := fun p q r => by
    rw [← F.assoc, ← F.res_comp, Iso.inv_hom_id, F.res_id]
  have hl : ∀ {P Q R : C} (p : F.obj P) (f : R ⟶ Q) (q : F.obj Q),
      F.res (P ◁ f) (F.mul p q) = F.mul p (F.res f q) := fun p f q => by
    rw [← id_tensorHom, F.res_mul, F.res_id]
  have hr : ∀ {P Q R : C} (p : F.obj P) (f : R ⟶ Q) (q : F.obj Q),
      F.res (f ▷ P) (F.mul q p) = F.mul (F.res f q) p := fun p f q => by
    rw [← tensorHom_id, F.res_mul, F.res_id]
  unfold ComS at h h' ⊢
  rw [BraidedCategory.braiding_tensor_right_hom]
  simp only [F.res_comp]
  rw [← ha, hl, h', map_smul, ha y x z]
  simp only [map_smul]
  rw [← F.res_comp (α_ Y X Z).hom, Iso.hom_inv_id, F.res_id, hr, h, map_smul, LinearMap.smul_apply,
    map_smul, ← ha, smul_smul, mul_comm t s]

end Braided

/-! ### An invertible element and a self-dual one -/

section Exchange

/-- An element that pairs with itself to the unit can be cancelled from a product. -/
theorem exists_cancel {Z : C} {c : F.obj Z} {κ : 𝟙_ C ⟶ Z ⊗ Z}
    (hκ : F.res κ (F.mul c c) = F.one) (X : C) :
    ∃ Φ : F.obj (Z ⊗ X) →ₗ[K] F.obj X, ∀ x, Φ (F.mul c x) = x := by
  refine ⟨(F.res ((λ_ X).inv ≫ κ ▷ X ≫ (α_ Z Z X).hom)).comp (F.mul c), fun x => ?_⟩
  rw [LinearMap.comp_apply, F.res_comp, F.res_comp, F.assoc, ← tensorHom_id, F.res_mul, hκ,
    F.res_id, ← F.one_mul, ← F.res_comp, Iso.inv_hom_id, F.res_id]

/-- **A product that generates.** Let `c` pair with itself to the unit and let `a` generate the
elements over `Y`. If `X ⊗ Y ≅ Z` and the elements over `Z` are free of rank one, then `c a`
generates the elements over `X ⊗ Y`. -/
theorem mul_generates {X Y Z : C}
    {c : F.obj X} {κ : 𝟙_ C ⟶ X ⊗ X} (hκ : F.res κ (F.mul c c) = F.one) (g : Z ≅ X ⊗ Y)
    (eY : F.obj Y ≃ₗ[K] K) (eZ : F.obj Z ≃ₗ[K] K) (y : F.obj (X ⊗ Y)) :
    ∃ s : K, y = s • F.mul c (eY.symm 1) := by
  obtain ⟨Φ, hΦ⟩ := F.exists_cancel hκ Y
  let ψ : F.obj (X ⊗ Y) →ₗ[K] K := eZ.toLinearMap.comp (F.res g.hom)
  have hψ : Function.Injective ψ := fun x y h => by
    have h1 := eZ.injective h
    rw [← F.res_id x, ← F.res_id y, ← g.inv_hom_id, F.res_comp, F.res_comp, h1]
  have h1 : ψ (F.mul c (eY.symm 1)) • y = ψ y • F.mul c (eY.symm 1) := hψ (by
    rw [map_smul, map_smul, smul_eq_mul, smul_eq_mul, mul_comm])
  have h2 := congrArg (fun z => eY (Φ z)) h1
  simp only [map_smul, hΦ, LinearEquiv.apply_symm_apply, smul_eq_mul, _root_.mul_one] at h2
  refine ⟨eY (Φ y), hψ ?_⟩
  rw [map_smul, smul_eq_mul, ← h2, mul_comm]

/-- If the square of `a`, over a self-dual `W` with loop value `D`, is a multiple of the cap up to
the factor `r`, then `(D - 1) r` annihilates `a`. -/
theorem loop_smul {W : C} [ExactPairing W W] {a : F.obj W} {D r l : K}
    (hl : F.res (η_ W W) (F.mul a a) = l • F.one)
    (h : (D * r) • F.mul a a = (r * l) • F.res (ε_ W W) F.one) :
    ((D - 1) * r * l) • a = 0 := by
  have h1 : F.res ((λ_ W).inv ≫ η_ W W ▷ W) (F.mul (F.mul a a) a) = l • a := by
    rw [F.res_comp, ← tensorHom_id, F.res_mul, hl, F.res_id, map_smul, LinearMap.smul_apply,
      map_smul, ← F.one_mul, ← F.res_comp, Iso.inv_hom_id, F.res_id]
  have h2 : (D * r) • F.res ((λ_ W).inv ≫ η_ W W ▷ W) (F.mul (F.mul a a) a) = (r * l) • a := by
    rw [← F.assoc, ← map_smul, ← map_smul, ← map_smul, h, map_smul, map_smul, map_smul]
    congr 1
    have h3 : F.mul a (F.res (ε_ W W) F.one) = F.res (W ◁ ε_ W W ≫ (ρ_ W).hom) a := by
      rw [F.res_comp, F.mul_one, ← id_tensorHom, F.res_mul, F.res_id]
    rw [h3, ← F.res_comp, ← F.res_comp]
    conv_rhs => rw [← F.res_id a]
    congr 1
    simp only [Category.assoc]
    rw [ExactPairing.evaluation_coevaluation_assoc]
    simp
  rw [h1, smul_smul] at h2
  rw [show (D - 1) * r * l = D * r * l - r * l by ring, sub_smul, h2, sub_self]

end Exchange

/-! ### Separability -/

section Frobenius

variable {K : Type*} [CommRing K] {C : Type*} [Category C] [Preadditive C] [Linear K C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear K C]

open MonObj SeparableAlgebra in
/-- **An invariant pairing gives a separable algebra.** Let `l : A ⟶ 1` be a functional such that
`μ ≫ l` is the evaluation of an exact pairing of `A` with itself, with coevaluation `e`. If
`c • (e ≫ μ)` is the unit of `A` for a scalar `c`, then `A` is separable. -/
theorem separable_of_pairing {A : C} [MonObj A] (l : A ⟶ 𝟙_ C) (e : 𝟙_ C ⟶ A ⊗ A)
    (h1 : A ◁ e ⊗≫ (μ[A] ≫ l) ▷ A = ⊗𝟙.hom) (h2 : e ▷ A ⊗≫ A ◁ (μ[A] ≫ l) = ⊗𝟙.hom)
    (c : K) (hc : c • (e ≫ μ[A]) = η[A]) : Separable A := by
  have key : (ρ_ A).inv ≫ A ◁ e ≫ (α_ A A A).inv ≫ μ[A] ▷ A =
      (λ_ A).inv ≫ e ▷ A ≫ (α_ A A A).hom ≫ A ◁ μ[A] := by
    calc _ = 𝟙 _ ⊗≫ A ◁ e ⊗≫ μ[A] ▷ A ⊗≫ 𝟙 _ := by monoidal
      _ = 𝟙 _ ⊗≫ A ◁ e ⊗≫ μ[A] ▷ A ⊗≫ (e ▷ A ⊗≫ A ◁ (μ[A] ≫ l)) ▷ A ⊗≫ 𝟙 _ := by
          rw [h2]; monoidal
      _ = 𝟙 _ ⊗≫ (𝟙_ C ◁ ((ρ_ A).inv ≫ A ◁ e ⊗≫ μ[A] ▷ A) ≫ e ▷ (A ⊗ A)) ⊗≫
          A ◁ (μ[A] ≫ l) ▷ A ⊗≫ 𝟙 _ := by monoidal
      _ = 𝟙 _ ⊗≫ e ▷ A ⊗≫ A ◁ A ◁ A ◁ e ⊗≫ A ◁ (A ◁ μ[A] ≫ μ[A]) ▷ A ⊗≫ A ◁ l ▷ A ⊗≫
          𝟙 _ := by rw [whisker_exchange]; monoidal
      _ = 𝟙 _ ⊗≫ e ▷ A ⊗≫ A ◁ ((A ⊗ A) ◁ e ≫ μ[A] ▷ (A ⊗ A)) ⊗≫ A ◁ (μ[A] ≫ l) ▷ A ⊗≫
          𝟙 _ := by
          have h3 : A ◁ μ[A] ≫ μ[A] = (α_ A A A).inv ≫ μ[A] ▷ A ≫ μ[A] := by
            rw [MonObj.mul_assoc, Iso.inv_hom_id_assoc]
          rw [h3]; monoidal
      _ = 𝟙 _ ⊗≫ e ▷ A ⊗≫ A ◁ μ[A] ⊗≫ A ◁ (A ◁ e ⊗≫ (μ[A] ≫ l) ▷ A) ⊗≫ 𝟙 _ := by
          rw [whisker_exchange]; monoidal
      _ = _ := by rw [h1]; monoidal
  refine separable_of_central (c • e) (by rw [Linear.smul_comp, hc]) ?_
  simp only [MonoidalLinear.whiskerLeft_smul, MonoidalLinear.smul_whiskerRight, Linear.smul_comp,
    Linear.comp_smul]
  rw [key]

/-- Over a self-dual object with scalar endomorphisms, every cup is a multiple of the cup. -/
theorem exists_smul_coev {W : C} [ExactPairing W W] (h : ∀ g : W ⟶ W, ∃ a : K, g = a • 𝟙 W)
    (f : 𝟙_ C ⟶ W ⊗ W) : ∃ a : K, f = a • η_ W W := by
  obtain ⟨a, ha⟩ := h (𝟙 _ ⊗≫ W ◁ f ⊗≫ ε_ W W ▷ W ⊗≫ 𝟙 _)
  refine ⟨a, ?_⟩
  calc f = f ⊗≫ (η_ W W ▷ W ⊗≫ W ◁ ε_ W W) ▷ W ⊗≫ 𝟙 _ := by
        rw [ExactPairing.evaluation_coevaluation'']; monoidal
    _ = 𝟙 _ ⊗≫ (𝟙_ C ◁ f ≫ η_ W W ▷ (W ⊗ W)) ⊗≫ W ◁ ε_ W W ▷ W ⊗≫ 𝟙 _ := by monoidal
    _ = η_ W W ≫ W ◁ (𝟙 _ ⊗≫ W ◁ f ⊗≫ ε_ W W ▷ W ⊗≫ 𝟙 _) := by
        rw [whisker_exchange]; monoidal
    _ = _ := by rw [ha]; simp

/-- Over a self-dual object with scalar endomorphisms, every cap is a multiple of the cap. -/
theorem exists_smul_ev {W : C} [ExactPairing W W] (h : ∀ g : W ⟶ W, ∃ a : K, g = a • 𝟙 W)
    (f : W ⊗ W ⟶ 𝟙_ C) : ∃ a : K, f = a • ε_ W W := by
  obtain ⟨a, ha⟩ := h (𝟙 _ ⊗≫ η_ W W ▷ W ⊗≫ W ◁ f ⊗≫ 𝟙 _)
  refine ⟨a, ?_⟩
  calc f = 𝟙 _ ⊗≫ (W ◁ η_ W W ⊗≫ ε_ W W ▷ W) ▷ W ⊗≫ f := by
        rw [ExactPairing.coevaluation_evaluation'']; monoidal
    _ = 𝟙 _ ⊗≫ W ◁ η_ W W ▷ W ⊗≫ (ε_ W W ▷ (W ⊗ W) ≫ 𝟙_ C ◁ f) ⊗≫ 𝟙 _ := by monoidal
    _ = W ◁ (𝟙 _ ⊗≫ η_ W W ▷ W ⊗≫ W ◁ f ⊗≫ 𝟙 _) ≫ ε_ W W := by
        rw [← whisker_exchange]; monoidal
    _ = _ := by rw [ha]; simp

open MonObj SeparableAlgebra in
/-- **Separability from the summands.** Let `A` be a direct sum of self-dual objects `W j` with
scalar endomorphisms, with no pairings between different summands. If the square of every summand
reaches the unit, and the sum of the loop values `b j` of the summands is a unit, then `A` is
separable. -/
theorem separable_of_summands {A : C} [MonObj A] {J : Type*} [Fintype J] [DecidableEq J]
    {W : J → C} [∀ j, ExactPairing (W j) (W j)] (i : ∀ j, W j ⟶ A) (r : ∀ j, A ⟶ W j)
    (hs : ∑ j, r j ≫ i j = 𝟙 A) (hend : ∀ j, ∀ g : W j ⟶ W j, ∃ a : K, g = a • 𝟙 (W j))
    (horth : ∀ j k, j ≠ k → ∀ f : W j ⊗ W k ⟶ 𝟙_ C, f = 0)
    (hinj : ∀ a b : K, a • 𝟙 (𝟙_ C) = b • 𝟙 (𝟙_ C) → a = b) (l : A ⟶ 𝟙_ C) (hl : η[A] ≫ l = 𝟙 _)
    (c : ∀ j, 𝟙_ C ⟶ W j ⊗ W j) (hc : ∀ j, c j ≫ (i j ⊗ₘ i j) ≫ μ[A] = η[A]) (b : J → K)
    (hb : ∀ j, η_ (W j) (W j) ≫ ε_ (W j) (W j) = b j • 𝟙 (𝟙_ C)) {d : K} (hd : d * ∑ j, b j = 1) :
    Separable A := by
  choose x hx using fun j => exists_smul_coev (hend j) (c j)
  choose y hy using fun j => exists_smul_ev (hend j) ((i j ⊗ₘ i j) ≫ μ[A] ≫ l)
  have hxy : ∀ j, b j * x j * y j = 1 := fun j => hinj _ _ (by
    have h1 : c j ≫ (i j ⊗ₘ i j) ≫ μ[A] ≫ l = 𝟙 _ := by
      rw [← hl, ← hc j]; simp only [Category.assoc]
    rw [hy, hx, Linear.smul_comp, Linear.comp_smul, hb, smul_smul, smul_smul] at h1
    rw [one_smul, ← h1]
    congr 1; ring)
  have hκ : ∀ j k, j ≠ k → (i j ⊗ₘ i k) ≫ μ[A] ≫ l = 0 := fun j k h => horth j k h _
  let e : 𝟙_ C ⟶ A ⊗ A := ∑ j, b j • (c j ≫ (i j ⊗ₘ i j))
  have hl' : ∀ {Y : C} (f g : A ⟶ Y), (∀ j, i j ≫ f = i j ≫ g) → f = g := fun f g h => by
    rw [← Category.id_comp f, ← Category.id_comp g, ← hs, Preadditive.sum_comp,
      Preadditive.sum_comp]
    exact Finset.sum_congr rfl fun j _ => by rw [Category.assoc, Category.assoc, h]
  refine separable_of_pairing (K := K) l e ?_ ?_ d ?_
  · refine (cancel_epi (ρ_ A).inv).1 ((cancel_mono (λ_ A).hom).1 (hl' _ _ fun k => ?_))
    calc _ = 𝟙 (W k) ⊗≫ (i k ▷ 𝟙_ C ≫ A ◁ e) ⊗≫ (μ[A] ≫ l) ▷ A ⊗≫ 𝟙 A := by monoidal
      _ = ∑ j, b j • (𝟙 (W k) ⊗≫ W k ◁ c j ⊗≫ ((i k ⊗ₘ i j) ≫ μ[A] ≫ l) ▷ W j ⊗≫ i j) := by
          rw [← whisker_exchange]
          simp only [e, monoidalComp, whiskerLeft_sum, Preadditive.sum_comp, Preadditive.comp_sum,
            MonoidalLinear.whiskerLeft_smul, Linear.smul_comp, Linear.comp_smul]
          refine Finset.sum_congr rfl fun j _ => ?_
          congr 1
          calc _ = 𝟙 (W k) ⊗≫ W k ◁ c j ⊗≫ ((W k ⊗ W j) ◁ i j ≫
                ((i k ⊗ₘ i j) ≫ μ[A] ≫ l) ▷ A) ⊗≫ 𝟙 _ := by
                rw [tensorHom_def', tensorHom_def']; monoidal
            _ = _ := by rw [whisker_exchange]; monoidal
      _ = b k • (𝟙 (W k) ⊗≫ W k ◁ c k ⊗≫ ((i k ⊗ₘ i k) ≫ μ[A] ≫ l) ▷ W k ⊗≫ i k) := by
          refine Finset.sum_eq_single k (fun j _ hj => ?_) (by simp)
          rw [hκ k j (Ne.symm hj)]
          simp [monoidalComp]
      _ = (b k * x k * y k) •
            (𝟙 (W k) ⊗≫ (W k ◁ η_ (W k) (W k) ⊗≫ ε_ (W k) (W k) ▷ W k) ⊗≫ i k) := by
          rw [hy, hx]
          simp only [monoidalComp, MonoidalLinear.whiskerLeft_smul,
            MonoidalLinear.smul_whiskerRight, Linear.smul_comp, Linear.comp_smul, smul_smul,
            Category.assoc]
          congr 1; ring
      _ = _ := by
          rw [hxy, one_smul, ExactPairing.coevaluation_evaluation'']; monoidal
  · refine (cancel_epi (λ_ A).inv).1 ((cancel_mono (ρ_ A).hom).1 (hl' _ _ fun k => ?_))
    calc _ = 𝟙 (W k) ⊗≫ (𝟙_ C ◁ i k ≫ e ▷ A) ⊗≫ A ◁ (μ[A] ≫ l) ⊗≫ 𝟙 A := by monoidal
      _ = ∑ j, b j • (𝟙 (W k) ⊗≫ c j ▷ W k ⊗≫ W j ◁ ((i j ⊗ₘ i k) ≫ μ[A] ≫ l) ⊗≫ i j) := by
          rw [whisker_exchange]
          simp only [e, monoidalComp, sum_whiskerRight, Preadditive.sum_comp, Preadditive.comp_sum,
            MonoidalLinear.smul_whiskerRight, Linear.smul_comp, Linear.comp_smul]
          refine Finset.sum_congr rfl fun j _ => ?_
          congr 1
          calc _ = 𝟙 (W k) ⊗≫ c j ▷ W k ⊗≫ (i j ▷ (W j ⊗ W k) ≫
                A ◁ ((i j ⊗ₘ i k) ≫ μ[A] ≫ l)) ⊗≫ 𝟙 _ := by
                rw [tensorHom_def, tensorHom_def]; monoidal
            _ = _ := by rw [← whisker_exchange]; monoidal
      _ = b k • (𝟙 (W k) ⊗≫ c k ▷ W k ⊗≫ W k ◁ ((i k ⊗ₘ i k) ≫ μ[A] ≫ l) ⊗≫ i k) := by
          refine Finset.sum_eq_single k (fun j _ hj => ?_) (by simp)
          rw [hκ j k hj]
          simp [monoidalComp]
      _ = (b k * x k * y k) •
            (𝟙 (W k) ⊗≫ (η_ (W k) (W k) ▷ W k ⊗≫ W k ◁ ε_ (W k) (W k)) ⊗≫ i k) := by
          rw [hy, hx]
          simp only [monoidalComp, MonoidalLinear.whiskerLeft_smul,
            MonoidalLinear.smul_whiskerRight, Linear.smul_comp, Linear.comp_smul, smul_smul,
            Category.assoc]
          congr 1; ring
      _ = _ := by
          rw [hxy, one_smul, ExactPairing.evaluation_coevaluation'']; monoidal
  · have : e ≫ μ[A] = (∑ j, b j) • η[A] := by
      simp only [e, Preadditive.sum_comp, Linear.smul_comp, Category.assoc, hc, Finset.sum_smul]
    rw [this, smul_smul, hd, one_smul]

end Frobenius

/-! ### Separability of a representing object -/

/-- If the elements over the unit object are free of rank one, then `1` generates them. -/
theorem exists_smul_one (e : F.obj (𝟙_ C) ≃ₗ[K] K) (x : F.obj (𝟙_ C)) : ∃ a : K, x = a • F.one := by
  let g := e.symm 1
  have hg : ∀ x, x = e x • g := fun x => e.injective (by simp [g])
  have h1 : F.res (λ_ (𝟙_ C)).inv (F.mul F.one g) = g := by
    rw [← F.one_mul, ← F.res_comp, Iso.inv_hom_id, F.res_id]
  have h2 : (e F.one * e (F.res (λ_ (𝟙_ C)).inv (F.mul g g))) • g = g := by
    rw [mul_smul, ← hg]
    conv_rhs => rw [← h1, hg F.one]
    rw [map_smul, LinearMap.smul_apply, map_smul]
  have h3 : e F.one * e (F.res (λ_ (𝟙_ C)).inv (F.mul g g)) = 1 := by
    simpa [g] using congrArg e h2
  refine ⟨e x * e (F.res (λ_ (𝟙_ C)).inv (F.mul g g)), ?_⟩
  rw [hg F.one, smul_smul, mul_assoc, mul_comm _ (e F.one), h3, _root_.mul_one, ← hg]

variable [MonoidalPreadditive C] [MonoidalLinear K C]

open MonObj SeparableAlgebra in
/-- **Separability of a representing object.** Let `A` represent `F` and be the direct sum of
self-dual objects `W j` with scalar endomorphisms and no pairings between different summands, one of
them the unit object. Suppose that the universal element of every summand pairs with itself to the
unit, and that the sum of the loop values `b j` is a unit. Then `A` is separable. -/
theorem separable {A : C} (R : F.toAlg.Rep A) {J : Type*} [Fintype J] [DecidableEq J]
    {W : J → C} [∀ j, ExactPairing (W j) (W j)] (i : ∀ j, W j ⟶ A) (r : ∀ j, A ⟶ W j)
    (hir : ∀ j, i j ≫ r j = 𝟙 _) (hs : ∑ j, r j ≫ i j = 𝟙 A)
    (hend : ∀ j, ∀ g : W j ⟶ W j, ∃ a : K, g = a • 𝟙 (W j))
    (horth : ∀ j k, j ≠ k → ∀ f : W j ⊗ W k ⟶ 𝟙_ C, f = 0)
    (hinj : ∀ a b : K, a • 𝟙 (𝟙_ C) = b • 𝟙 (𝟙_ C) → a = b) (o : J) (e₀ : 𝟙_ C ≅ W o)
    (e : F.obj (𝟙_ C) ≃ₗ[K] K)
    (hc : ∀ j, ∃ c : 𝟙_ C ⟶ W j ⊗ W j,
      F.res c (F.mul (F.res (i j) R.u) (F.res (i j) R.u)) = F.one) (b : J → K)
    (hb : ∀ j, η_ (W j) (W j) ≫ ε_ (W j) (W j) = b j • 𝟙 (𝟙_ C)) {d : K} (hd : d * ∑ j, b j = 1) :
    letI := R.monObj
    Separable A := by
  letI := R.monObj
  choose c hc using hc
  have hη : F.res η[A] R.u = F.one := R.res_lift F.one
  obtain ⟨a, ha⟩ := F.exists_smul_one e (F.res (e₀.hom ≫ i o) R.u)
  have h1 : e₀.hom ≫ i o = a • η[A] := R.hom_ext (by
    show F.res _ _ = F.res _ _
    rw [ha, F.res_smul, hη])
  have h2 : η[A] ≫ (a • (r o ≫ e₀.inv)) = 𝟙 _ := by
    rw [Linear.comp_smul, ← Linear.smul_comp, ← h1, Category.assoc, reassoc_of% hir o,
      Iso.hom_inv_id]
  refine separable_of_summands (K := K) i r hs hend horth hinj _ h2 c (fun j => ?_) b hb hd
  refine R.hom_ext ?_
  show F.res _ _ = F.res _ _
  rw [hη, F.res_comp, F.res_comp, ← hc j]
  congr 1
  exact (congrArg _ (R.res_lift (F.mul R.u R.u))).trans (F.res_mul _ _ _ _)

end LinPresheafAlgebra

end CategoryTheory
