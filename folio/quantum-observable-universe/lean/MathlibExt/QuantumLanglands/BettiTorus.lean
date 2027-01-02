/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.Cluster.QuantumTorusField
import Mathlib.Algebra.Category.ModuleCat.Basic
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.CategoryTheory.ObjectProperty.FullSubcategory
import Mathlib.CategoryTheory.Pi.Basic

/-!
# The topological quantum Langlands correspondence for a torus

`T` is a torus with cocharacter lattice `Λ`, and `X` is a closed oriented surface. The degree `l`
component of the stack of `T`-bundles is, up to homotopy, a torus with fundamental group
`L = H₁(X) ⊗ Λ` times the classifying space of `T`. A level is a bilinear form `κ` on `Λ`. It gives
a line bundle, and with it for every unit `q` the local systems on the complement of its zero
section with monodromy `q` along the fibre.

* The fundamental group of that complement over the torus is the Heisenberg group `Heis c`, for a
  bilinear form `c` on `L` whose commutator is the Chern class. The monodromy condition is
  `TwLoc.central`.
* Over the classifying space of `T` in degree `l` the line bundle has weight `κ l`, so its local
  systems exist only where `q ^ κ l m` acts as `1` for every `m` in `Λ` (`IsAutomorphic`).

The spectral side consists of the `Λ`-graded modules over the quantum torus with the same
condition; it is the condition that the quantum moment map is trivial.

## Main results

* `spectral_isEquivalence`: the two sides are equivalent, for every commutative ring and every unit
  `q`, roots of unity and `q = 1` included.
* `classicalEquiv`: at `q = 1` the quantum torus is the group algebra of `L`, the ring of functions
  on the torus of local systems, and the condition in each degree is empty
  (`isSpectral_of_eq_one`).
* `mapRing`: the construction commutes with change of the ring.
* `subsingleton_of_torsionFree`: over a domain a torsion-free family vanishes in every degree `l`
  with `q ^ κ l m ≠ 1` for some `m`.

## References

* D. Ben-Zvi, D. Nadler, *Betti geometric Langlands*, sections 4.3 and 4.10.
  [benzvi-nadler2016-betti]
-/

set_option autoImplicit false

universe u v

open CategoryTheory
open MathlibExt.Cluster.QuantumMutation MathlibExt.Cluster.QuantumTorusField

namespace MathlibExt.BettiTorus

/-! ### The Heisenberg group -/

section Heisenberg

variable {L : Type*} [AddCommGroup L]

/-- The central extension of `L` by `ℤ` with cocycle `c`. -/
@[ext] structure Heis (c : L →+ L →+ ℤ) where
  /-- The class in `L`. -/
  base : L
  /-- The winding number along the fibre. -/
  fib : ℤ

namespace Heis

variable {c : L →+ L →+ ℤ}

instance : Mul (Heis c) := ⟨fun a b => ⟨a.base + b.base, a.fib + b.fib + c a.base b.base⟩⟩
instance : One (Heis c) := ⟨⟨0, 0⟩⟩
instance : Inv (Heis c) := ⟨fun a => ⟨-a.base, -a.fib + c a.base a.base⟩⟩

@[simp] theorem mul_base (a b : Heis c) : (a * b).base = a.base + b.base := rfl
@[simp] theorem mul_fib (a b : Heis c) : (a * b).fib = a.fib + b.fib + c a.base b.base := rfl
@[simp] theorem one_base : (1 : Heis c).base = 0 := rfl
@[simp] theorem one_fib : (1 : Heis c).fib = 0 := rfl
@[simp] theorem inv_base (a : Heis c) : (a⁻¹).base = -a.base := rfl
@[simp] theorem inv_fib (a : Heis c) : (a⁻¹).fib = -a.fib + c a.base a.base := rfl

instance : Group (Heis c) where
  mul_assoc a b d := by
    ext
    · simp [add_assoc]
    · simp only [mul_fib, mul_base, map_add, AddMonoidHom.add_apply]; ring
  one_mul a := by ext <;> simp
  mul_one a := by ext <;> simp
  inv_mul_cancel a := by ext <;> simp

/-- The commutator is the antisymmetrised cocycle, the Chern class of the line bundle. -/
theorem mul_eq (a b : Heis c) :
    a * b = ⟨0, c a.base b.base - c b.base a.base⟩ * (b * a) := by
  ext
  · simp [add_comm]
  · simp only [mul_fib, map_zero, AddMonoidHom.zero_apply]; ring

end Heis

/-- The cocycle of a closed surface of genus `g` at level `κ`: an element of `H₁ ⊗ Λ` is written in
a symplectic basis as `(a i, b i)` with `a i` and `b i` in `Λ`. -/
def surfaceCocycle {Λ : Type*} [AddCommGroup Λ] (g : ℕ) (κ : Λ →+ Λ →+ ℤ) :
    (Fin g → Λ × Λ) →+ (Fin g → Λ × Λ) →+ ℤ :=
  AddMonoidHom.mk' (fun x => AddMonoidHom.mk' (fun y => ∑ i, κ (x i).1 (y i).2)
      fun y z => by simp [Finset.sum_add_distrib])
    fun x y => by ext z; simp [Finset.sum_add_distrib]

/-- The commutator of the surface cocycle is the intersection form on `H₁` tensored with `κ`. -/
theorem surfaceCocycle_commutator {Λ : Type*} [AddCommGroup Λ] (g : ℕ) (κ : Λ →+ Λ →+ ℤ)
    (hκ : ∀ l m, κ l m = κ m l) (x y : Fin g → Λ × Λ) :
    surfaceCocycle g κ x y - surfaceCocycle g κ y x =
      ∑ i, (κ (x i).1 (y i).2 - κ (x i).2 (y i).1) := by
  simp only [surfaceCocycle, AddMonoidHom.mk'_apply, Finset.sum_sub_distrib]
  congr 1
  exact Finset.sum_congr rfl fun i _ => hκ _ _

end Heisenberg

/-! ### Local systems with monodromy `q` along the fibre -/

variable {R : Type u} [CommRing R] {L : Type*} [AddCommGroup L]

/-- A local system on the complement of the zero section with monodromy `q` along the fibre: a
representation of the Heisenberg group in which the centre acts by powers of `q`. -/
structure TwLoc (q : Rˣ) (c : L →+ L →+ ℤ) where
  /-- The fibre. -/
  carrier : ModuleCat.{v} R
  /-- The monodromy. -/
  mon : Heis c →* Module.End R carrier
  /-- The monodromy along the fibre of the line bundle. -/
  central : ∀ (n : ℤ) (m : carrier), mon ⟨0, n⟩ m = ((q ^ n : Rˣ) : R) • m

namespace TwLoc

variable {q : Rˣ} {c : L →+ L →+ ℤ}

/-- A map of local systems. -/
@[ext] structure Hom (M N : TwLoc.{u, v} q c) where
  /-- The map of fibres. -/
  hom : M.carrier ⟶ N.carrier
  /-- It commutes with the monodromy. -/
  comm : ∀ a m, hom.hom (M.mon a m) = N.mon a (hom.hom m)

@[simps id_hom comp_hom] instance : Category (TwLoc.{u, v} q c) where
  Hom := Hom
  id M := ⟨𝟙 _, fun _ _ => rfl⟩
  comp f g := ⟨f.hom ≫ g.hom, fun a m => by simp [f.comm, g.comm]⟩

@[ext] theorem hom_ext {M N : TwLoc.{u, v} q c} {f g : M ⟶ N}
    (h : ∀ m, f.hom.hom m = g.hom.hom m) : f = g :=
  Hom.ext (ModuleCat.hom_ext (LinearMap.ext h))

/-- A linear bijection that commutes with the monodromy is an isomorphism. -/
def mkIso {M N : TwLoc.{u, v} q c} (e : M.carrier ≃ₗ[R] N.carrier)
    (h : ∀ a m, e (M.mon a m) = N.mon a (e m)) : M ≅ N where
  hom := ⟨ModuleCat.ofHom e.toLinearMap, h⟩
  inv := ⟨ModuleCat.ofHom e.symm.toLinearMap, fun a m => e.injective (by simp [h])⟩
  hom_inv_id := by ext m; exact e.symm_apply_apply m
  inv_hom_id := by ext m; exact e.apply_symm_apply m

/-- The monodromy along `(v, n)` is that along `(v, 0)` times `q ^ n`. -/
theorem mon_eq (M : TwLoc.{u, v} q c) (a : Heis c) (m : M.carrier) :
    M.mon a m = ((q ^ a.fib : Rˣ) : R) • M.mon ⟨a.base, 0⟩ m := by
  have h : a = ⟨0, a.fib⟩ * ⟨a.base, 0⟩ := by ext <;> simp
  conv_lhs => rw [h, map_mul, Module.End.mul_apply, M.central]

end TwLoc

/-! ### Modules over the quantum torus -/

variable (q : Rˣ) (c : L →+ L →+ ℤ)

/-- The generators `X v` act on a module over the quantum torus. -/
noncomputable def genEnd (M : ModuleCat.{v} (QTorus q c)) (v : L) :
    letI := Module.compHom M (algebraMap R (QTorus q c)); Module.End R M :=
  letI := Module.compHom M (algebraMap R (QTorus q c))
  { toFun := fun m => QTorus.basis q c v • m
    map_add' := smul_add _
    map_smul' := fun r m => by
      change QTorus.basis q c v • algebraMap R (QTorus q c) r • m =
        algebraMap R (QTorus q c) r • QTorus.basis q c v • m
      rw [← mul_smul, ← mul_smul, Algebra.commutes] }

/-- A module over the quantum torus as a local system: `(v, n)` acts as `q ^ n X v`. -/
noncomputable def toLoc : ModuleCat.{v} (QTorus q c) ⥤ TwLoc.{u, v} q c where
  obj M :=
    letI := Module.compHom M (algebraMap R (QTorus q c))
    { carrier := ModuleCat.of R M
      mon :=
        { toFun := fun a => ((q ^ a.fib : Rˣ) : R) • genEnd q c M a.base
          map_one' := by
            ext m
            change algebraMap R (QTorus q c) ((q ^ (0 : ℤ) : Rˣ) : R) •
              QTorus.basis q c 0 • (m : M) = m
            rw [(QTorus.isTorus q c).zero, zpow_zero, Units.val_one, map_one, one_smul, one_smul]
          map_mul' := fun a b => by
            ext m
            change algebraMap R (QTorus q c) ((q ^ (a.fib + b.fib + c a.base b.base) : Rˣ) : R) •
                QTorus.basis q c (a.base + b.base) • (m : M) =
              algebraMap R (QTorus q c) ((q ^ a.fib : Rˣ) : R) • QTorus.basis q c a.base •
                algebraMap R (QTorus q c) ((q ^ b.fib : Rˣ) : R) • QTorus.basis q c b.base • (m : M)
            simp only [← mul_smul]
            congr 1
            rw [← mul_assoc (QTorus.basis q c a.base), ← Algebra.commutes, mul_assoc,
              (QTorus.isTorus q c).mul, Algebra.smul_def, zpow_add, zpow_add, Units.val_mul,
              Units.val_mul, map_mul, map_mul]
            simp only [mul_assoc] }
      central := fun n m => by
        change algebraMap R (QTorus q c) ((q ^ n : Rˣ) : R) • QTorus.basis q c 0 • (m : M) =
          algebraMap R (QTorus q c) ((q ^ n : Rˣ) : R) • (m : M)
        rw [(QTorus.isTorus q c).zero, one_smul] }
  map {M N} f :=
    letI := Module.compHom M (algebraMap R (QTorus q c))
    letI := Module.compHom N (algebraMap R (QTorus q c))
    ⟨ModuleCat.ofHom (X := M) (Y := N)
      { toFun := f.hom
        map_add' := f.hom.map_add
        map_smul' := fun r m => f.hom.map_smul (algebraMap R (QTorus q c) r) m },
    fun a m => by
      change f.hom (algebraMap R (QTorus q c) _ • QTorus.basis q c a.base • (m : M)) =
        algebraMap R (QTorus q c) _ • QTorus.basis q c a.base • f.hom m
      rw [map_smul, map_smul]⟩
  map_id _ := rfl
  map_comp _ _ := rfl

instance : (toLoc.{u, v} q c).Faithful where
  map_injective {M N f g} h := by
    ext m
    exact congrArg (fun k : (toLoc q c).obj M ⟶ (toLoc q c).obj N => k.hom.hom m) h

instance : (toLoc.{u, v} q c).Full where
  map_surjective {M N} g := by
    let k : M → N := fun m => g.hom.hom m
    have kr : ∀ (r : R) m, k (algebraMap R (QTorus q c) r • m) =
      algebraMap R (QTorus q c) r • k m := fun r m => g.hom.hom.map_smul r m
    have kX : ∀ v m, k (QTorus.basis q c v • m) = QTorus.basis q c v • k m := by
      intro v m
      have h := g.comm ⟨v, 0⟩ m
      change k (algebraMap R (QTorus q c) ((q ^ (0 : ℤ) : Rˣ) : R) • QTorus.basis q c v • m) =
        algebraMap R (QTorus q c) ((q ^ (0 : ℤ) : Rˣ) : R) • QTorus.basis q c v • k m at h
      simpa using h
    have ks : ∀ (a : QTorus q c) m, k (a • m) = a • k m := by
      intro a m
      rw [← (QTorus.basis q c).linearCombination_repr a]
      induction (QTorus.basis q c).repr a using Finsupp.induction_linear with
      | zero => rw [map_zero, zero_smul, zero_smul]; exact g.hom.hom.map_zero
      | add f f' hf hf' =>
        rw [map_add, add_smul, add_smul, ← hf, ← hf']; exact g.hom.hom.map_add _ _
      | single v r =>
        rw [Finsupp.linearCombination_single, Algebra.smul_def, mul_smul, mul_smul, kr, kX]
    exact ⟨ModuleCat.ofHom { toFun := k, map_add' := g.hom.hom.map_add, map_smul' := ks }, rfl⟩

theorem TwLoc.isTorus {q : Rˣ} {c : L →+ L →+ ℤ} (N : TwLoc.{u, v} q c) :
    IsTorus q c fun v => N.mon ⟨v, 0⟩ where
  zero := map_one N.mon
  mul v w := by
    ext m
    rw [LinearMap.smul_apply, ← map_mul, N.mon_eq (_ * _)]
    simp

/-- The quantum torus acts on a local system: `X v` acts as the monodromy along `(v, 0)`. -/
noncomputable def act {q : Rˣ} {c : L →+ L →+ ℤ} (N : TwLoc.{u, v} q c) :
    QTorus q c →ₐ[R] Module.End R N.carrier := torusHom N.isTorus

theorem act_basis {q : Rˣ} {c : L →+ L →+ ℤ} (N : TwLoc.{u, v} q c) (v : L) :
    act N (QTorus.basis q c v) = N.mon ⟨v, 0⟩ := torusHom_basis N.isTorus v

instance : (toLoc.{u, v} q c).EssSurj where
  mem_essImage N := by
    have hr : ∀ (r : R) (m : N.carrier), act N (algebraMap R _ r) m = r • m := fun r m => by
      rw [AlgHom.commutes]; rfl
    letI := Module.compHom N.carrier (act N).toRingHom
    refine ⟨ModuleCat.of (QTorus q c) N.carrier, ⟨TwLoc.mkIso
      (M := (toLoc q c).obj (ModuleCat.of (QTorus q c) N.carrier))
      { toFun := fun m => m
        invFun := fun m => m
        map_add' := fun _ _ => rfl
        map_smul' := fun r m => ?_
        left_inv := fun _ => rfl
        right_inv := fun _ => rfl } fun a m => ?_⟩⟩
    · exact hr r m
    · change act N (algebraMap R _ ((q ^ a.fib : Rˣ) : R)) (act N (QTorus.basis q c a.base) m) =
        N.mon a m
      erw [hr, act_basis, N.mon_eq a]

instance toLoc_isEquivalence : (toLoc.{u, v} q c).IsEquivalence where

/-! ### All degrees -/

variable {Λ : Type*} [AddCommGroup Λ] (κ : Λ →+ Λ →+ ℤ)

/-- In degree `l` the line bundle has weight `κ l` over the classifying space of the torus. A family
of local systems is one on the stack if `q ^ κ l m` acts as `1` in degree `l`. -/
def IsAutomorphic : ObjectProperty (∀ _ : Λ, TwLoc.{u, v} q c) := fun M =>
  ∀ (l m : Λ) (x : (M l).carrier), ((q ^ κ l m : Rˣ) : R) • x = x

/-- The condition that the quantum moment map is trivial on a `Λ`-graded module over the quantum
torus: in degree `l` the scalar `q ^ κ l m` acts as `1`. -/
def IsSpectral : ObjectProperty (∀ _ : Λ, ModuleCat.{v} (QTorus q c)) := fun M =>
  ∀ (l m : Λ) (x : M l), algebraMap R (QTorus q c) ((q ^ κ l m : Rˣ) : R) • x = x

/-- **The correspondence**, from the spectral side to the automorphic side. -/
noncomputable def spectral :
    (IsSpectral.{u, v} q c κ).FullSubcategory ⥤ (IsAutomorphic.{u, v} q c κ).FullSubcategory :=
  ObjectProperty.lift _ ((IsSpectral q c κ).ι ⋙ Functor.pi fun _ => toLoc q c) fun M => M.property

instance : (Functor.pi fun _ : Λ => toLoc.{u, v} q c).IsEquivalence :=
  inferInstanceAs
    (Equivalence.pi fun _ : Λ => (toLoc.{u, v} q c).asEquivalence).functor.IsEquivalence

instance spectral_isEquivalence : (spectral.{u, v} q c κ).IsEquivalence where
  faithful :=
    have : ((IsSpectral q c κ).ι ⋙ Functor.pi fun _ : Λ => toLoc.{u, v} q c).Faithful :=
      Functor.Faithful.comp _ _
    Functor.Faithful.of_comp_iso (ObjectProperty.liftCompιIso _ _ _)
  full :=
    have : ((IsSpectral q c κ).ι ⋙ Functor.pi fun _ : Λ => toLoc.{u, v} q c).Full :=
      Functor.Full.comp _ _
    have : (IsAutomorphic.{u, v} q c κ).ι.Faithful := inferInstance
    Functor.Full.of_comp_faithful_iso (ObjectProperty.liftCompιIso _ _ _)
  essSurj := ⟨fun N => by
    let P := Functor.pi fun _ : Λ => toLoc.{u, v} q c
    obtain ⟨M, ⟨e⟩⟩ := Functor.EssSurj.mem_essImage (F := P) N.obj
    have hM : IsSpectral q c κ M := fun l m x => by
      have i := (Pi.isoApp e l)
      have h : i.hom.hom.hom (algebraMap R (QTorus q c) ((q ^ κ l m : Rˣ) : R) • x) =
          i.hom.hom.hom x :=
        (i.hom.hom.hom.map_smul ((q ^ κ l m : Rˣ) : R) x).trans (N.property l m _)
      have h2 := congrArg i.inv.hom.hom h
      have h3 : ∀ y, i.inv.hom.hom (i.hom.hom.hom y) = y := fun y =>
        congrArg (fun k : (toLoc q c).obj (M l) ⟶ (toLoc q c).obj (M l) => k.hom.hom y) i.hom_inv_id
      exact (h3 _).symm.trans (h2.trans (h3 _))
    exact ⟨⟨M, hM⟩, ⟨(IsAutomorphic q c κ).isoMk e⟩⟩⟩

/-- Hecke operators at a point: tensoring with the character `l₀` moves the degree by `l₀`. It keeps
the condition when `q ^ κ l₀ m = 1` for all `m`, in particular for every `l₀` at `q = 1`. -/
theorem IsSpectral.shift {q : Rˣ} {c : L →+ L →+ ℤ} {κ : Λ →+ Λ →+ ℤ}
    {M : ∀ _ : Λ, ModuleCat.{v} (QTorus q c)} (hM : IsSpectral q c κ M) {l₀ : Λ}
    (h : ∀ m, q ^ κ l₀ m = 1) : IsSpectral q c κ fun l => M (l - l₀) := fun l m x => by
  have e : q ^ κ l m = q ^ κ (l - l₀) m := by
    rw [map_sub, AddMonoidHom.sub_apply, zpow_sub, h m, inv_one, mul_one]
  rw [e]
  exact hM (l - l₀) m x

/-- The correspondence takes the Hecke operator to the translation of the degree. -/
theorem spectral_shift {q : Rˣ} {c : L →+ L →+ ℤ} {κ : Λ →+ Λ →+ ℤ}
    (M : (IsSpectral.{u, v} q c κ).FullSubcategory) {l₀ : Λ} (h : ∀ m, q ^ κ l₀ m = 1) :
    ((spectral q c κ).obj ⟨_, M.property.shift h⟩).obj =
      fun l => ((spectral q c κ).obj M).obj (l - l₀) := rfl

/-! ### The value at `q = 1` -/

/-- At `q = 1` the condition in each degree is empty. -/
theorem isSpectral_of_eq_one (M : ∀ _ : Λ, ModuleCat.{v} (QTorus (1 : Rˣ) c)) :
    IsSpectral 1 c κ M := fun l m x => by simp

theorem isTorus_single :
    IsTorus (1 : Rˣ) c fun v => (AddMonoidAlgebra.single v 1 : AddMonoidAlgebra R L) where
  zero := rfl
  mul v w := by simp [AddMonoidAlgebra.single_mul_single]

/-- At `q = 1` the quantum torus is the group algebra of `L`: the ring of functions on the torus
`Hom(L, 𝔾ₘ)` of local systems. -/
noncomputable def classicalEquiv : QTorus (1 : Rˣ) c ≃ₐ[R] AddMonoidAlgebra R L :=
  let g : Multiplicative L →* QTorus (1 : Rˣ) c :=
    { toFun := fun v => QTorus.basis 1 c v.toAdd
      map_one' := (QTorus.isTorus 1 c).zero
      map_mul' := fun v w => by simp [(QTorus.isTorus 1 c).mul] }
  AlgEquiv.ofAlgHom (torusHom (isTorus_single c)) (AddMonoidAlgebra.lift R (QTorus (1 : Rˣ) c) L g)
    (by ext v; simp [g, torusHom_basis])
    (AlgHom.toLinearMap_injective <| (QTorus.basis 1 c).ext fun v => by simp [g, torusHom_basis])

theorem classicalEquiv_basis (v : L) :
    classicalEquiv (R := R) c (QTorus.basis 1 c v) = AddMonoidAlgebra.single v 1 :=
  torusHom_basis (isTorus_single c) v

/-! ### Change of the ring -/

section BaseChange

variable {R' : Type*} [CommRing R'] (f : R →+* R')

/-- A homomorphism `f : R → R'` induces a map of the quantum tori. For example `f` can put
`q = 1`. -/
noncomputable def mapRing : QTorus q c →+* QTorus (Units.map f.toMonoidHom q) c :=
  letI : Algebra R (QTorus (Units.map f.toMonoidHom q) c) := Algebra.compHom _ f
  (torusHom (K := R) (Y := QTorus.basis (Units.map f.toMonoidHom q) c)
    { zero := (QTorus.isTorus _ c).zero
      mul := fun v w => by
        rw [(QTorus.isTorus _ c).mul, ← map_zpow]; rfl }).toRingHom

theorem mapRing_basis (v : L) :
    mapRing q c f (QTorus.basis q c v) = QTorus.basis (Units.map f.toMonoidHom q) c v :=
  letI : Algebra R (QTorus (Units.map f.toMonoidHom q) c) := Algebra.compHom _ f
  torusHom_basis (K := R) (Y := QTorus.basis (Units.map f.toMonoidHom q) c) _ v

theorem mapRing_algebraMap (r : R) :
    mapRing q c f (algebraMap R _ r) = algebraMap R' _ (f r) :=
  letI : Algebra R (QTorus (Units.map f.toMonoidHom q) c) := Algebra.compHom _ f
  (torusHom (K := R) (Y := QTorus.basis (Units.map f.toMonoidHom q) c) _).commutes r

end BaseChange

/-! ### What a torsion-free family remembers -/

/-- In a degree `l` with `q ^ κ l m ≠ 1` for some `m`, a family without torsion over `R` is zero. So
an object at `q = 1` in such a degree is not the limit of a torsion-free family. -/
theorem subsingleton_of_torsionFree {q : Rˣ} {c : L →+ L →+ ℤ} {κ : Λ →+ Λ →+ ℤ}
    {M : ∀ _ : Λ, ModuleCat.{v} (QTorus q c)} (hM : IsSpectral q c κ M) (l : Λ)
    (htf : ∀ (r : R) (x : M l), algebraMap R (QTorus q c) r • x = 0 → r = 0 ∨ x = 0)
    {m : Λ} (h : q ^ κ l m ≠ 1) : Subsingleton (M l) := by
  refine subsingleton_of_forall_eq 0 fun x => ?_
  have h1 := hM l m x
  refine (htf (((q ^ κ l m : Rˣ) : R) - 1) x ?_).resolve_left fun h2 => h ?_
  · rw [map_sub, sub_smul, h1, map_one, one_smul, sub_self]
  · exact Units.ext (sub_eq_zero.1 h2)

/-- **The topological correspondence for a torus.** For every unit `q` it is an equivalence. At
`q = 1` the quantum torus is the group algebra and no condition is left. In a degree `l` with
`q ^ κ l m ≠ 1` for some `m`, every torsion-free object vanishes. -/
-- Ref: [benzvi-nadler2016-betti]
theorem betti_correspondence :
    (spectral.{u, v} q c κ).IsEquivalence ∧
    Nonempty (QTorus (1 : Rˣ) c ≃ₐ[R] AddMonoidAlgebra R L) ∧
    (∀ M : ∀ _ : Λ, ModuleCat.{v} (QTorus (1 : Rˣ) c), IsSpectral 1 c κ M) ∧
    (∀ M : ∀ _ : Λ, ModuleCat.{v} (QTorus q c), IsSpectral q c κ M → ∀ l m : Λ, q ^ κ l m ≠ 1 →
      (∀ (r : R) (x : M l), algebraMap R (QTorus q c) r • x = 0 → r = 0 ∨ x = 0) →
      Subsingleton (M l)) :=
  ⟨inferInstance, ⟨classicalEquiv c⟩, isSpectral_of_eq_one c κ,
    fun _ hM l _ h htf => subsingleton_of_torsionFree hM l htf h⟩

end MathlibExt.BettiTorus
