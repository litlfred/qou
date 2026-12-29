/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Closed
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.Category.ModuleCat.Products
import Mathlib.Algebra.Category.ModuleCat.EpiMono
import Mathlib.CategoryTheory.Preadditive.AdditiveFunctor
import Mathlib.CategoryTheory.Preadditive.Biproducts
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.CategoryTheory.Simple
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.RingTheory.Ideal.Quotient.Basic

/-!
# Eigenobjects: the eigenvalue is determined, and skyscrapers give simple eigenobjects

Let a family of functors `T j` act on an object `M` with `T j M ≅ M ^ n j`, naturally in `j` for matrices `A f`.

* `eigenvalue_unique`: if every endomorphism of `M` is a scalar, in one way, then the matrices are determined by `M` and the
  `T j` up to a change of basis.
* `skyscraper_eigen`: an equivalence `L` with the modules over a commutative ring `S` that carries `T E` to `E ⊗ -` sends
  `S ⧸ m` back to an object `M` with `T E M ≅ M ^ r`, where `r` is the rank of the fibre of `E` at `m`.
* `skyscraper_simple`, `skyscraper_injective`: this `M` is simple, and different maximal ideals give different objects.
-/

set_option autoImplicit false

namespace CategoryTheory.Eigenobject

open Limits MonoidalCategory

universe v u w

section Eigenvalue

variable {R : Type*} [CommRing R] {D : Type u} [Category.{v} D] [Preadditive D] [Linear R D] [HasFiniteBiproducts D]

/-- The map between two powers of `M` with scalar entries. -/
noncomputable def scalarMap (M : D) {m n : ℕ} (A : Fin m → Fin n → R) : (⨁ fun _ : Fin m => M) ⟶ ⨁ fun _ : Fin n => M :=
  biproduct.matrix fun i j => A i j • 𝟙 M

/-- The composite of two maps with scalar entries has the product of the entries. -/
theorem scalarMap_comp (M : D) {l m n : ℕ} (A : Fin l → Fin m → R) (B : Fin m → Fin n → R) :
    scalarMap M A ≫ scalarMap M B = scalarMap M fun i k => ∑ j, A i j * B j k := by
  refine biproduct.hom_ext' _ _ fun i => biproduct.hom_ext _ _ fun k => ?_
  simp only [scalarMap, Category.assoc, biproduct.matrix_π, biproduct.ι_matrix_assoc, biproduct.lift_desc, biproduct.ι_desc,
    Linear.smul_comp, Linear.comp_smul, Category.comp_id, smul_smul, Finset.sum_smul]
  exact Finset.sum_congr rfl fun j _ => by rw [mul_comm]

variable {M : D} (hM : Function.Bijective fun r : R => r • 𝟙 M)

include hM

theorem scalarMap_injective {m n : ℕ} : Function.Injective (scalarMap (R := R) M (m := m) (n := n)) := fun A B h =>
  funext fun i => funext fun j => hM.1 (by
    have := congrArg (fun f => biproduct.ι (fun _ : Fin m => M) i ≫ f ≫ biproduct.π (fun _ : Fin n => M) j) h
    simpa [scalarMap] using this)

theorem scalarMap_surjective {m n : ℕ} : Function.Surjective (scalarMap (R := R) M (m := m) (n := n)) := fun f => by
  choose A hA using fun (i : Fin m) (j : Fin n) =>
    hM.2 (biproduct.ι (fun _ : Fin m => M) i ≫ f ≫ biproduct.π (fun _ : Fin n => M) j)
  refine ⟨A, biproduct.hom_ext' _ _ fun i => biproduct.hom_ext _ _ fun j => ?_⟩
  simpa [scalarMap] using hA i j

theorem scalarMap_one {n : ℕ} : scalarMap (R := R) M (fun i j : Fin n => if i = j then 1 else 0) = 𝟙 _ := by
  refine biproduct.hom_ext' _ _ fun i => biproduct.hom_ext _ _ fun j => ?_
  by_cases h : i = j
  · subst h; simp [scalarMap]
  · simp [scalarMap, h, biproduct.ι_π_ne _ h]

/-- **The eigenvalue is determined by the eigenobject.** Let `N j` be a family of objects, functorial in `j`, with two natural
isomorphisms to powers of `M`, for matrices `A` and `A'`. If the endomorphisms of `M` are exactly the scalars, then there are
matrices `U j` and `W j`, inverse to each other, that carry `A` to `A'`. -/
theorem eigenvalue_unique {J : Type*} [Category J] (N : J ⥤ D) (n n' : J → ℕ)
    (A : ∀ {i j : J}, (i ⟶ j) → Fin (n i) → Fin (n j) → R) (A' : ∀ {i j : J}, (i ⟶ j) → Fin (n' i) → Fin (n' j) → R)
    (e : ∀ j, N.obj j ≅ ⨁ fun _ : Fin (n j) => M) (e' : ∀ j, N.obj j ≅ ⨁ fun _ : Fin (n' j) => M)
    (he : ∀ {i j : J} (f : i ⟶ j), N.map f ≫ (e j).hom = (e i).hom ≫ scalarMap M (A f))
    (he' : ∀ {i j : J} (f : i ⟶ j), N.map f ≫ (e' j).hom = (e' i).hom ≫ scalarMap M (A' f)) :
    ∃ (U : ∀ j, Fin (n j) → Fin (n' j) → R) (W : ∀ j, Fin (n' j) → Fin (n j) → R),
      (∀ j i k, ∑ l, U j i l * W j l k = if i = k then 1 else 0) ∧
      (∀ j i k, ∑ l, W j i l * U j l k = if i = k then 1 else 0) ∧
      ∀ {i j : J} (f : i ⟶ j) a c, ∑ b, A f a b * U j b c = ∑ b, U i a b * A' f b c := by
  choose U hU using fun j => scalarMap_surjective hM ((e j).inv ≫ (e' j).hom)
  choose W hW using fun j => scalarMap_surjective hM ((e' j).inv ≫ (e j).hom)
  refine ⟨U, W, fun j i k => ?_, fun j i k => ?_, fun {i j} f a c => ?_⟩
  · refine congrFun (congrFun (scalarMap_injective hM (a₁ := fun i k => ∑ l, U j i l * W j l k)
      (a₂ := fun i k => if i = k then 1 else 0) ?_) i) k
    rw [← scalarMap_comp, hU, hW, scalarMap_one hM]; simp
  · refine congrFun (congrFun (scalarMap_injective hM (a₁ := fun i k => ∑ l, W j i l * U j l k)
      (a₂ := fun i k => if i = k then 1 else 0) ?_) i) k
    rw [← scalarMap_comp, hU, hW, scalarMap_one hM]; simp
  · refine congrFun (congrFun (scalarMap_injective hM (a₁ := fun a c => ∑ b, A f a b * U j b c)
      (a₂ := fun a c => ∑ b, U i a b * A' f b c) ?_) a) c
    rw [← scalarMap_comp, ← scalarMap_comp, hU, hU, ← cancel_epi (e i).hom, ← Category.assoc, ← he]
    simp [he']

end Eigenvalue

section Skyscraper

variable {S : Type u} [CommRing S] (m : Ideal S)

/-- The module of functions at the point `m`. -/
abbrev sky : ModuleCat.{u} S := ModuleCat.of S (S ⧸ m)

/-- A nonzero submodule of `S ⧸ m` is everything, for `m` maximal. -/
theorem sky_iso_of_mono [hm : m.IsMaximal] {X : ModuleCat.{u} S} (f : X ⟶ sky m) [Mono f] (h : f ≠ 0) : IsIso f := by
  letI := Ideal.Quotient.field m
  have hi : Function.Injective f := (ModuleCat.mono_iff_injective f).1 inferInstance
  obtain ⟨x, hx⟩ : ∃ x, f x ≠ 0 := by
    by_contra hc
    push_neg at hc
    exact h (ModuleCat.hom_ext (LinearMap.ext hc))
  have hs : Function.Surjective f := fun y => by
    obtain ⟨a, ha⟩ := Ideal.Quotient.mk_surjective (y * (f x)⁻¹)
    refine ⟨a • x, ?_⟩
    rw [map_smul, Algebra.smul_def, Ideal.Quotient.algebraMap_eq, ha, mul_assoc, inv_mul_cancel₀ hx, mul_one]
  exact (LinearEquiv.ofBijective f.hom ⟨hi, hs⟩).toModuleIso.isIso_hom

variable {D : Type w} [Category.{v} D] [Preadditive D] (L : D ≌ ModuleCat.{u} S)

/-- The object of `D` that corresponds to the point `m`. -/
def eigen : D := L.inverse.obj (sky m)

/-- Its image under the equivalence. -/
def eigenIso : L.functor.obj (eigen m L) ≅ sky m := L.counitIso.app _

/-- **The object of a point is simple.** -/
theorem skyscraper_simple [L.functor.Additive] [m.IsMaximal] : Simple (eigen m L) where
  mono_isIso_iff_nonzero {Y} f _ := by
    constructor
    · rintro hf rfl
      have h0 : 𝟙 (eigen m L) = 0 := by
        rw [← IsIso.inv_hom_id (0 : Y ⟶ eigen m L), comp_zero]
      have h1 : 𝟙 (sky m) = 0 := by
        rw [← (eigenIso m L).inv_hom_id, ← Category.id_comp (eigenIso m L).hom, ← L.functor.map_id, h0, L.functor.map_zero,
          zero_comp, comp_zero]
      have h2 : (1 : S ⧸ m) = 0 := congrArg (fun g : sky m ⟶ sky m => g (1 : S ⧸ m)) h1
      exact Ideal.IsMaximal.ne_top ‹_› ((Ideal.eq_top_iff_one m).2 (Ideal.Quotient.eq_zero_iff_mem.1 (h2 : Ideal.Quotient.mk m 1 = 0)))
    · intro hf
      have : IsIso (L.functor.map f ≫ (eigenIso m L).hom) := sky_iso_of_mono m _ fun h =>
        hf (L.functor.map_injective (by rw [L.functor.map_zero, ← cancel_mono (eigenIso m L).hom, h, zero_comp]))
      have : IsIso (L.functor.map f) := IsIso.of_isIso_comp_right _ (eigenIso m L).hom
      exact isIso_of_reflects_iso f L.functor

/-- **Different points give different objects.** -/
theorem skyscraper_injective {m m' : Ideal S} (i : eigen m L ≅ eigen m' L) : m = m' := by
  have j : sky m ≅ sky m' := (eigenIso m L).symm ≪≫ L.functor.mapIso i ≪≫ eigenIso m' L
  have key : ∀ {n n' : Ideal S}, (sky n ≅ sky n') → n ≤ n' := fun {n n'} k a ha => by
    obtain ⟨y, hy⟩ := k.toLinearEquiv.surjective (1 : S ⧸ n')
    have hz : a • y = 0 := by
      obtain ⟨c, rfl⟩ := Ideal.Quotient.mk_surjective y
      exact Ideal.Quotient.eq_zero_iff_mem.2 (n.mul_mem_right c ha)
    have h1 : a • (1 : S ⧸ n') = 0 := by rw [← hy, ← map_smul, hz, map_zero]
    exact Ideal.Quotient.eq_zero_iff_mem.1 (by simpa [Algebra.smul_def] using h1)
  exact le_antisymm (key j) (key j.symm)

/-- **The object of a point is an eigenobject.** Let `T` act on `D`, and let `L` carry it to `E ⊗ -`. If the fibre of `E` at `m`
has a basis of `r` elements over `S ⧸ m`, then `T` sends the object of `m` to its `r`-th power. -/
theorem skyscraper_eigen [HasFiniteBiproducts D] [L.functor.Additive] (T : D ⥤ D) (E : ModuleCat.{u} S)
    (lin : T ⋙ L.functor ≅ L.functor ⋙ tensorLeft E) {r : ℕ}
    (b : Module.Basis (Fin r) (S ⧸ m) (TensorProduct S (S ⧸ m) E)) :
    Nonempty (T.obj (eigen m L) ≅ ⨁ fun _ : Fin r => eigen m L) := by
  have : HasFiniteBiproducts (ModuleCat.{u} S) := HasFiniteBiproducts.of_hasFiniteProducts
  have e1 : E ⊗ sky m ≅ ModuleCat.of S (Fin r → S ⧸ m) :=
    ((TensorProduct.comm S E (S ⧸ m)).trans (b.equivFun.restrictScalars S)).toModuleIso
  have e2 : ModuleCat.of S (Fin r → S ⧸ m) ≅ ⨁ fun _ : Fin r => sky m :=
    (ModuleCat.piIsoPi fun _ : Fin r => sky m).symm ≪≫ (biproduct.isoProduct _).symm
  exact ⟨L.functor.preimageIso (lin.app _ ≪≫ whiskerLeftIso E (eigenIso m L) ≪≫ e1 ≪≫ e2 ≪≫
    biproduct.mapIso (fun _ => (eigenIso m L).symm) ≪≫ (L.functor.mapBiproduct fun _ : Fin r => eigen m L).symm)⟩

/-- **Eigenobjects from points.** An additive equivalence `L` of `D` with the modules over `S` gives, for each maximal ideal
`m`, a simple object of `D`. It is an eigenobject of every functor that `L` carries to `E ⊗ -` for a module `E` whose fibre at
`m` has a finite basis, and different maximal ideals give objects that are not isomorphic. -/
theorem skyscraper_eigenobject [HasFiniteBiproducts D] [L.functor.Additive] :
    (∀ m : Ideal S, m.IsMaximal → Simple (eigen m L)) ∧
    (∀ (m : Ideal S) (T : D ⥤ D) (E : ModuleCat.{u} S), (T ⋙ L.functor ≅ L.functor ⋙ tensorLeft E) → ∀ {r : ℕ},
      Module.Basis (Fin r) (S ⧸ m) (TensorProduct S (S ⧸ m) E) → Nonempty (T.obj (eigen m L) ≅ ⨁ fun _ : Fin r => eigen m L)) ∧
    ∀ m m' : Ideal S, (eigen m L ≅ eigen m' L) → m = m' :=
  ⟨fun m _ => skyscraper_simple m L, fun m T E lin _ b => skyscraper_eigen m L T E lin b, fun _ _ i => skyscraper_injective L i⟩

end Skyscraper

end CategoryTheory.Eigenobject
