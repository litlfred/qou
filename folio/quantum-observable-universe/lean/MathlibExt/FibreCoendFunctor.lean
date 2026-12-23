import MathlibExt.FibreCoend
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic
import Mathlib.CategoryTheory.Monoidal.Functor
import Mathlib.LinearAlgebra.Dual.Basis
import Mathlib.RingTheory.Finiteness.Projective

/-!
# Strong monoidal functors to finitely generated projective modules
-/

set_option autoImplicit false

namespace MathlibExt.FibreCoend

open CategoryTheory MonoidalCategory TensorProduct Module

universe v u w

/-- A finitely generated projective module has a finite dual basis. -/
theorem exists_dual_basis (R : Type*) [CommRing R] (M : Type*) [AddCommGroup M] [Module R M]
    [Module.Finite R M] [Module.Projective R M] :
    ∃ (n : ℕ) (e : Fin n → M) (e' : Fin n → Dual R M), ∀ x, ∑ i, e' i x • e i = x := by
  obtain ⟨n, f, g, -, -, h⟩ := Module.Finite.exists_comp_eq_id_of_projective R M
  refine ⟨n, fun i => f (Pi.single i 1), fun i => LinearMap.proj i ∘ₗ g, fun x => ?_⟩
  have h1 : f (g x) = x := LinearMap.congr_fun h x
  conv_rhs => rw [← h1, ← Finset.univ_sum_single (g x), map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  change g x i • f (Pi.single i 1) = _
  rw [← map_smul, ← Pi.single_smul, smul_eq_mul, mul_one]

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- **A strong monoidal functor to finitely generated projective modules is a fibre functor.** -/
noncomputable def ofFunctor (T : C ⥤ ModuleCat.{w} R) [T.Monoidal]
    [∀ X, Module.Finite R (T.obj X)] [∀ X, Module.Projective R (T.obj X)] :
    FibreFunctor.{w, v, u} R C where
  obj X := T.obj X
  map f := (T.map f).hom
  map_id X x := by simp
  map_comp f g x := by simp
  mu X Y := (Functor.Monoidal.μIso T X Y).toLinearEquiv
  unit := (Functor.Monoidal.εIso T).toLinearEquiv
  mu_nat f g x y := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom
    (Functor.LaxMonoidal.μ_natural T f g)).symm (x ⊗ₜ y)
  assoc X Y Z x y z := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom
    (Functor.LaxMonoidal.associativity T X Y Z)) ((x ⊗ₜ y) ⊗ₜ z)
  left_unit X x := by
    have h := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom
      (Functor.LaxMonoidal.left_unitality T X)) ((1 : R) ⊗ₜ x)
    exact h.symm.trans (one_smul R x)
  right_unit X x := by
    have h := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom
      (Functor.LaxMonoidal.right_unitality T X)) (x ⊗ₜ (1 : R))
    exact h.symm.trans (one_smul R x)
  idx X := Fin (exists_dual_basis R (T.obj X)).choose
  e X := (exists_dual_basis R (T.obj X)).choose_spec.choose
  e' X := (exists_dual_basis R (T.obj X)).choose_spec.choose_spec.choose
  sum_e X := (exists_dual_basis R (T.obj X)).choose_spec.choose_spec.choose_spec

end MathlibExt.FibreCoend
