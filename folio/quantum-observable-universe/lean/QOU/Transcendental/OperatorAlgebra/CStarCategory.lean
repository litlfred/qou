import QOU.OperatorAlgebra.QSystem
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.Basic

/-!
# C*-tensor categories

`CStarCategory C` puts C*-norms on the spaces of morphisms of a monoidal category with an adjoint:
a submultiplicative norm with `‖f f*‖ = ‖f‖²`, such that `f f*` is positive in the endomorphism
algebra of its source. The endomorphism algebra `EndAlg X`, with the product in diagram order, is
then a C*-algebra when it is finite-dimensional, and `CStarCategory.endModel` identifies its
positive cone. Completeness is not a field: finite-dimensional spaces of morphisms are complete.

This module has definitions and instances only.
-/

open CategoryTheory MonoidalCategory

namespace QOU.OperatorAlgebra

open DaggerMonoidal

universe v u

/-- C*-norms on the morphisms of a monoidal category with an adjoint. -/
class CStarCategory (C : Type u) [Category.{v} C] [Preadditive C] [Linear ℂ C]
    [MonoidalCategory C] [DaggerMonoidal ℂ C] where
  norm : ∀ {Y Z : C}, (Y ⟶ Z) → ℝ
  norm_add_le : ∀ {Y Z : C} (f g : Y ⟶ Z), norm (f + g) ≤ norm f + norm g
  norm_smul : ∀ {Y Z : C} (r : ℂ) (f : Y ⟶ Z), norm (r • f) = ‖r‖ * norm f
  eq_zero_of_norm : ∀ {Y Z : C} (f : Y ⟶ Z), norm f = 0 → f = 0
  norm_comp_le : ∀ {Y Z W : C} (f : Y ⟶ Z) (g : Z ⟶ W), norm (f ≫ g) ≤ norm f * norm g
  norm_comp_dag : ∀ {Y Z : C} (f : Y ⟶ Z), norm (f ≫ dag f) = norm f * norm f
  exists_comp_dag : ∀ {Y Z : C} (f : Y ⟶ Z), ∃ g : Y ⟶ Y, f ≫ dag f = g ≫ dag g

variable {C : Type u} [Category.{v} C] [Preadditive C] [Linear ℂ C]
  [MonoidalCategory C] [DaggerMonoidal ℂ C]

/-- The endomorphisms of `X`, with the product `f * g = f ≫ g`. -/
def EndAlg (X : C) : Type v := X ⟶ X

variable (X : C)

instance : AddCommGroup (EndAlg X) := inferInstanceAs (AddCommGroup (X ⟶ X))

instance : Ring (EndAlg X) :=
  { (inferInstance : AddCommGroup (EndAlg X)) with
    mul := fun f g => (show X ⟶ X from f) ≫ (show X ⟶ X from g)
    one := 𝟙 X
    mul_assoc := fun f g h => Category.assoc (X := X) f g h
    one_mul := fun f => Category.id_comp (X := X) f
    mul_one := fun f => Category.comp_id (X := X) f
    left_distrib := fun f g h => Preadditive.comp_add X X X f g h
    right_distrib := fun f g h => Preadditive.add_comp X X X f g h
    zero_mul := fun _ => Limits.zero_comp
    mul_zero := fun _ => Limits.comp_zero }

instance : Module ℂ (EndAlg X) := inferInstanceAs (Module ℂ (X ⟶ X))

instance : Algebra ℂ (EndAlg X) :=
  Algebra.ofModule (fun r f g => Linear.smul_comp X X X r f g)
    (fun r f g => Linear.comp_smul X X X f r g)

instance : StarRing (EndAlg X) where
  star := fun f => dag (show X ⟶ X from f)
  star_involutive := fun f => dag_dag (show X ⟶ X from f)
  star_mul := fun f g => dag_comp (show X ⟶ X from f) (show X ⟶ X from g)
  star_add := fun f g => dag_add (show X ⟶ X from f) (show X ⟶ X from g)

instance : StarModule ℂ (EndAlg X) := ⟨fun r f => dag_smul r (show X ⟶ X from f)⟩

variable [CStarCategory C]

noncomputable instance : NormedAddCommGroup (EndAlg X) :=
  AddGroupNorm.toNormedAddCommGroup
    { toFun := fun f => CStarCategory.norm (show X ⟶ X from f)
      map_zero' := by
        have h := CStarCategory.norm_smul (0 : ℂ) (0 : X ⟶ X)
        rw [zero_smul, norm_zero, zero_mul] at h
        exact h
      add_le' := fun f g => CStarCategory.norm_add_le (show X ⟶ X from f) (show X ⟶ X from g)
      neg' := fun f => by
        have h := CStarCategory.norm_smul (-1 : ℂ) (show X ⟶ X from f)
        rw [neg_one_smul, norm_neg, norm_one, one_mul] at h
        exact h
      eq_zero_of_map_eq_zero' := fun f => CStarCategory.eq_zero_of_norm (show X ⟶ X from f) }

noncomputable instance : NormedRing (EndAlg X) :=
  { (inferInstance : NormedAddCommGroup (EndAlg X)), (inferInstance : Ring (EndAlg X)) with
    norm_mul_le := fun f g =>
      CStarCategory.norm_comp_le (show X ⟶ X from f) (show X ⟶ X from g) }

noncomputable instance : NormedAlgebra ℂ (EndAlg X) where
  norm_smul_le := fun r f => (CStarCategory.norm_smul r (show X ⟶ X from f)).le

instance : CStarRing (EndAlg X) where
  norm_mul_self_le := fun f => by
    have h1 : ∀ g : EndAlg X, ‖g‖ * ‖g‖ ≤ ‖g‖ * ‖star g‖ := fun g =>
      (CStarCategory.norm_comp_dag (show X ⟶ X from g)).symm.le.trans (norm_mul_le g (star g))
    have h2 : ‖star f * f‖ = ‖star f‖ * ‖star f‖ := by
      have := CStarCategory.norm_comp_dag (dag (show X ⟶ X from f))
      rw [dag_dag] at this
      exact this
    rw [h2]
    have h3 := h1 f
    rcases (norm_nonneg f).eq_or_lt with h | h
    · rw [← h, zero_mul]; positivity
    · have := le_of_mul_le_mul_left h3 h
      gcongr

variable [FiniteDimensional ℂ (X ⟶ X)]

instance : FiniteDimensional ℂ (EndAlg X) := inferInstanceAs (FiniteDimensional ℂ (X ⟶ X))

noncomputable instance : CStarAlgebra (EndAlg X) where
  toCompleteSpace := FiniteDimensional.complete ℂ (EndAlg X)

noncomputable instance : PartialOrder (EndAlg X) := CStarAlgebra.spectralOrder _

instance : StarOrderedRing (EndAlg X) := CStarAlgebra.spectralOrderedRing _

/-- `EndAlg X` models the endomorphisms of `X`; its positive elements are the `g ≫ dag g`. -/
noncomputable def CStarCategory.endModel : EndModel ℂ X (EndAlg X) :=
  have key : ∀ {T : X ⟶ X}, 0 ≤ (show EndAlg X from T) ↔ ∃ g : X ⟶ X, T = g ≫ dag g := by
    intro T
    rw [CStarAlgebra.nonneg_iff_exists_nonneg_and_eq_mul_self]
    constructor
    · rintro ⟨b, hb0, hb⟩
      refine ⟨b, ?_⟩
      have h : b * star b = b * b := by rw [hb0.star_eq]
      exact hb.trans h.symm
    · rintro ⟨g, rfl⟩
      rw [← CStarAlgebra.nonneg_iff_exists_nonneg_and_eq_mul_self]
      exact mul_star_self_nonneg (show EndAlg X from g)
  { equiv := AddEquiv.refl (X ⟶ X)
    map_smul := fun _ _ => rfl
    map_id := rfl
    map_comp := fun _ _ => rfl
    map_dag := fun _ => rfl
    nonneg_iff := key
    nonneg_comp_dag := fun f => key.2 (CStarCategory.exists_comp_dag f) }

end QOU.OperatorAlgebra
