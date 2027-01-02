import MathlibExt.CategoryTheory.Monoidal.LinPresheafAlgebra
import MathlibExt.CategoryTheory.Monoidal.SeparableAlgebra

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Modules over an algebra that represents a presheaf

A `LinPresheafCat K C V` is a category with objects `V` whose morphisms `u ⟶ v` over an object `X`
of `C` form a `K`-module `obj u v X`, natural in `X`, with a composition
`obj u x X × obj x v Y → obj u v (X ⊗ Y)`. The endomorphisms of `v` form a presheaf algebra
`alg v`, and `obj v c` is a presheaf of left modules over it.

* `modOf`: if `A` represents `obj v v` and `M` represents `obj v c`, then `M` is an `A`-module;
* `exists_rep`: `obj v c` is representable when `c` is connected to `v` and idempotents split;
* `exists_smul_id`, `hom_eq_zero`: a module morphism between `modOf c` and `modOf d` is composition
  with an element of `obj c d (𝟙_ C)`;
* `sum_toMod_ofMod`, `dominated`: if every element over a tensor product is a sum of composites,
  then every module over a separable `A` is a direct summand of a sum of the modules `modOf c`.

-- Ref: [kirillov-ostrik2002] https://arxiv.org/abs/math/0101219, §4
-- Ref: [ostrik2003] https://arxiv.org/abs/math/0111139, §3
-/

set_option autoImplicit false

universe w

namespace CategoryTheory

open MonoidalCategory

/-- A category with objects `V` whose morphisms form linear presheaves on `C`. -/
structure LinPresheafCat (K : Type*) [CommRing K] (C : Type*) [Category C] [Preadditive C]
    [Linear K C] [MonoidalCategory C] (V : Type*) where
  /-- the morphisms from `u` to `v` -/
  hom : V → V → LinPresheaf.{w} K C
  /-- the composition -/
  mul : ∀ {u x v : V} {X Y : C},
    (hom u x).obj X →ₗ[K] (hom x v).obj Y →ₗ[K] (hom u v).obj (X ⊗ Y)
  /-- the identity -/
  one : ∀ v : V, (hom v v).obj (𝟙_ C)
  res_mul : ∀ {u x v : V} {X X' Y Y' : C} (f : X ⟶ X') (g : Y ⟶ Y') (a : (hom u x).obj X')
    (b : (hom x v).obj Y'), (hom u v).res (f ⊗ₘ g) (mul a b) =
      mul ((hom u x).res f a) ((hom x v).res g b)
  assoc : ∀ {u x y v : V} {X Y Z : C} (a : (hom u x).obj X) (b : (hom x y).obj Y)
    (c : (hom y v).obj Z), (hom u v).res (α_ X Y Z).hom (mul a (mul b c)) = mul (mul a b) c
  one_mul : ∀ {u v : V} {X : C} (a : (hom u v).obj X),
    (hom u v).res (λ_ X).hom a = mul (one u) a
  mul_one : ∀ {u v : V} {X : C} (a : (hom u v).obj X),
    (hom u v).res (ρ_ X).hom a = mul a (one v)

namespace LinPresheafCat

variable {K : Type*} [CommRing K] {C : Type*} [Category C] [Preadditive C]
  [Linear K C] [MonoidalCategory C] {V : Type*} (F : LinPresheafCat.{w} K C V)

/-- The endomorphisms of `v`. -/
def alg (v : V) : LinPresheafAlgebra.{w} K C where
  toLinPresheaf := F.hom v v
  mul := F.mul
  one := F.one v
  res_mul := F.res_mul
  assoc := F.assoc
  one_mul := F.one_mul
  mul_one := F.mul_one

section Lemmas

variable {u x y v : V} {X X' Y Y' Z : C}

theorem res_whiskerRight (f : X ⟶ X') (a : (F.hom u x).obj X') (b : (F.hom x v).obj Y) :
    (F.hom u v).res (f ▷ Y) (F.mul a b) = F.mul ((F.hom u x).res f a) b := by
  rw [← tensorHom_id, F.res_mul, (F.hom x v).res_id]

theorem res_whiskerLeft (g : Y ⟶ Y') (a : (F.hom u x).obj X) (b : (F.hom x v).obj Y') :
    (F.hom u v).res (X ◁ g) (F.mul a b) = F.mul a ((F.hom x v).res g b) := by
  rw [← id_tensorHom, F.res_mul, (F.hom u x).res_id]

theorem mul_assoc' (a : (F.hom u x).obj X) (b : (F.hom x y).obj Y) (c : (F.hom y v).obj Z) :
    F.mul a (F.mul b c) = (F.hom u v).res (α_ X Y Z).inv (F.mul (F.mul a b) c) := by
  rw [← F.assoc, ← (F.hom u v).res_comp, Iso.inv_hom_id, (F.hom u v).res_id]

end Lemmas

/-! ### Representing objects -/

/-- `M` represents `obj u v` with the universal element `e`. -/
structure Rep (u v : V) (M : C) where
  /-- the universal element -/
  e : (F.hom u v).obj M
  bij : ∀ X : C, Function.Bijective fun f : X ⟶ M => (F.hom u v).res f e

namespace Rep

variable {F} {u v : V} {M : C} (R : F.Rep u v M)

/-- The morphism of an element. -/
noncomputable def lift {X : C} (x : (F.hom u v).obj X) : X ⟶ M := (R.bij X).2 x |>.choose

@[simp] theorem res_lift {X : C} (x : (F.hom u v).obj X) : (F.hom u v).res (R.lift x) R.e = x :=
  ((R.bij X).2 x).choose_spec

theorem hom_ext {X : C} {f g : X ⟶ M} (h : (F.hom u v).res f R.e = (F.hom u v).res g R.e) :
    f = g := (R.bij X).1 h

/-- An algebra that represents the endomorphisms, in this language. -/
def ofAlg {v : V} {A : C} (R : (F.alg v).toAlg.Rep A) : F.Rep v v A := ⟨R.u, R.bij⟩

end Rep

variable {F} {v : V} {A : C} (R : (F.alg v).toAlg.Rep A)

/-- The multiplication of `A` on the universal element. -/
theorem res_mul_u : (F.hom v v).res R.mul R.u = F.mul (u := v) (x := v) R.u R.u := R.res_mul_u

theorem res_one_u : (F.hom v v).res R.one R.u = F.one v := R.res_one_u

open SeparableAlgebra in
/-- **An object that represents `obj v c` is a module** over the algebra that represents
`obj v v`. -/
noncomputable def modOf {c : V} {M : C} (S : F.Rep v c M) :
    letI := R.monObj
    Mod C A :=
  letI := R.monObj
  ofAct M (S.lift (F.mul (x := v) R.u S.e))
    (S.hom_ext (by
      show (F.hom v c).res (R.one ▷ M ≫ _) _ = _
      rw [(F.hom v c).res_comp, S.res_lift, F.res_whiskerRight, res_one_u, F.one_mul]))
    (S.hom_ext (by
      show (F.hom v c).res (R.mul ▷ M ≫ _) _ = _
      rw [(F.hom v c).res_comp, S.res_lift, F.res_whiskerRight, res_mul_u,
        (F.hom v c).res_comp, (F.hom v c).res_comp, S.res_lift, F.res_whiskerLeft, S.res_lift,
        F.assoc]))

open SeparableAlgebra in
theorem act_modOf {c : V} {M : C} (S : F.Rep v c M) :
    letI := R.monObj
    act (modOf R S) = S.lift (F.mul (x := v) R.u S.e) := rfl

open SeparableAlgebra in
/-- The module of `v` itself is the regular module. -/
theorem modOf_ofAlg :
    letI := R.monObj
    modOf R (Rep.ofAlg R) = Mod.regular A := rfl

/-- A morphism that commutes with the actions of `A` commutes with composition on the left. -/
theorem res_act_hom {c d : V} {M N : C} (S : F.Rep v c M) (S' : F.Rep v d N) {f : M ⟶ N}
    (h : S.lift (F.mul (x := v) R.u S.e) ≫ f = A ◁ f ≫ S'.lift (F.mul (x := v) R.u S'.e))
    {X Y : C} (a : (F.hom v v).obj X) (b : (F.hom v c).obj Y) :
    (F.hom v d).res (S.lift (F.mul a b) ≫ f) S'.e =
      F.mul a ((F.hom v d).res (S.lift b ≫ f) S'.e) := by
  have h1 : S.lift (F.mul a b) = ((Rep.ofAlg R).lift a ⊗ₘ S.lift b) ≫
      S.lift (F.mul (x := v) R.u S.e) := S.hom_ext (by
    rw [(F.hom v c).res_comp, S.res_lift, S.res_lift, F.res_mul, S.res_lift]
    exact congrArg (fun z => F.mul z b) ((Rep.ofAlg R).res_lift a).symm)
  rw [h1, Category.assoc, h, (F.hom v d).res_comp, (F.hom v d).res_comp, S'.res_lift,
    F.res_whiskerLeft, F.res_mul, (F.hom v d).res_comp]
  exact congrArg (fun z => F.mul z _) ((Rep.ofAlg R).res_lift a)

/-- `c` is *connected* to `v` when the identity of `c` is the contraction of a composite
`c ⟶ v ⟶ c`. -/
def Conn (F : LinPresheafCat.{w} K C V) (v c : V) : Prop :=
  ∃ (X Y : C) (κ : 𝟙_ C ⟶ X ⊗ Y) (p : (F.hom c v).obj X) (r : (F.hom v c).obj Y),
    (F.hom c c).res κ (F.mul p r) = F.one c

/-- **Module morphisms are compositions with elements over the unit object.** -/
theorem exists_eq_comp {c d : V} (hc : F.Conn v c) {M N : C} (S : F.Rep v c M)
    (S' : F.Rep v d N) {f : M ⟶ N}
    (h : S.lift (F.mul (x := v) R.u S.e) ≫ f = A ◁ f ≫ S'.lift (F.mul (x := v) R.u S'.e)) :
    ∃ t : (F.hom c d).obj (𝟙_ C),
      (F.hom v d).res f S'.e = (F.hom v d).res (ρ_ M).inv (F.mul S.e t) := by
  obtain ⟨X, Y, κ, p, r, hκ⟩ := hc
  refine ⟨(F.hom c d).res κ (F.mul p ((F.hom v d).res (S.lift r ≫ f) S'.e)), ?_⟩
  have h1 : S.lift (F.mul (F.mul S.e p) r) = (α_ M X Y).hom ≫ S.lift (F.mul S.e (F.mul p r)) :=
    S.hom_ext (by rw [S.res_lift, (F.hom v c).res_comp, S.res_lift, F.assoc])
  have h2 : (ρ_ M).inv ≫ M ◁ κ ≫ S.lift (F.mul S.e (F.mul p r)) = 𝟙 M := S.hom_ext (by
    rw [(F.hom v c).res_comp, (F.hom v c).res_comp, S.res_lift, F.res_whiskerLeft, hκ,
      ← F.mul_one, ← (F.hom v c).res_comp, Iso.inv_hom_id])
  have h3 := res_act_hom R S S' h (F.mul S.e p) r
  rw [h1] at h3
  calc (F.hom v d).res f S'.e = (F.hom v d).res
        (((ρ_ M).inv ≫ M ◁ κ ≫ S.lift (F.mul S.e (F.mul p r))) ≫ f) S'.e := by
        rw [h2, Category.id_comp]
    _ = (F.hom v d).res ((ρ_ M).inv ≫ M ◁ κ ≫ (α_ M X Y).inv ≫
        ((α_ M X Y).hom ≫ S.lift (F.mul S.e (F.mul p r))) ≫ f) S'.e := by simp
    _ = _ := by
      rw [(F.hom v d).res_comp, (F.hom v d).res_comp, (F.hom v d).res_comp, h3, ← F.mul_assoc',
        F.res_whiskerLeft]

open SeparableAlgebra in
/-- There are no morphisms between the modules of `c` and `d` when there are no morphisms `c ⟶ d`
over the unit object. -/
theorem hom_eq_zero {c d : V} (hc : F.Conn v c) (hcd : ∀ t : (F.hom c d).obj (𝟙_ C), t = 0)
    {M N : C} (S : F.Rep v c M) (S' : F.Rep v d N) :
    letI := R.monObj
    ∀ f : modOf R S ⟶ modOf R S', f.hom = 0 := by
  letI := R.monObj
  intro f
  obtain ⟨t, ht⟩ := exists_eq_comp R hc S S' (act_hom f)
  refine S'.hom_ext (ht.trans ?_)
  rw [hcd t, map_zero, map_zero, (F.hom v d).res_zero]

open SeparableAlgebra in
/-- Every endomorphism of the module of `c` is a scalar when the endomorphisms of `c` over the unit
object are the multiples of the identity. -/
theorem exists_smul_id {c : V} (hc : F.Conn v c)
    (hcc : ∀ t : (F.hom c c).obj (𝟙_ C), ∃ a : K, t = a • F.one c) {M : C} (S : F.Rep v c M) :
    letI := R.monObj
    ∀ f : modOf R S ⟶ modOf R S, ∃ a : K, f.hom = a • 𝟙 M := by
  letI := R.monObj
  intro f
  obtain ⟨t, ht⟩ := exists_eq_comp R hc S S (act_hom f)
  obtain ⟨a, rfl⟩ := hcc t
  refine ⟨a, S.hom_ext (ht.trans ?_)⟩
  rw [map_smul, map_smul, ← F.mul_one, ← (F.hom v c).res_comp, Iso.inv_hom_id,
    (F.hom v c).res_smul]
  rfl

/-- **Every connected object has a representing module.** If `A` represents `obj v v`, the identity
of `c` is the contraction of a composite `c ⟶ v ⟶ c` over an object `X` with a dual, and
idempotents split, then `obj v c` is representable. -/
theorem exists_rep_of_dual [IsIdempotentComplete C] {A : C} (R : F.Rep v v A) {c : V} {X D : C}
    [ExactPairing X D] {p : (F.hom c v).obj X} {b : (F.hom v c).obj D}
    (h : (F.hom c c).res (η_ X D) (F.mul p b) = F.one c) : ∃ M : C, Nonempty (F.Rep v c M) := by
  let e : (F.hom v c).obj (A ⊗ D) := F.mul R.e b
  let σ : ∀ {Z : C}, (F.hom v c).obj Z → (Z ⟶ A ⊗ D) := fun {Z} y =>
    (ρ_ Z).inv ≫ Z ◁ η_ X D ≫ (α_ Z X D).inv ≫ R.lift (F.mul y p) ▷ D
  have h1 : ∀ {Z : C} (y : (F.hom v c).obj Z), (F.hom v c).res (σ y) e = y := fun {Z} y => by
    simp only [σ, e]
    rw [(F.hom v c).res_comp, (F.hom v c).res_comp, (F.hom v c).res_comp, F.res_whiskerRight,
      R.res_lift, ← F.mul_assoc', F.res_whiskerLeft, h, ← F.mul_one, ← (F.hom v c).res_comp,
      Iso.inv_hom_id, (F.hom v c).res_id]
  have h2 : ∀ {Z Z' : C} (f : Z ⟶ Z') (y : (F.hom v c).obj Z'),
      σ ((F.hom v c).res f y) = f ≫ σ y := fun {Z Z'} f y => by
    have h3 : R.lift (F.mul ((F.hom v c).res f y) p) = f ▷ X ≫ R.lift (F.mul y p) :=
      R.hom_ext (by rw [R.res_lift, (F.hom v v).res_comp, R.res_lift, F.res_whiskerRight])
    simp only [σ, h3]
    rw [rightUnitor_inv_naturality_assoc, ← whisker_exchange_assoc]
    simp
  have h4 : σ e ≫ σ e = σ e := by rw [← h2, h1]
  obtain ⟨M, i, q, hiq, hqi⟩ := IsIdempotentComplete.idempotents_split _ (σ e) h4
  refine ⟨M, ⟨⟨(F.hom v c).res i e, fun Z => ⟨fun f g hfg => ?_, fun y => ⟨σ y ≫ q, ?_⟩⟩⟩⟩⟩
  · have h5 : ∀ f : Z ⟶ M, σ ((F.hom v c).res f ((F.hom v c).res i e)) = f ≫ i := fun f => by
      rw [h2, h2, ← hqi, ← Category.assoc i, hiq, Category.id_comp]
    have h6 : f ≫ i = g ≫ i := by rw [← h5, ← h5]; exact congrArg _ hfg
    rw [← Category.comp_id f, ← Category.comp_id g, ← hiq, ← Category.assoc, h6, Category.assoc]
  · show (F.hom v c).res _ _ = y
    rw [← (F.hom v c).res_comp, Category.assoc, hqi, (F.hom v c).res_comp, h1, h1]

/-- The same for a connected object of a rigid category. -/
theorem exists_rep [IsIdempotentComplete C] [RightRigidCategory C] {A : C} (R : F.Rep v v A)
    {c : V} (hc : F.Conn v c) : ∃ M : C, Nonempty (F.Rep v c M) := by
  obtain ⟨X, Y, κ, p, r, h⟩ := hc
  let t : Xᘁ ⟶ Y := 𝟙 _ ⊗≫ Xᘁ ◁ κ ⊗≫ ε_ X Xᘁ ▷ Y ⊗≫ 𝟙 _
  have ht : η_ X Xᘁ ≫ X ◁ t = κ := by
    calc _ = 𝟙 _ ⊗≫ (η_ X Xᘁ ▷ 𝟙_ C ≫ (X ⊗ Xᘁ) ◁ κ) ⊗≫ X ◁ ε_ X Xᘁ ▷ Y ⊗≫ 𝟙 _ := by
          simp only [t]; monoidal
      _ = 𝟙 _ ⊗≫ κ ⊗≫ (η_ X Xᘁ ▷ X ⊗≫ X ◁ ε_ X Xᘁ) ▷ Y ⊗≫ 𝟙 _ := by
          rw [← whisker_exchange]; monoidal
      _ = _ := by rw [ExactPairing.evaluation_coevaluation'']; monoidal
  refine exists_rep_of_dual R (X := X) (D := Xᘁ) (p := p) (b := (F.hom v c).res t r) ?_
  rw [← F.res_whiskerLeft, ← (F.hom c c).res_comp, ht, h]

/-! ### Every module is a direct summand of a sum of the modules `modOf c` -/

/-- Every element over a tensor product is a sum of composites. -/
def Split (F : LinPresheafCat.{w} K C V) (u v : V) (X Y : C) : Prop :=
  ∀ z : (F.hom u v).obj (X ⊗ Y), ∃ (n : ℕ) (c : Fin n → V) (a : ∀ j, (F.hom u (c j)).obj X)
    (b : ∀ j, (F.hom (c j) v).obj Y), z = ∑ j, F.mul (a j) (b j)

variable [MonoidalPreadditive C] [MonoidalLinear K C]

section Free

variable {c : V} {M : C} (S : F.Rep v c M) {D X : C} [ExactPairing D X]

/-- The morphism `A ⊗ X ⟶ M` of an element over `X`. -/
noncomputable def toMod (a : (F.hom v c).obj X) : A ⊗ X ⟶ M := S.lift (F.mul (x := v) R.u a)

/-- The morphism `M ⟶ A ⊗ X` of an element over the dual of `X`. -/
noncomputable def ofMod (b : (F.hom c v).obj D) : M ⟶ A ⊗ X :=
  (ρ_ M).inv ≫ M ◁ η_ D X ≫ (α_ M D X).inv ≫ (Rep.ofAlg R).lift (F.mul S.e b) ▷ X

omit [MonoidalPreadditive C] [MonoidalLinear K C] in
theorem toMod_linear (a : (F.hom v c).obj X) :
    ((α_ A A X).inv ≫ R.mul ▷ X) ≫ toMod R S a =
      A ◁ toMod R S a ≫ S.lift (F.mul (x := v) R.u S.e) := by
  refine S.hom_ext ?_
  rw [toMod, (F.hom v c).res_comp, (F.hom v c).res_comp, (F.hom v c).res_comp, S.res_lift,
    S.res_lift, F.res_whiskerRight, F.res_whiskerLeft, S.res_lift, res_mul_u, F.mul_assoc']

omit [MonoidalPreadditive C] [MonoidalLinear K C] in
theorem ofMod_linear (b : (F.hom c v).obj D) :
    S.lift (F.mul (x := v) R.u S.e) ≫ ofMod R S (X := X) b =
      A ◁ ofMod R S (X := X) b ≫ (α_ A A X).inv ≫ R.mul ▷ X := by
  have h : S.lift (F.mul (x := v) R.u S.e) ▷ D ≫ (Rep.ofAlg R).lift (F.mul S.e b) =
      (α_ A M D).hom ≫ A ◁ (Rep.ofAlg R).lift (F.mul S.e b) ≫ R.mul := (Rep.ofAlg R).hom_ext (by
    rw [(F.hom v v).res_comp, Rep.res_lift, F.res_whiskerRight, S.res_lift, (F.hom v v).res_comp,
      (F.hom v v).res_comp, ← F.assoc]
    refine congrArg _ (Eq.symm ?_)
    refine (congrArg _ (res_mul_u R)).trans ((F.res_whiskerLeft _ _ _).trans ?_)
    exact congrArg (fun z => F.mul (x := v) R.u z) ((Rep.ofAlg R).res_lift _))
  rw [ofMod]
  generalize (Rep.ofAlg R).lift (F.mul S.e b) = g at h
  generalize S.lift (F.mul (x := v) R.u S.e) = m at h
  calc _ = 𝟙 _ ⊗≫ (m ▷ 𝟙_ C ≫ M ◁ η_ D X) ⊗≫ g ▷ X := by monoidal
    _ = 𝟙 _ ⊗≫ (A ⊗ M) ◁ η_ D X ⊗≫ (m ▷ D ≫ g) ▷ X := by
        rw [← whisker_exchange]; monoidal
    _ = _ := by rw [h]; monoidal

omit [MonoidalLinear K C] in
/-- **The free module `A ⊗ X` is a direct summand of a sum of the modules of the `c j`** when the
evaluation of `X` with its dual is a sum of composites through the `c j`. -/
theorem sum_toMod_ofMod {n : ℕ} {c : Fin n → V} {M : Fin n → C} (S : ∀ j, F.Rep v (c j) (M j))
    (a : ∀ j, (F.hom v (c j)).obj X) (b : ∀ j, (F.hom (c j) v).obj D)
    (h : (F.hom v v).res (ε_ D X) (F.one v) = ∑ j, F.mul (a j) (b j)) :
    ∑ j, toMod R (S j) (a j) ≫ ofMod R (S j) (X := X) (b j) = 𝟙 (A ⊗ X) := by
  let g : ∀ j, A ⊗ (X ⊗ D) ⟶ A := fun j =>
    (Rep.ofAlg R).lift (F.mul (x := v) R.u (F.mul (a j) (b j)))
  have h1 : ∀ j, toMod R (S j) (a j) ≫ ofMod R (S j) (X := X) (b j) =
      𝟙 _ ⊗≫ (A ⊗ X) ◁ η_ D X ⊗≫ g j ▷ X := fun j => by
    have h2 : toMod R (S j) (a j) ▷ D ≫ (Rep.ofAlg R).lift (F.mul (S j).e (b j)) =
        (α_ A X D).hom ≫ g j := (Rep.ofAlg R).hom_ext (by
      rw [(F.hom v v).res_comp, (F.hom v v).res_comp, Rep.res_lift, Rep.res_lift,
        F.res_whiskerRight, toMod, (S j).res_lift, F.assoc])
    rw [ofMod]
    calc _ = 𝟙 _ ⊗≫ (toMod R (S j) (a j) ▷ 𝟙_ C ≫ M j ◁ η_ D X) ⊗≫
          (Rep.ofAlg R).lift (F.mul (S j).e (b j)) ▷ X := by monoidal
      _ = 𝟙 _ ⊗≫ (A ⊗ X) ◁ η_ D X ⊗≫
          (toMod R (S j) (a j) ▷ D ≫ (Rep.ofAlg R).lift (F.mul (S j).e (b j))) ▷ X := by
          rw [← whisker_exchange]; monoidal
      _ = _ := by rw [h2]; monoidal
  have h3 : ∑ j, g j = A ◁ ε_ D X ≫ (ρ_ A).hom := (Rep.ofAlg R).hom_ext (by
    rw [(F.hom v v).res_sum]
    simp only [g, Rep.res_lift]
    rw [← map_sum, ← h, (F.hom v v).res_comp, F.mul_one, F.res_whiskerLeft]
    rfl)
  calc _ = ∑ j, (𝟙 _ ⊗≫ (A ⊗ X) ◁ η_ D X ⊗≫ g j ▷ X) := Finset.sum_congr rfl fun j _ => h1 j
    _ = 𝟙 _ ⊗≫ (A ⊗ X) ◁ η_ D X ⊗≫ (∑ j, g j) ▷ X := by
        simp only [monoidalComp, sum_whiskerRight, Preadditive.comp_sum]
    _ = 𝟙 _ ⊗≫ A ◁ (X ◁ η_ D X ⊗≫ ε_ D X ▷ X) ⊗≫ 𝟙 _ := by rw [h3]; monoidal
    _ = _ := by rw [ExactPairing.coevaluation_evaluation'']; monoidal

end Free

section Dominated

open SeparableAlgebra

variable {M : V → C} (S : ∀ c, F.Rep v c (M c))

omit [MonoidalLinear K C] in
/-- **Every module over a separable algebra that represents `obj v v` is a direct summand of a sum
of the modules of the objects `c`.** Here every object is dominated by objects with a dual, and
every element over a tensor product of such an object with its dual is a sum of composites. -/
theorem dominated {I : Type} [Fintype I] {W D : I → C} [∀ i, ExactPairing (D i) (W i)]
    (hW : ∀ i, F.Split v v (W i) (D i))
    (hA : letI := R.monObj; Separable A) :
    letI := R.monObj
    ∀ (N : Mod C A) (r : ∀ i, N.X ⟶ W i) (s : ∀ i, W i ⟶ N.X), ∑ i, r i ≫ s i = 𝟙 N.X →
    ∃ (J : Type) (_ : Fintype J) (c : J → V) (f : ∀ j, N ⟶ modOf R (S (c j)))
      (g : ∀ j, modOf R (S (c j)) ⟶ N), ∑ j, f j ≫ g j = 𝟙 N := by
  letI := R.monObj
  intro N r s hrs
  obtain ⟨σ, h1, h2, h3⟩ := hA
  choose n c a b hab using fun i => hW i ((F.hom v v).res (ε_ (D i) (W i)) (F.one v))
  -- the module `N` is a direct summand of the free module on `N`
  let ν : N ⟶ freeObj A N.X := homMk (avg σ ((λ_ N.X).inv ≫ MonObj.one ▷ N.X))
    (avg_linear h2 h3 _)
  let π : freeObj A N.X ⟶ N := homMk (act N) (by
    rw [act_freeObj, Category.assoc, mul_act, Iso.inv_hom_id_assoc])
  have hνπ : ν ≫ π = 𝟙 N := Mod.hom_ext _ _ (by
    show avg σ _ ≫ π.hom = 𝟙 N.X
    rw [avg_comp]
    have : ((λ_ N.X).inv ≫ MonObj.one ▷ N.X) ≫ π.hom = 𝟙 N.X := by
      show ((λ_ N.X).inv ≫ MonObj.one ▷ N.X) ≫ act N = 𝟙 N.X
      rw [Category.assoc, one_act, Iso.inv_hom_id]
    rw [this, avg_id h1])
  let f0 : ∀ i, ∀ j : Fin (n i), freeObj A (W i) ⟶ modOf R (S (c i j)) := fun i j =>
    homMk (toMod R (S (c i j)) (a i j)) (toMod_linear R (S (c i j)) (a i j))
  let g0 : ∀ i, ∀ j : Fin (n i), modOf R (S (c i j)) ⟶ freeObj A (W i) := fun i j =>
    homMk (ofMod R (S (c i j)) (b i j)) (ofMod_linear R (S (c i j)) (b i j))
  have h0 : ∀ i, ∑ j, f0 i j ≫ g0 i j = 𝟙 (freeObj A (W i)) := fun i => Mod.hom_ext _ _ (by
    refine (map_sum (homAdd (freeObj A (W i)) (freeObj A (W i))) _ _).trans ?_
    exact sum_toMod_ofMod R (fun j => S (c i j)) (a i) (b i) (hab i))
  refine ⟨Σ i, Fin (n i), inferInstance, fun j => c j.1 j.2,
    fun j => ν ≫ (free A).map (r j.1) ≫ f0 j.1 j.2,
    fun j => g0 j.1 j.2 ≫ (free A).map (s j.1) ≫ π, ?_⟩
  rw [Fintype.sum_sigma]
  have h4 : ∀ i, ∑ j, (ν ≫ (free A).map (r i) ≫ f0 i j) ≫ g0 i j ≫ (free A).map (s i) ≫ π =
      ν ≫ (free A).map (r i ≫ s i) ≫ π := fun i => by
    have : ∀ j, (ν ≫ (free A).map (r i) ≫ f0 i j) ≫ g0 i j ≫ (free A).map (s i) ≫ π =
        (ν ≫ (free A).map (r i)) ≫ (f0 i j ≫ g0 i j) ≫ (free A).map (s i) ≫ π := fun j => by
      simp only [Category.assoc]
    simp only [this]
    rw [← Preadditive.comp_sum, ← Preadditive.sum_comp, h0]
    erw [Category.id_comp]
    rw [Functor.map_comp]
    simp only [Category.assoc]
  simp only [h4]
  rw [← Preadditive.comp_sum, ← Preadditive.sum_comp]
  have h5 : ∑ i, (free A).map (r i ≫ s i) = 𝟙 (freeObj A N.X) := Mod.hom_ext _ _ (by
    refine (map_sum (homAdd (freeObj A N.X) (freeObj A N.X)) _ _).trans ?_
    show ∑ i, A ◁ (r i ≫ s i) = 𝟙 (A ⊗ N.X)
    rw [← whiskerLeft_sum, hrs, whiskerLeft_id])
  rw [h5]
  erw [Category.id_comp]
  exact hνπ

end Dominated

end LinPresheafCat

end CategoryTheory
