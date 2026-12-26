import MathlibExt.FibreCoend
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.Algebra.Homology.ShortComplex.Abelian
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat

/-!
# Exact fibre functors

`FibreFunctor.IsExact` says that a fibre functor on an abelian `R`-linear category is linear and exact.
The pairs `(Z, z)` with `z ∈ F Z` then form a cofiltered category: two pairs are dominated by their direct
sum (`exists_biprod`), and morphisms that agree on `z` are equalised by a kernel (`exists_equalize`).
-/

set_option autoImplicit false

namespace MathlibExt.FibreCoend

open CategoryTheory MonoidalCategory Limits TensorProduct Module

universe w v u

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C] [Abelian C]
  [Linear R C] (F : FibreFunctor.{w, v, u} R C)

/-- The fibre functor is linear and exact. -/
structure FibreFunctor.IsExact : Prop where
  map_add : ∀ {X Y : C} (f g : X ⟶ Y) (x : F.obj X), F.map (f + g) x = F.map f x + F.map g x
  map_smul : ∀ {X Y : C} (r : R) (f : X ⟶ Y) (x : F.obj X), F.map (r • f) x = r • F.map f x
  exact : ∀ S : ShortComplex C, S.Exact → Function.Exact (F.map S.f) (F.map S.g)

variable {F}

namespace FibreFunctor.IsExact

variable (hF : F.IsExact)

include hF

theorem map_zero {X Y : C} (x : F.obj X) : F.map (0 : X ⟶ Y) x = 0 := by
  have h := hF.map_smul (0 : R) (0 : X ⟶ Y) x
  rwa [zero_smul, zero_smul] at h

theorem map_neg {X Y : C} (f : X ⟶ Y) (x : F.obj X) : F.map (-f) x = -F.map f x := by
  have h := hF.map_add f (-f) x
  rw [add_neg_cancel, hF.map_zero] at h
  exact (neg_eq_of_add_eq_zero_right h.symm).symm

theorem map_sub {X Y : C} (f g : X ⟶ Y) (x : F.obj X) : F.map (f - g) x = F.map f x - F.map g x := by
  rw [sub_eq_add_neg, hF.map_add, hF.map_neg, sub_eq_add_neg]

theorem exists_kernel {X Y : C} (f : X ⟶ Y) {x : F.obj X} (hx : F.map f x = 0) :
    ∃ k, F.map (kernel.ι f) k = x :=
  (hF.exact (ShortComplex.mk (kernel.ι f) f (kernel.condition f))
    (ShortComplex.exact_of_f_is_kernel _ (kernelIsKernel f)) x).1 hx

theorem injective {X Y : C} (f : X ⟶ Y) [Mono f] : Function.Injective (F.map f) := by
  have h := hF.exact (ShortComplex.mk (0 : X ⟶ X) f zero_comp)
    ((ShortComplex.exact_iff_mono _ rfl).2 ‹_›)
  refine (injective_iff_map_eq_zero _).2 fun x hx => ?_
  obtain ⟨y, hy⟩ := (h x).1 hx
  rw [← hy]
  exact hF.map_zero y

theorem surjective {X Y : C} (f : X ⟶ Y) [Epi f] : Function.Surjective (F.map f) := fun y =>
  (hF.exact (ShortComplex.mk f (0 : Y ⟶ Y) comp_zero)
    ((ShortComplex.exact_iff_epi _ rfl).2 ‹_›) y).1 (hF.map_zero y)

/-- Two vectors come from one vector of the direct sum. -/
theorem exists_biprod {X Y : C} (x : F.obj X) (y : F.obj Y) : ∃ z : F.obj (X ⊞ Y),
    F.map biprod.fst z = x ∧ F.map biprod.snd z = y := by
  refine ⟨F.map biprod.inl x + F.map biprod.inr y, ?_, ?_⟩ <;>
    simp [← F.map_comp, F.map_id, hF.map_zero]

/-- Finitely many pairs of morphisms that agree on `z` are equalised by one morphism whose image
contains `z`. The pairs are given under a condition `P i`. -/
theorem exists_equalize {Z : C} (z : F.obj Z) {ι : Type*} (S : Finset ι) (P : ι → Prop) (X : ι → C)
    (a b : ∀ i, P i → (Z ⟶ X i)) (h : ∀ i hi, i ∈ S → F.map (a i hi) z = F.map (b i hi) z) :
    ∃ (W : C) (p : W ⟶ Z) (w : F.obj W), F.map p w = z ∧ ∀ i hi, i ∈ S → p ≫ a i hi = p ≫ b i hi := by
  induction S using Finset.cons_induction with
  | empty => exact ⟨Z, 𝟙 Z, z, F.map_id _ _, by simp⟩
  | cons i S hS ih =>
    obtain ⟨W, p, w, hw, hp⟩ := ih fun j hj hjS => h j hj (Finset.mem_cons_of_mem hjS)
    by_cases hi : P i
    · obtain ⟨k, hk⟩ := hF.exists_kernel (p ≫ a i hi - p ≫ b i hi) (x := w) (by
        rw [hF.map_sub, F.map_comp, F.map_comp, hw, h i hi (Finset.mem_cons_self i S), sub_self])
      refine ⟨kernel (p ≫ a i hi - p ≫ b i hi), kernel.ι (p ≫ a i hi - p ≫ b i hi) ≫ p, k,
        by rw [F.map_comp, hk, hw], fun j hj hjS => ?_⟩
      rcases Finset.mem_cons.1 hjS with rfl | hjS
      · have hk := kernel.condition (p ≫ a j hj - p ≫ b j hj)
        rw [Preadditive.comp_sub] at hk
        rw [Category.assoc, Category.assoc]
        exact sub_eq_zero.1 hk
      · rw [Category.assoc, Category.assoc, hp j hj hjS]
    · refine ⟨W, p, w, hw, fun j hj hjS => ?_⟩
      rcases Finset.mem_cons.1 hjS with rfl | hjS
      · exact absurd hj hi
      · exact hp j hj hjS

end FibreFunctor.IsExact

end MathlibExt.FibreCoend
