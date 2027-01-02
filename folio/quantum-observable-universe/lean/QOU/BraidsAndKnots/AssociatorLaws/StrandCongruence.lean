import QOU.BraidsAndKnots.AssociatorLaws.Formal
import QOU.BraidsAndKnots.AssociatorLaws.Hexagon
import HeckeTemperleyLieb.BraidedTensorPowerAction

/-!
# The braids of a deformed category agree with permutations modulo the deformation ideal

Bean `qou-kzjb`. Let `C` be a symmetric category, `Deformed F` its deformation by an associator, and
`J` a tensor ideal of `C`. The strand crossings of `X^{⊗(n+1)}` (`BraidedTensorPowerAction.cross`)
can be formed in both categories, on the same object.

* `cross_sub_mem`: if the deformed associativity and braiding agree with those of `C` modulo `J`, so
  does every crossing.
* `formal_assoc_sub_mem`, `formal_braid_sub_mem`: this holds for a formal associator, whose
  constant term is `1`.

Base ring (§7c): none for `cross_sub_mem`, a `ℚ`-linear category for a formal associator.
Sorry-free.

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-/

universe v u w

namespace QOU.KZ.AssociatorLaws

open CategoryTheory MonoidalCategory QOU.BraidsAndKnots.RationalAssociator
open QOU.HeckeTemperleyLieb.BraidedTensorPowerAction

section Ideal

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C]

namespace NilIdeal

variable (J : NilIdeal C)

theorem comp_congr {X Y Z : C} {f f' : X ⟶ Y} {g g' : Y ⟶ Z} (hf : f - f' ∈ J.J X Y)
    (hg : g - g' ∈ J.J Y Z) : f ≫ g - f' ≫ g' ∈ J.J X Z := by
  have h : f ≫ g - f' ≫ g' = (f - f') ≫ g + f' ≫ (g - g') := by
    rw [Preadditive.sub_comp, Preadditive.comp_sub]; abel
  rw [h]
  exact add_mem (J.comp_right g hf) (J.comp_left f' hg)

theorem inv_congr {X Y : C} {f f' : X ≅ Y} (h : f.hom - f'.hom ∈ J.J X Y) :
    f.inv - f'.inv ∈ J.J Y X := by
  have e : f.inv - f'.inv = -(f.inv ≫ (f.hom - f'.hom) ≫ f'.inv) := by
    simp
  rw [e]
  exact neg_mem (J.comp_left _ (J.comp_right _ h))

theorem self_congr {X Y : C} (f : X ⟶ Y) : f - f ∈ J.J X Y := by
  rw [sub_self]; exact zero_mem _

end NilIdeal

variable [MonoidalPreadditive C] [SymmetricCategory C] {Ψ : CatAssociator C} {I : InfBraiding C}

set_option smartUnfolding false in
/-- The strand powers of the deformed category are those of `C`. -/
theorem strandPow_deformed (F : AdmFamily Ψ I) (X : C) (n : ℕ) :
    strandPow (C := Deformed F) X n = strandPow (C := C) X n := rfl

set_option smartUnfolding false in
/-- **The crossing of the strands `i`, `i + 1` in the deformed category**, as an automorphism of the
strand power in `C`. -/
def deformedCross (F : AdmFamily Ψ I) (X : C) (n : ℕ) (i : Fin n) :
    strandPow (C := C) X (n + 1) ≅ strandPow (C := C) X (n + 1) :=
  Iso.mk (C := C) (cross (C := Deformed F) X n i).hom (cross (C := Deformed F) X n i).inv
    (cross (C := Deformed F) X n i).hom_inv_id (cross (C := Deformed F) X n i).inv_hom_id

set_option smartUnfolding false in
theorem deformedCross_zero (F : AdmFamily Ψ I) (X : C) (n : ℕ) :
    (deformedCross F X (n + 1) 0).hom = (F.assoc X X (strandPow X n)).inv ≫
      (AdmFamily.braid F X X).hom ▷ strandPow X n ≫ (F.assoc X X (strandPow X n)).hom := rfl

set_option smartUnfolding false in
theorem deformedCross_succ (F : AdmFamily Ψ I) (X : C) (n : ℕ) (i : Fin n) :
    (deformedCross F X (n + 1) i.succ).hom = X ◁ (deformedCross F X n i).hom := rfl

set_option smartUnfolding false in
theorem deformedCross_comm (F : AdmFamily Ψ I) (X : C) (n : ℕ) (i j : Fin n)
    (h : (i : ℕ) + 2 ≤ j) : (deformedCross F X n i).hom ≫ (deformedCross F X n j).hom =
      (deformedCross F X n j).hom ≫ (deformedCross F X n i).hom :=
  cross_comm (C := Deformed F) X n i j h

set_option smartUnfolding false in
theorem deformedCross_braid (F : AdmFamily Ψ I) (X : C) (n : ℕ) (i j : Fin n)
    (h : (i : ℕ) + 1 = j) :
    (deformedCross F X n i).hom ≫ (deformedCross F X n j).hom ≫ (deformedCross F X n i).hom =
      (deformedCross F X n j).hom ≫ (deformedCross F X n i).hom ≫ (deformedCross F X n j).hom :=
  cross_braid (C := Deformed F) X n i j h

/-- **The crossings agree modulo the ideal.** -/
theorem cross_sub_mem (F : AdmFamily Ψ I) (J : NilIdeal C)
    (hα : ∀ X Y Z : C, (F.assoc X Y Z).hom - (α_ X Y Z).hom ∈ J.J _ _)
    (hβ : ∀ X Y : C, (AdmFamily.braid F X Y).hom - (β_ X Y).hom ∈ J.J _ _) (X : C) :
    ∀ (n : ℕ) (i : Fin n), (deformedCross F X n i).hom - (cross X n i).hom ∈ J.J _ _
  | 0, i => i.elim0
  | n + 1, i => by
    rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨i, rfl⟩
    · rw [deformedCross_zero, cross_zero, headCross_hom]
      refine J.comp_congr (J.inv_congr (hα _ _ _)) (J.comp_congr ?_ (hα _ _ _))
      have := J.whisker_right (strandPow X n) (hβ X X)
      rwa [show ∀ (P Q R : C) (f g : P ⟶ Q), (f - g) ▷ R = f ▷ R - g ▷ R from
        fun P Q R f g => ((tensoringRight C).obj R).map_sub] at this
    · rw [deformedCross_succ, cross_succ]
      have := J.whisker_left X (cross_sub_mem F J hα hβ X n i)
      rwa [show ∀ (P Q : C) (f g : P ⟶ Q), X ◁ (f - g) = X ◁ f - X ◁ g from
        fun P Q f g => ((tensoringLeft C).obj X).map_sub] at this

end Ideal

section Formal

variable {C : Type u} [Category.{v} C] [Preadditive C] [Linear ℚ C] [MonoidalCategory C]

/-- A polynomial at elements of the ideal agrees with its constant term modulo the ideal. -/
theorem eval_sub_mem (J : NilIdeal C) {X : C} {A B : End X} (hA : A.asHom ∈ J.J X X)
    (hB : B.asHom ∈ J.J X X) (p : FreeAlgebra ℚ (Fin 2)) :
    (eval A B p - eval (0 : End X) 0 p).asHom ∈ J.J X X := by
  induction p using FreeAlgebra.induction with
  | grade0 r => rw [AlgHom.commutes, AlgHom.commutes, sub_self]; exact zero_mem (J.J X X)
  | grade1 i => fin_cases i <;> simpa [eval]
  | mul p q hp hq => rw [map_mul, map_mul]; exact J.comp_congr hq hp
  | add p q hp hq => rw [map_add, map_add, add_sub_add_comm]; exact add_mem (S := AddSubgroup (X ⟶ X)) hp hq

variable [MonoidalPreadditive C] [SymmetricCategory C] {N : ℕ} {E Φ : FreeAlgebra ℚ (Fin 2)}
  (hE : FreeAlgebra.algebraMapInv E = 1) (hΦ : AssocU4 N E Φ) (I : InfBraiding C) (J : NilIdeal C)
  (hJ : ∀ X : C, WordsVanish (R := End X) N
    ((J.J X X).comap (AddMonoidHom.mk' End.asHom fun _ _ => rfl)))
  (ht : ∀ X Y : C, (I.t X Y).asHom ∈ J.J (X ⊗ Y) (X ⊗ Y))

theorem formal_assoc_sub_mem (X Y Z : C) :
    ((AdmFamily.formal hE hΦ I J hJ ht).assoc X Y Z).hom - (α_ X Y Z).hom ∈ J.J _ _ := by
  have h := eval_sub_mem J (AdmFamily.t12_mem (AdmFamily.formal hE hΦ I J hJ ht) X Y Z)
    (AdmFamily.t23_mem (AdmFamily.formal hE hΦ I J hJ ht) X Y Z) Φ
  rw [formal_commute hΦ (hJ _) (zero_mem _) (zero_mem _) (Commute.refl _)] at h
  have := J.comp_congr h (J.self_congr (α_ X Y Z).hom)
  rwa [show End.homEquiv.toFun (1 : End ((X ⊗ Y) ⊗ Z)) = 𝟙 _ from rfl, Category.id_comp] at this

theorem formal_braid_sub_mem (X Y : C) :
    ((AdmFamily.formal hE hΦ I J hJ ht).braid X Y).hom - (β_ X Y).hom ∈ J.J _ _ := by
  have h := eval_sub_mem J (neg_mem (ht X Y)) (zero_mem _) E
  rw [eval_zero_zero, hE, map_one] at h
  have := J.comp_congr h (J.self_congr (β_ X Y).hom)
  rwa [show End.homEquiv.toFun (1 : End (X ⊗ Y)) = 𝟙 _ from rfl, Category.id_comp] at this

/-- **The crossings of a formal deformation agree with those of `C`** modulo the ideal. -/
theorem formal_cross_sub_mem (X : C) (n : ℕ) (i : Fin n) :
    (deformedCross (AdmFamily.formal hE hΦ I J hJ ht) X n i).hom - (cross X n i).hom ∈ J.J _ _ :=
  cross_sub_mem _ J (formal_assoc_sub_mem hE hΦ I J hJ ht) (formal_braid_sub_mem hE hΦ I J hJ ht)
    X n i

end Formal

end QOU.KZ.AssociatorLaws
