import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic
import Mathlib.CategoryTheory.Monoidal.Functor
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.TensorProduct.Finiteness

/-!
# The fibre of a dualizable object is a finite module

Let `F : C ⥤ ModuleCat R` be a strong monoidal functor over a commutative ring. If an object `X` of `C`
has a dual, then `F X` has a finite dual basis: with `Σ xᵢ ⊗ yᵢ` the image of `1` under the coevaluation,
every `x` in `F X` is `Σ ⟨yᵢ, x⟩ xᵢ`. So `F X` is finitely generated and projective
(`finite_of_exactPairing`, `projective_of_exactPairing`). An object whose fibre is a free module on an
infinite basis has no dual (`not_exactPairing_of_infinite_basis`). For the Frobenius pairing of a Hopf
algebra this is Pareigis's theorem [pareigis1971].
-/

set_option autoImplicit false

namespace MathlibExt.DualizableFibre

open CategoryTheory MonoidalCategory Module

universe u v w

variable {R : Type w} [CommRing R]

/-- The element of `M` given by a tensor in `M ⊗ N`, a pairing `N ⊗ M → R` and `x`. -/
theorem exists_dual_basis {M N : ModuleCat.{w} R} (c : 𝟙_ (ModuleCat.{w} R) ⟶ M ⊗ N)
    (e : N ⊗ M ⟶ 𝟙_ (ModuleCat.{w} R))
    (h : c ▷ M ≫ (α_ M N M).hom ≫ M ◁ e = (λ_ M).hom ≫ (ρ_ M).inv) :
    ∃ (s : Finset (M × N)), ∀ x : M,
      ∑ p ∈ s, (e.hom (TensorProduct.tmul R p.2 x) : R) • p.1 = x := by
  obtain ⟨s, hs⟩ := TensorProduct.exists_finset (R := R) (M := M) (N := N) (c.hom (1 : R))
  refine ⟨s, fun x => ?_⟩
  have hx := congrArg (fun φ => (ρ_ M).hom.hom (φ.hom (TensorProduct.tmul R (1 : R) x))) h
  simp only [ModuleCat.hom_comp, LinearMap.comp_apply] at hx
  have h1 : (c ▷ M).hom (TensorProduct.tmul R (1 : R) x) = TensorProduct.tmul R (c.hom (1 : R)) x :=
    ModuleCat.MonoidalCategory.whiskerRight_apply c M _ _
  have h2 : (ρ_ M).hom.hom ((ρ_ M).inv.hom ((λ_ M).hom.hom (TensorProduct.tmul R (1 : R) x))) = x := by
    rw [← ModuleCat.comp_apply, Iso.inv_hom_id]
    exact (ModuleCat.MonoidalCategory.leftUnitor_hom_apply (1 : R) x).trans (one_smul R x)
  rw [h1, h2, hs, TensorProduct.sum_tmul, map_sum, map_sum, map_sum] at hx
  refine Eq.trans ?_ hx
  refine Finset.sum_congr rfl fun p _ => ?_
  exact (ModuleCat.MonoidalCategory.rightUnitor_hom_apply (M := M) p.1 _).symm

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] (F : C ⥤ ModuleCat.{w} R) [F.Monoidal]

theorem map_coevaluation_evaluation {X Y : C} (c : 𝟙_ C ⟶ X ⊗ Y) (e : Y ⊗ X ⟶ 𝟙_ C)
    (h : c ▷ X ≫ (α_ X Y X).hom ≫ X ◁ e = (λ_ X).hom ≫ (ρ_ X).inv) :
    (Functor.LaxMonoidal.ε F ≫ F.map c ≫ Functor.OplaxMonoidal.δ F X Y) ▷ F.obj X ≫
      (α_ _ _ _).hom ≫ F.obj X ◁ (Functor.LaxMonoidal.μ F Y X ≫ F.map e ≫
        Functor.OplaxMonoidal.η F) = (λ_ (F.obj X)).hom ≫ (ρ_ (F.obj X)).inv := by
  have h' : (λ_ X).inv ≫ c ▷ X ≫ (α_ X Y X).hom ≫ X ◁ e ≫ (ρ_ X).hom = 𝟙 X := by
    have := congrArg (fun φ => (λ_ X).inv ≫ φ ≫ (ρ_ X).hom) h
    simpa only [Category.assoc, Iso.inv_hom_id, Category.comp_id, Iso.inv_hom_id_assoc] using this
  have := congrArg F.map h'
  simp only [Functor.map_comp, Functor.Monoidal.map_whiskerLeft,
    Functor.Monoidal.map_whiskerRight, Functor.Monoidal.map_leftUnitor_inv,
    Functor.Monoidal.map_rightUnitor, Functor.Monoidal.map_associator] at this
  rw [CategoryTheory.Functor.map_id] at this
  rw [← cancel_epi (λ_ (F.obj X)).inv, ← cancel_mono (ρ_ (F.obj X)).hom]
  simp only [Category.assoc, Iso.inv_hom_id, Iso.inv_hom_id_assoc]
  rw [← this]
  simp only [MonoidalCategory.comp_whiskerRight, MonoidalCategory.whiskerLeft_comp,
    Category.assoc, Functor.Monoidal.μ_δ_assoc]

/-- A dual gives the fibre a finite dual basis. -/
theorem exists_fibre_dual_basis (X Y : C) [ExactPairing X Y] :
    ∃ (s : Finset (F.obj X × F.obj Y)) (e : F.obj Y → Dual R (F.obj X)),
      ∀ x : F.obj X, ∑ p ∈ s, e p.2 x • p.1 = x := by
  let e' := Functor.LaxMonoidal.μ F Y X ≫ F.map (ε_ X Y) ≫ Functor.OplaxMonoidal.η F
  obtain ⟨s, hs⟩ := exists_dual_basis _ e'
    (map_coevaluation_evaluation F (η_ X Y) (ε_ X Y) (ExactPairing.evaluation_coevaluation X Y))
  exact ⟨s, fun y => e'.hom ∘ₗ TensorProduct.mk R (F.obj Y) (F.obj X) y, hs⟩

/-- **The fibre of an object with a dual is finitely generated.** -/
theorem finite_of_exactPairing (X Y : C) [ExactPairing X Y] : Module.Finite R (F.obj X) := by
  obtain ⟨s, e, h⟩ := exists_fibre_dual_basis F X Y
  refine Module.Finite.of_surjective (Fintype.linearCombination R fun p : s => p.1.1)
    fun x => ⟨fun p => e p.1.2 x, ?_⟩
  rw [Fintype.linearCombination_apply]
  exact (Finset.sum_coe_sort s fun p => e p.2 x • p.1).trans (h x)

/-- **The fibre of an object with a dual is projective.** -/
theorem projective_of_exactPairing (X Y : C) [ExactPairing X Y] : Module.Projective R (F.obj X) := by
  obtain ⟨s, e, h⟩ := exists_fibre_dual_basis F X Y
  refine Module.Projective.of_split (LinearMap.pi fun p => e p.1.2)
    (Fintype.linearCombination R fun p : s => p.1.1) (LinearMap.ext fun x => ?_)
  simp only [LinearMap.comp_apply, Fintype.linearCombination_apply, LinearMap.pi_apply, LinearMap.id_apply]
  exact (Finset.sum_coe_sort s fun p => e p.2 x • p.1).trans (h x)

/-- **An object whose fibre has an infinite basis has no dual.** -/
theorem not_exactPairing_of_infinite_basis [Nontrivial R] (X Y : C) {ι : Type*} [Infinite ι]
    (b : Basis ι R (F.obj X)) : IsEmpty (ExactPairing X Y) := by
  refine ⟨fun h => ?_⟩
  haveI := finite_of_exactPairing F X Y
  exact not_finite_iff_infinite.mpr ‹Infinite ι› (Module.Finite.finite_basis b)

end MathlibExt.DualizableFibre
