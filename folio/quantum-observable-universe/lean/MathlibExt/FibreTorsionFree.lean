import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic
import Mathlib.CategoryTheory.Monoidal.Functor
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.LinearAlgebra.TensorProduct.Basis

/-!
# Hom-spaces seen through a faithful linear fibre functor

Let `F : C ⥤ ModuleCat R` be a faithful `R`-linear functor.

* `noZeroSMulDivisors_hom_of_fibre`: morphisms into `Y` are torsion-free when `F Y` is.
* `fibreTensorBasis`: a finite basis of `F V` gives one of `F (V ⊗ V)`, for `F` monoidal.
* `smul_id_ne_factor_unit`: if `F V` has a basis of two elements, `V ⊗ V` does not factor
  through `𝟙`.
-/

set_option autoImplicit false

namespace MathlibExt.FibreTorsionFree

open CategoryTheory MonoidalCategory Module

universe u v w

variable {R : Type w} [CommRing R]

variable {C : Type u} [Category.{v} C] (F : C ⥤ ModuleCat.{w} R)

/-- Morphisms into an object with torsion-free fibre are torsion-free. -/
theorem noZeroSMulDivisors_hom_of_fibre [Preadditive C] [Linear R C] [F.Faithful]
    [F.Additive] [F.Linear R] (X Y : C) [NoZeroSMulDivisors R (F.obj Y)] :
    NoZeroSMulDivisors R (X ⟶ Y) := by
  refine ⟨fun {c f} h => ?_⟩
  by_cases hc : c = 0
  · exact Or.inl hc
  refine Or.inr (F.map_injective ?_)
  have h' : c • F.map f = 0 := by rw [← F.map_smul, h, F.map_zero]
  rw [F.map_zero]
  ext x
  have hx : c • (F.map f).hom x = 0 := by
    have := congrArg (fun g => g.hom x) h'
    simpa using this
  simpa using (smul_eq_zero.mp hx).resolve_left hc

variable [MonoidalCategory C] [F.Monoidal]

/-- The fibre of `V ⊗ V` is free with basis the products of basis vectors. -/
noncomputable def fibreTensorBasis {V : C} {n : ℕ} (b : Basis (Fin n) R (F.obj V)) :
    Basis (Fin n × Fin n) R (F.obj (V ⊗ V)) :=
  (b.tensorProduct b).map (Functor.Monoidal.μIso F V V).toLinearEquiv

/-- `V ⊗ V` does not factor through `𝟙` when the fibre of `V` has rank two. -/
theorem smul_id_ne_factor_unit [Nontrivial R] {V : C} (b : Basis (Fin 2) R (F.obj V))
    (f : V ⊗ V ⟶ 𝟙_ C) (g : 𝟙_ C ⟶ V ⊗ V) (h : f ≫ g = 𝟙 (V ⊗ V)) : False := by
  have hF : F.map f ≫ F.map g = 𝟙 _ := by rw [← F.map_comp, h, F.map_id]
  have hs : Function.Surjective (F.map g).hom := fun y =>
    ⟨(F.map f).hom y, by simpa using congrArg (fun k => k.hom y) hF⟩
  let e : R ≃ₗ[R] F.obj (𝟙_ C) := (Functor.Monoidal.εIso F).toLinearEquiv
  have hle := card_le_of_surjective R
    ((fibreTensorBasis F b).equivFun.toLinearMap ∘ₗ (F.map g).hom ∘ₗ e.toLinearMap ∘ₗ
      (LinearEquiv.funUnique (Fin 1) R R).toLinearMap)
    ((fibreTensorBasis F b).equivFun.surjective.comp
      (hs.comp (e.surjective.comp (LinearEquiv.funUnique (Fin 1) R R).surjective)))
  simp at hle

end MathlibExt.FibreTorsionFree
