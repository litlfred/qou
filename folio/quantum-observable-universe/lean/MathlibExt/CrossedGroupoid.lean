import Mathlib.CategoryTheory.Groupoid
import Mathlib.CategoryTheory.Endomorphism
import Mathlib.CategoryTheory.EqToHom
import Mathlib.CategoryTheory.SingleObj
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.Algebra.Group.Units.Equiv
import Mathlib.Algebra.Group.End

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Crossed groupoids

A *crossed groupoid* is a groupoid `G₁`, a group `G₂(x)` for every object `x`, an action (`tw`, the twisting) of `G₁` on
these groups and a homomorphism (`D`, the feedback) `G₂(x) → G₁(x, x)` that is equivariant and satisfies the Peiffer
identity `D(a) · b = a b a⁻¹`. The family `G₂` is the totally disconnected groupoid of the source.

The composition of `f : x ⟶ y` and `g : y ⟶ z` is written `f ≫ g`; the source writes `g ∘ f`. The product of the group
`End x` is `f * g = g ≫ f`, that is `f ∘ g`, so `D (a * b) = D a ∘ D b`.

* `CrossedGroupoid`, `CrossedGroupoid.Hom`, and the category of crossed groupoids.
* `Hom.arr` and `Hom.cel`: the images of 1- and 2-morphisms, for named images of the objects. They move the equalities between
  objects, which hold in a cosimplicial crossed groupoid only as equations, out of all computations.
* `CrossedModuleOn`: a crossed module. `crossedModuleAt`, `ofCrossedModule`, `crossedModuleAt_ofCrossedModule` and
  `exists_hom_ofCrossedModule`: crossed groupoids with a single object are crossed modules.

-- Ref: [yekutieli2014-descent] A. Yekutieli, *Combinatorial descent data for gerbes*, Definitions 1.2 and 1.4, Remark 1.3.
-/

set_option autoImplicit false

open CategoryTheory

namespace MathlibExt

universe u v w

/-- **A crossed groupoid.** -/
structure CrossedGroupoid where
  /-- The objects. -/
  Ob : Type u
  /-- The 1-morphisms. -/
  [grpd : Groupoid.{v} Ob]
  /-- The 2-morphisms at an object. -/
  two : Ob → Type w
  [grp : ∀ x, Group (two x)]
  /-- The twisting. -/
  tw : ∀ {x y : Ob}, (x ⟶ y) → (two x ≃* two y)
  tw_id : ∀ (x : Ob) (a : two x), tw (𝟙 x) a = a
  tw_comp : ∀ {x y z : Ob} (f : x ⟶ y) (g : y ⟶ z) (a : two x), tw (f ≫ g) a = tw g (tw f a)
  /-- The feedback. -/
  D : ∀ x : Ob, two x →* End x
  /-- The feedback is equivariant. -/
  D_tw : ∀ {x y : Ob} (g : x ⟶ y) (a : two x), (D y (tw g a)).asHom = inv g ≫ (D x a).asHom ≫ g
  /-- The Peiffer identity. -/
  peiffer : ∀ {x : Ob} (a b : two x), tw (D x a).asHom b = a * b * a⁻¹

namespace CrossedGroupoid

attribute [instance] CrossedGroupoid.grpd CrossedGroupoid.grp

variable {G H K : CrossedGroupoid.{u, v, w}}

/-- The feedback, as a 1-morphism. -/
def dd {x : G.Ob} (a : G.two x) : x ⟶ x := (G.D x a).asHom

@[simp] theorem dd_one (x : G.Ob) : dd (1 : G.two x) = 𝟙 x := by
  simp [dd, End.one_asHom]

@[simp] theorem dd_mul {x : G.Ob} (a b : G.two x) : dd (a * b) = dd b ≫ dd a := by
  simp [dd, End.mul_asHom]

@[simp] theorem dd_inv {x : G.Ob} (a : G.two x) : dd a⁻¹ = inv (dd a) := by
  refine (IsIso.eq_inv_of_hom_inv_id ?_)
  rw [← dd_mul, inv_mul_cancel, dd_one]

@[simp] theorem dd_tw {x y : G.Ob} (g : x ⟶ y) (a : G.two x) : dd (G.tw g a) = inv g ≫ dd a ≫ g := G.D_tw g a

@[simp] theorem tw_dd {x : G.Ob} (a b : G.two x) : G.tw (dd a) b = a * b * a⁻¹ := G.peiffer a b

@[simp] theorem tw_inv_dd {x : G.Ob} (a b : G.two x) : G.tw (inv (dd a)) b = a⁻¹ * b * a := by
  rw [← dd_inv, tw_dd, inv_inv]

attribute [simp] tw_id tw_comp

@[simp] theorem tw_inv_tw {x y : G.Ob} (g : x ⟶ y) (a : G.two x) : G.tw (inv g) (G.tw g a) = a := by
  rw [← tw_comp, IsIso.hom_inv_id, tw_id]

@[simp] theorem tw_tw_inv {x y : G.Ob} (g : x ⟶ y) (a : G.two y) : G.tw g (G.tw (inv g) a) = a := by
  rw [← tw_comp, IsIso.inv_hom_id, tw_id]

/-- A morphism of crossed groupoids. -/
@[ext]
structure Hom (G H : CrossedGroupoid.{u, v, w}) where
  /-- On objects and 1-morphisms. -/
  F : G.Ob ⥤ H.Ob
  /-- On 2-morphisms. -/
  two : ∀ x, G.two x →* H.two (F.obj x)
  two_tw : ∀ {x y : G.Ob} (g : x ⟶ y) (a : G.two x), two y (G.tw g a) = H.tw (F.map g) (two x a)
  map_dd : ∀ {x : G.Ob} (a : G.two x), F.map (dd a) = dd (two x a)

instance : Category CrossedGroupoid.{u, v, w} where
  Hom := Hom
  id G := ⟨𝟭 _, fun _ => MonoidHom.id _, fun _ _ => rfl, fun _ => rfl⟩
  comp Φ Ψ := ⟨Φ.F ⋙ Ψ.F, fun x => (Ψ.two _).comp (Φ.two x),
    fun g a => (congrArg (Ψ.two _) (Φ.two_tw g a)).trans (Ψ.two_tw _ _),
    fun a => (congrArg Ψ.F.map (Φ.map_dd a)).trans (Ψ.map_dd _)⟩

namespace Hom

variable (Φ : G ⟶ H)

/-- The image of an object. -/
abbrev ob (Φ : G ⟶ H) (x : G.Ob) : H.Ob := (Hom.F Φ).obj x

/-- The image of a 1-morphism, for named images of its ends. -/
def arr {x y : G.Ob} {x' y' : H.Ob} (hx : ob Φ x = x') (hy : ob Φ y = y') (g : x ⟶ y) : x' ⟶ y' :=
  eqToHom hx.symm ≫ (Hom.F Φ).map g ≫ eqToHom hy

/-- The image of a 2-morphism, for a named image of its object. -/
def cel {x : G.Ob} {x' : H.Ob} (hx : ob Φ x = x') : G.two x →* H.two x' :=
  hx ▸ Hom.two Φ x

variable {x y z : G.Ob} {x' y' z' : H.Ob} (hx : ob Φ x = x') (hy : ob Φ y = y') (hz : ob Φ z = z')

@[simp] theorem arr_id : arr Φ hx hx (𝟙 x) = 𝟙 x' := by subst hx; simp [arr]

@[simp] theorem arr_comp (f : x ⟶ y) (g : y ⟶ z) : arr Φ hx hz (f ≫ g) = arr Φ hx hy f ≫ arr Φ hy hz g := by
  subst hx hy hz; simp [arr]

@[simp] theorem arr_inv (f : x ⟶ y) : arr Φ hy hx (inv f) = inv (arr Φ hx hy f) := by
  refine IsIso.eq_inv_of_hom_inv_id ?_
  rw [← arr_comp, IsIso.hom_inv_id, arr_id]

@[simp] theorem cel_tw (g : x ⟶ y) (a : G.two x) : cel Φ hy (G.tw g a) = H.tw (arr Φ hx hy g) (cel Φ hx a) := by
  subst hx hy; simpa [arr, cel] using Hom.two_tw Φ g a

@[simp] theorem arr_dd (a : G.two x) : arr Φ hx hx (dd a) = dd (cel Φ hx a) := by
  subst hx; simpa [arr, cel] using Hom.map_dd Φ a

theorem ob_comp (Ψ : H ⟶ K) (x : G.Ob) : ob (Φ ≫ Ψ) x = ob Ψ (ob Φ x) := rfl

/-- Images under a composite. -/
theorem arr_arr (Ψ : H ⟶ K) {Θ : G ⟶ K} (h : Φ ≫ Ψ = Θ) {x'' y'' : K.Ob} (hx' : ob Ψ x' = x'') (hy' : ob Ψ y' = y'')
    (kx : ob Θ x = x'') (ky : ob Θ y = y'') (g : x ⟶ y) : arr Ψ hx' hy' (arr Φ hx hy g) = arr Θ kx ky g := by
  subst h hx hy
  subst hx' hy'
  show 𝟙 _ ≫ (Hom.F Ψ).map (𝟙 _ ≫ (Hom.F Φ).map g ≫ 𝟙 _) ≫ 𝟙 _ = 𝟙 _ ≫ (Hom.F Ψ).map ((Hom.F Φ).map g) ≫ 𝟙 _
  rw [Category.id_comp ((Hom.F Φ).map g ≫ 𝟙 _), Category.comp_id ((Hom.F Φ).map g)]

theorem cel_cel (Ψ : H ⟶ K) {Θ : G ⟶ K} (h : Φ ≫ Ψ = Θ) {x'' : K.Ob} (hx' : ob Ψ x' = x'') (kx : ob Θ x = x'') (a : G.two x) :
    cel Ψ hx' (cel Φ hx a) = cel Θ kx a := by
  subst h hx
  subst hx'
  rfl

end Hom

/-! ## One object -/

/-- **A crossed module** with groups `N` and `P`. -/
@[ext]
structure CrossedModuleOn (N P : Type*) [Group N] [Group P] where
  /-- The boundary. -/
  bd : N →* P
  /-- The action. -/
  act : P →* MulAut N
  equivariant : ∀ (g : P) (n : N), bd (act g n) = g * bd n * g⁻¹
  peiffer : ∀ n m : N, act (bd n) m = n * m * n⁻¹

/-- A crossed groupoid gives a crossed module at every object `x`. -/
def crossedModuleAt (G : CrossedGroupoid.{u, v, w}) (x : G.Ob) : CrossedModuleOn (G.two x) (End x) where
  bd := G.D x
  act := { toFun := fun g => G.tw g.asHom, map_one' := MulEquiv.ext fun a => G.tw_id x a,
           map_mul' := fun f g => MulEquiv.ext fun a => G.tw_comp g.asHom f.asHom a }
  equivariant g n := by
    apply End.ext
    refine (G.D_tw g.asHom n).trans ?_
    rw [End.mul_asHom, End.mul_asHom]
    have : inv g.asHom = (g⁻¹).asHom := IsIso.inv_eq_of_hom_inv_id (by
      rw [← End.mul_asHom, inv_mul_cancel, End.one_asHom])
    rw [this]
  peiffer := G.peiffer

/-- The crossed groupoid with one object of a crossed module. -/
def ofCrossedModule {N : Type w} {P : Type v} [Group N] [Group P] (C : CrossedModuleOn N P) : CrossedGroupoid.{0, v, w} where
  Ob := SingleObj P
  two _ := N
  tw g := C.act g
  tw_id _ a := by show C.act (1 : P) a = a; rw [map_one]; rfl
  tw_comp f g a := by show C.act ((g : P) * f) a = _; rw [map_mul]; rfl
  D _ := (SingleObj.toEnd P).toMonoidHom.comp C.bd
  D_tw {x y} g a := by
    show C.bd (C.act g a) = inv g ≫ C.bd a ≫ g
    refine (C.equivariant g a).trans ?_
    show (g : P) * C.bd a * (g : P)⁻¹ = _
    rw [show (inv g : y ⟶ x) = ((g : P)⁻¹ : P) from IsIso.inv_eq_of_hom_inv_id (inv_mul_cancel (g : P))]
    rfl
  peiffer := C.peiffer

/-- The crossed module of the crossed groupoid of a crossed module is the given one. -/
theorem crossedModuleAt_ofCrossedModule {N : Type w} {P : Type v} [Group N] [Group P] (C : CrossedModuleOn N P) :
    (crossedModuleAt (ofCrossedModule C) (SingleObj.star P)).bd =
        (SingleObj.toEnd P).toMonoidHom.comp C.bd ∧
      ∀ (g : P) (n : N),
        (crossedModuleAt (ofCrossedModule C) (SingleObj.star P)).act (SingleObj.toEnd P g) n =
          C.act g n := ⟨rfl, fun _ _ => rfl⟩

/-- **Yekutieli, Remark 1.3**: a crossed groupoid `G` with a single object `x` is the crossed groupoid of its crossed module
at `x`: the morphism below is a bijection on objects, on 1-morphisms and on 2-morphisms.

This is the sentence of the remark on a single object. Its other sentence, that crossed groupoids are the same as strict
2-groupoids, is terminology in the source and is not formalised here.

Cited result: arxiv-1109.1919v3#remark:1.3 -/
theorem exists_hom_ofCrossedModule (G : CrossedGroupoid.{0, v, w}) (x : G.Ob) (hx : ∀ y : G.Ob, y = x) :
    ∃ Φ : ofCrossedModule (crossedModuleAt G x) ⟶ G, Function.Bijective (Hom.ob Φ) ∧
      (∀ y z, Function.Bijective fun g : y ⟶ z => (Hom.F Φ).map g) ∧ ∀ y, Function.Bijective (Hom.two Φ y) := by
  refine ⟨⟨⟨fun _ => x, fun g => End.asHom g, fun _ => rfl, fun _ _ => rfl⟩, fun _ => MonoidHom.id _, fun _ _ => rfl,
    fun _ => rfl⟩, ⟨fun _ _ _ => rfl, fun y => ⟨SingleObj.star (End x), (hx y).symm⟩⟩,
    fun _ _ => ⟨fun _ _ h => End.ext h, fun f => ⟨End.of f, rfl⟩⟩, fun _ => Function.bijective_id⟩

end CrossedGroupoid

end MathlibExt
