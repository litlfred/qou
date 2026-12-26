import MathlibExt.CechColimitConverse
import Mathlib.CategoryTheory.Sites.Sheaf

/-!
# Gerbes as categories fibred in groupoids

`C` is a category with a Grothendieck topology `J`; for a topological space `X`, take the open sets.

A category fibred in groupoids is given here by its objects `Obj T` over each `T : C` and its
morphisms `Hom f x y` over each arrow `f : S ⟶ T`. Composition has the equation `f ≫ g = h` as an
argument, so associativity needs no transport.

* `FibredGroupoid`: pullbacks exist (`pull`), and every morphism is cartesian (`lift`).
* `IsPrestack`: morphisms glue. `IsStack`: descent data of objects are effective as well.
* `IsGerbe`: a stack that is locally nonempty and locally connected.
* `FibredMap`: a morphism `F`, and `IsWeakEpi`: `F` is locally essentially surjective, and locally
  surjective on isomorphisms.
* `CentralExtension`: `1 → 𝒩 → 𝒢 → ℋ → 1` for a sheaf `𝒩` of commutative groups. `chi x` embeds
  `𝒩(T)` in the automorphisms of every object `x` over `T`, it commutes with all morphisms, and its
  image is the kernel of `F`.

-- Ref: [yekutieli2010] §2 and §3, arXiv:0801.0083.
-/

set_option autoImplicit false

universe w' w₁ w₂ w₃ w₄ w v u

namespace MathlibExt.FibredGerbe

open CategoryTheory Opposite _root_.CentralExtension.CechGerbe

variable {C : Type u} [Category.{v} C]

variable (C) in
/-- A category fibred in groupoids over `C`. -/
structure FibredGroupoid where
  /-- The objects over `T`. -/
  Obj : C → Type w₁
  /-- The morphisms over an arrow. -/
  Hom : ∀ {S T : C}, (S ⟶ T) → Obj S → Obj T → Type w₂
  /-- The identity. -/
  id : ∀ {T : C} (x : Obj T), Hom (𝟙 T) x x
  /-- The composition in the order of the diagram. -/
  comp : ∀ {R S T : C} {f : R ⟶ S} {g : S ⟶ T} {h : R ⟶ T}, f ≫ g = h →
    ∀ {x : Obj R} {y : Obj S} {z : Obj T}, Hom f x y → Hom g y z → Hom h x z
  id_comp : ∀ {S T : C} {f : S ⟶ T} (e : 𝟙 S ≫ f = f) {x : Obj S} {y : Obj T} (a : Hom f x y),
    comp e (id x) a = a
  comp_id : ∀ {S T : C} {f : S ⟶ T} (e : f ≫ 𝟙 T = f) {x : Obj S} {y : Obj T} (a : Hom f x y),
    comp e a (id y) = a
  assoc : ∀ {Q R S T : C} {f : Q ⟶ R} {g : R ⟶ S} {h : S ⟶ T} {fg : Q ⟶ S} {gh : R ⟶ T} {k : Q ⟶ T}
    (e₁ : f ≫ g = fg) (e₂ : fg ≫ h = k) (e₃ : g ≫ h = gh) (e₄ : f ≫ gh = k)
    {x : Obj Q} {y : Obj R} {z : Obj S} {t : Obj T} (a : Hom f x y) (b : Hom g y z) (c : Hom h z t),
    comp e₂ (comp e₁ a b) c = comp e₄ a (comp e₃ b c)
  /-- Every object pulls back. -/
  pull : ∀ {S T : C} (f : S ⟶ T) (y : Obj T), ∃ x : Obj S, Nonempty (Hom f x y)
  /-- Every morphism is cartesian. -/
  lift : ∀ {R S T : C} {f : R ⟶ S} {g : S ⟶ T} {h : R ⟶ T} (e : f ≫ g = h)
    {x : Obj R} {y : Obj S} {z : Obj T} (b : Hom g y z) (c : Hom h x z),
    ∃! a : Hom f x y, comp e a b = c

/-- The admissible covers of `X`: the family generates a covering sieve. -/
def IsCovering (J : GrothendieckTopology C) {X : C} (𝒰 : Cover.{w'} X) : Prop :=
  𝒰.sieve ∈ J X

namespace FibredGroupoid

variable (𝒢 : FibredGroupoid.{w₁, w₂} C)

/-- Morphisms glue: a family of maps `Hom g u x → Hom (g ≫ f) u y`, for `g` in a covering sieve,
which is compatible with composition, is composition with a unique morphism `x → y` over `f`. -/
def IsPrestack (J : GrothendieckTopology C) : Prop :=
  ∀ {S T : C} (f : S ⟶ T) (x : 𝒢.Obj S) (y : 𝒢.Obj T) (R : Sieve S), R ∈ J S →
    ∀ b : ∀ {V : C} (g : V ⟶ S), R g → ∀ u : 𝒢.Obj V, 𝒢.Hom g u x → 𝒢.Hom (g ≫ f) u y,
      (∀ {V V' : C} (g : V ⟶ S) (hg : R g) (k : V' ⟶ V) (hk : R (k ≫ g))
        (u : 𝒢.Obj V) (u' : 𝒢.Obj V') (c : 𝒢.Hom k u' u) (a : 𝒢.Hom g u x),
        b (k ≫ g) hk u' (𝒢.comp rfl c a) = 𝒢.comp (Category.assoc _ _ _).symm c (b g hg u a)) →
      ∃! m : 𝒢.Hom f x y, ∀ {V : C} (g : V ⟶ S) (hg : R g) (u : 𝒢.Obj V) (a : 𝒢.Hom g u x),
        𝒢.comp rfl a m = b g hg u a

/-- Morphisms glue, and objects glue: given objects `x k` over the members of a cover and compatible
isomorphisms between them on the overlaps, there is an object over `X` which restricts to them. An
isomorphism on an overlap `T` is given by its effect on the morphisms `z → x k`, `z` over `T`. -/
def IsStack (J : GrothendieckTopology C) : Prop :=
  𝒢.IsPrestack J ∧ ∀ {X : C} (𝒰 : Cover.{w'} X), IsCovering J 𝒰 → ∀ (x : ∀ k, 𝒢.Obj (𝒰.obj k))
    (g : ∀ (k l : 𝒰.ι) {T : C} (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l), a ≫ 𝒰.arr k = b ≫ 𝒰.arr l →
      ∀ z : 𝒢.Obj T, 𝒢.Hom a z (x k) → 𝒢.Hom b z (x l)),
    (∀ (k l : 𝒰.ι) {T T' : C} (φ : T' ⟶ T) (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l)
      (a' : T' ⟶ 𝒰.obj k) (b' : T' ⟶ 𝒰.obj l) (ha : φ ≫ a = a') (hb : φ ≫ b = b')
      (e : a ≫ 𝒰.arr k = b ≫ 𝒰.arr l) (e' : a' ≫ 𝒰.arr k = b' ≫ 𝒰.arr l)
      (z : 𝒢.Obj T) (z' : 𝒢.Obj T') (c : 𝒢.Hom φ z' z) (α : 𝒢.Hom a z (x k)),
      g k l a' b' e' z' (𝒢.comp ha c α) = 𝒢.comp hb c (g k l a b e z α)) →
    (∀ (k l m : 𝒰.ι) {T : C} (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l) (d : T ⟶ 𝒰.obj m)
      (e : a ≫ 𝒰.arr k = b ≫ 𝒰.arr l) (e' : b ≫ 𝒰.arr l = d ≫ 𝒰.arr m)
      (z : 𝒢.Obj T) (α : 𝒢.Hom a z (x k)),
      g l m b d e' z (g k l a b e z α) = g k m a d (e.trans e') z α) →
    ∃ (i : 𝒢.Obj X) (ψ : ∀ k, 𝒢.Hom (𝒰.arr k) (x k) i),
      ∀ (k l : 𝒰.ι) {T : C} (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l) (e : a ≫ 𝒰.arr k = b ≫ 𝒰.arr l)
        (z : 𝒢.Obj T) (α : 𝒢.Hom a z (x k)),
        𝒢.comp e α (ψ k) = 𝒢.comp rfl (g k l a b e z α) (ψ l)

/-- A gerbe: a stack that is locally nonempty and locally connected. -/
structure IsGerbe (J : GrothendieckTopology C) : Prop where
  isStack : IsStack.{w'} 𝒢 J
  locallyNonempty : ∀ T : C, ∃ R ∈ J T, ∀ ⦃V : C⦄ (g : V ⟶ T), R g → Nonempty (𝒢.Obj V)
  locallyConnected : ∀ {T : C} (x y : 𝒢.Obj T), ∃ R ∈ J T, ∀ ⦃V : C⦄ (g : V ⟶ T), R g →
    ∃ z : 𝒢.Obj V, Nonempty (𝒢.Hom g z x) ∧ Nonempty (𝒢.Hom g z y)

variable {𝒢}

/-- Two morphisms to `y` with the same composite with a morphism `y → z` are equal. -/
theorem cancel {R S T : C} {f : R ⟶ S} {g : S ⟶ T} {h : R ⟶ T} (e : f ≫ g = h)
    {x : 𝒢.Obj R} {y : 𝒢.Obj S} {z : 𝒢.Obj T} (b : 𝒢.Hom g y z) {a a' : 𝒢.Hom f x y}
    (H : 𝒢.comp e a b = 𝒢.comp e a' b) : a = a' :=
  (𝒢.lift e b (𝒢.comp e a' b)).unique H rfl

end FibredGroupoid

/-- A morphism of categories fibred in groupoids. -/
structure FibredMap (𝒢 : FibredGroupoid.{w₁, w₂} C) (ℋ : FibredGroupoid.{w₃, w₄} C) where
  obj : ∀ {T : C}, 𝒢.Obj T → ℋ.Obj T
  map : ∀ {S T : C} {f : S ⟶ T} {x : 𝒢.Obj S} {y : 𝒢.Obj T}, 𝒢.Hom f x y → ℋ.Hom f (obj x) (obj y)
  map_id : ∀ {T : C} (x : 𝒢.Obj T), map (𝒢.id x) = ℋ.id (obj x)
  map_comp : ∀ {R S T : C} {f : R ⟶ S} {g : S ⟶ T} {h : R ⟶ T} (e : f ≫ g = h)
    {x : 𝒢.Obj R} {y : 𝒢.Obj S} {z : 𝒢.Obj T} (a : 𝒢.Hom f x y) (b : 𝒢.Hom g y z),
    map (𝒢.comp e a b) = ℋ.comp e (map a) (map b)

/-- A weak epimorphism: locally essentially surjective, and locally surjective on isomorphisms. -/
structure FibredMap.IsWeakEpi {𝒢 : FibredGroupoid.{w₁, w₂} C} {ℋ : FibredGroupoid.{w₃, w₄} C}
    (F : FibredMap 𝒢 ℋ) (J : GrothendieckTopology C) : Prop where
  obj_surj : ∀ {T : C} (y : ℋ.Obj T), ∃ R ∈ J T, ∀ ⦃V : C⦄ (g : V ⟶ T), R g →
    ∃ x : 𝒢.Obj V, Nonempty (ℋ.Hom g (F.obj x) y)
  iso_surj : ∀ {T : C} (x y : 𝒢.Obj T) (θ : ℋ.Hom (𝟙 T) (F.obj x) (F.obj y)), ∃ R ∈ J T,
    ∀ ⦃V : C⦄ (g : V ⟶ T), R g → ∃ (z : 𝒢.Obj V) (a : 𝒢.Hom g z x) (b : 𝒢.Hom g z y),
      F.map b = ℋ.comp (Category.comp_id g) (F.map a) θ

/-- **A central extension of gerbes** `1 → 𝒩 → 𝒢 → ℋ → 1`. -/
structure CentralExtension (J : GrothendieckTopology C) (𝒢 : FibredGroupoid.{w₁, w₂} C)
    (ℋ : FibredGroupoid.{w₃, w₄} C) (𝒩 : Cᵒᵖ ⥤ GrpCat.{w}) where
  F : FibredMap 𝒢 ℋ
  isGerbe : FibredGroupoid.IsGerbe.{w'} 𝒢 J
  isGerbe' : FibredGroupoid.IsGerbe.{w'} ℋ J
  weakEpi : F.IsWeakEpi J
  isSheaf : Presheaf.IsSheaf J (𝒩 ⋙ forget GrpCat)
  mul_comm : ∀ (T : Cᵒᵖ) (m n : 𝒩.obj T), m * n = n * m
  chi : ∀ {T : C} (x : 𝒢.Obj T), 𝒩.obj (op T) → 𝒢.Hom (𝟙 T) x x
  chi_mul : ∀ {T : C} (x : 𝒢.Obj T) (m n : 𝒩.obj (op T)),
    chi x (m * n) = 𝒢.comp (Category.comp_id _) (chi x m) (chi x n)
  chi_injective : ∀ {T : C} (x : 𝒢.Obj T), Function.Injective (chi x)
  chi_comm : ∀ {S T : C} {f : S ⟶ T} {x : 𝒢.Obj S} {y : 𝒢.Obj T} (a : 𝒢.Hom f x y)
    (n : 𝒩.obj (op T)),
    𝒢.comp (Category.id_comp f) (chi x (𝒩.map f.op n)) a
      = 𝒢.comp (Category.comp_id f) a (chi y n)
  exact : ∀ {T : C} (x : 𝒢.Obj T) (m : 𝒢.Hom (𝟙 T) x x),
    F.map m = ℋ.id (F.obj x) ↔ ∃ n, chi x n = m

namespace CentralExtension

variable {J : GrothendieckTopology C} {𝒢 : FibredGroupoid.{w₁, w₂} C}
  {ℋ : FibredGroupoid.{w₃, w₄} C} {𝒩 : Cᵒᵖ ⥤ GrpCat.{w}}
  (E : CentralExtension.{w'} J 𝒢 ℋ 𝒩)

/-- `𝒩` acts on the morphisms of `𝒢`. -/
def act {S T : C} {f : S ⟶ T} {x : 𝒢.Obj S} {y : 𝒢.Obj T} (n : 𝒩.obj (op S)) (a : 𝒢.Hom f x y) :
    𝒢.Hom f x y := 𝒢.comp (Category.id_comp f) (E.chi x n) a

variable {R S T : C} {f : R ⟶ S} {g : S ⟶ T} {h : R ⟶ T}
  {x : 𝒢.Obj R} {y : 𝒢.Obj S} {z : 𝒢.Obj T}

theorem act_act (m n : 𝒩.obj (op R)) (a : 𝒢.Hom f x y) : E.act m (E.act n a) = E.act (m * n) a := by
  rw [act, act, act, E.chi_mul, 𝒢.assoc _ _ (Category.id_comp f) (Category.id_comp f)]

theorem act_comp (e : f ≫ g = h) (n : 𝒩.obj (op R)) (a : 𝒢.Hom f x y) (b : 𝒢.Hom g y z) :
    𝒢.comp e (E.act n a) b = E.act n (𝒢.comp e a b) :=
  𝒢.assoc _ _ _ _ _ _ _

theorem comp_act (e : f ≫ g = h) (n : 𝒩.obj (op S)) (a : 𝒢.Hom f x y) (b : 𝒢.Hom g y z) :
    𝒢.comp e a (E.act n b) = E.act (𝒩.map f.op n) (𝒢.comp e a b) := by
  rw [act, act, ← 𝒢.assoc (Category.comp_id f) e, ← E.chi_comm, 𝒢.assoc _ _ e]

theorem chi_one (x : 𝒢.Obj R) : E.chi x 1 = 𝒢.id x := by
  obtain ⟨n, hn⟩ := (E.exact x (𝒢.id x)).1 (E.F.map_id x)
  have h : 𝒢.comp (Category.comp_id _) (E.chi x n) (E.chi x n) = E.chi x n := by
    rw [hn, 𝒢.id_comp]
  rw [← E.chi_mul] at h
  rw [← mul_eq_left.1 (E.chi_injective x h), hn]

theorem act_one (a : 𝒢.Hom f x y) : E.act 1 a = a := by rw [act, E.chi_one, 𝒢.id_comp]

theorem act_injective {m n : 𝒩.obj (op R)} (a : 𝒢.Hom f x y) (H : E.act m a = E.act n a) : m = n :=
  E.chi_injective x (FibredGroupoid.cancel _ a H)

theorem map_act (n : 𝒩.obj (op R)) (a : 𝒢.Hom f x y) : E.F.map (E.act n a) = E.F.map a := by
  rw [act, E.F.map_comp, (E.exact x _).2 ⟨n, rfl⟩, ℋ.id_comp]

/-- Two morphisms with the same image in `ℋ` differ by a unique section of `𝒩`. -/
theorem exists_act_eq {a b : 𝒢.Hom f x y} (H : E.F.map a = E.F.map b) : ∃ n, b = E.act n a := by
  obtain ⟨m, hm, -⟩ := 𝒢.lift (Category.id_comp f) a b
  have : E.F.map m = ℋ.id (E.F.obj x) := by
    refine FibredGroupoid.cancel (Category.id_comp f) (E.F.map a) ?_
    rw [← E.F.map_comp, hm, ℋ.id_comp, H]
  obtain ⟨n, rfl⟩ := (E.exact x m).1 this
  exact ⟨n, hm.symm⟩

end CentralExtension

end MathlibExt.FibredGerbe
