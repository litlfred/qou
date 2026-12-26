import QOU.OperatorAlgebra.UqSu2Rep
import QOU.Transcendental.OperatorAlgebra.FinHilb
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Commute

/-!
# Unitary representations of `U_q(su₂)` form a C*-tensor category

`UqRep ℂ q C` (`QOU.OperatorAlgebra.UqSu2Rep`) inherits a C*-norm from `C` as soon as the square
root of a positive morphism `f f*` can be taken inside the commutant of `f f*`. That is the class
`HasCommutantSqrt`: it holds in `FinHilb`, where the square root is the continuous functional
calculus `√(f f*)`, which commutes with every operator commuting with `f f*`.

So `UqRep ℂ q FinHilb`, the unitary representations of `U_q(su₂)` on finite-dimensional Hilbert
spaces, is a C*-tensor category, for every unit `q`. The norm of an intertwiner is its operator
norm.

Archimedean step: the instance `FinHilb.instHasCommutantSqrt` (the square root `√(f f*)` lies in
the commutant); every other axiom is inherited from `C` through the faithful forgetful functor.

## Base ring (§7c)

`ℂ`: a C*-category is over the complex numbers.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory

namespace QOU.OperatorAlgebra

open DaggerMonoidal

universe v u

/-- Every positive morphism `f ≫ f†` has a square root `g ≫ g†` that commutes with every
endomorphism commuting with `f ≫ f†`. -/
class HasCommutantSqrt (C : Type u) [Category.{v} C] [Preadditive C] [Linear ℂ C]
    [MonoidalCategory C] [DaggerMonoidal ℂ C] : Prop where
  exists_sqrt : ∀ {Y Z : C} (f : Y ⟶ Z), ∃ g : Y ⟶ Y, f ≫ dag f = g ≫ dag g ∧
    ∀ b : Y ⟶ Y, (f ≫ dag f) ≫ b = b ≫ (f ≫ dag f) → g ≫ b = b ≫ g

namespace UqRep

variable {q : ℂˣ} {C : Type u} [Category.{v} C] [Preadditive C] [Linear ℂ C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear ℂ C] [DaggerMonoidal ℂ C]
  [CStarCategory C] [HasCommutantSqrt C]

/-- The C*-norm of `C` restricted to intertwiners. -/
noncomputable instance : CStarCategory (UqRep ℂ q C) where
  norm f := CStarCategory.norm f.1
  norm_add_le f g := CStarCategory.norm_add_le f.1 g.1
  norm_smul r f := CStarCategory.norm_smul r f.1
  eq_zero_of_norm f h := hom_ext (CStarCategory.eq_zero_of_norm f.1 h)
  norm_comp_le f g := CStarCategory.norm_comp_le f.1 g.1
  norm_comp_dag f := CStarCategory.norm_comp_dag f.1
  exists_comp_dag {V W} f := by
    obtain ⟨g, hg, hcomm⟩ := HasCommutantSqrt.exists_sqrt f.1
    have hp : f.1 ≫ dag f.1 ∈ intertwiners V V := comp_mem f.2 (dag_mem f.2)
    have hgm : g ∈ intertwiners V V :=
      ⟨(hcomm _ hp.1.symm).symm, (hcomm _ hp.2.1.symm).symm, (hcomm _ hp.2.2.1.symm).symm,
        (hcomm _ hp.2.2.2.symm).symm⟩
    exact ⟨⟨g, hgm⟩, hom_ext hg⟩

/-- Intertwiners between objects with finite-dimensional morphism spaces form a
finite-dimensional space, over any field. -/
instance {K : Type*} [Field K] [StarRing K] {p : Kˣ} {D : Type u} [Category.{v} D]
    [Preadditive D] [Linear K D] [MonoidalCategory D] [MonoidalPreadditive D]
    [MonoidalLinear K D] [DaggerMonoidal K D] [∀ X Y : D, FiniteDimensional K (X ⟶ Y)]
    (V W : UqRep K p D) : FiniteDimensional K (V ⟶ W) :=
  Module.Finite.of_injective
    ({ toFun := Subtype.val, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl } :
      (V ⟶ W) →ₗ[K] (V.X ⟶ W.X)) Subtype.val_injective

end UqRep

namespace FinHilb

/-- In `FinHilb` the square root `√(f f*)` of the continuous functional calculus commutes with
every operator that commutes with `f f*`. -/
instance instHasCommutantSqrt : HasCommutantSqrt FinHilb where
  exists_sqrt {Y Z} f := by
    obtain ⟨hent, htoCLM, hcomp, hdag, -, -⟩ := matrix_operator_bridge
    set a : H Y →L[ℂ] H Y := (ContinuousLinearMap.adjoint (toCLM f)).comp (toCLM f)
    have ha : 0 ≤ a := (ContinuousLinearMap.nonneg_iff_isPositive a).2
      (ContinuousLinearMap.isPositive_adjoint_comp_self _)
    have hs := (CFC.sqrt_nonneg a).isSelfAdjoint
    have hfa : toCLM (f ≫ dag f) = a := by rw [hcomp, hdag]
    refine ⟨ent (CFC.sqrt a), ?_, fun b hb => ?_⟩
    · rw [← hent (f ≫ dag f), ← hent (ent (CFC.sqrt a) ≫ dag (ent (CFC.sqrt a))), hcomp, hcomp,
        hdag, hdag, htoCLM]
      congr 1
      rw [← ContinuousLinearMap.star_eq_adjoint, hs.star_eq]
      exact (CFC.sqrt_mul_sqrt_self a ha).symm
    · -- `b` commutes with `a`, hence with `√a`
      have hab : Commute a (toCLM b) := by
        have e1 : toCLM ((f ≫ dag f) ≫ b) = (toCLM b).comp a := by rw [hcomp, hfa]
        have e2 : toCLM (b ≫ (f ≫ dag f)) = a.comp (toCLM b) := by rw [hcomp, hfa]
        have := congrArg toCLM hb
        rw [e1, e2] at this
        exact this.symm
      have hsq : Commute (CFC.sqrt a) (toCLM b) := hab.cfcₙ_nnreal NNReal.sqrt
      rw [← hent (ent (CFC.sqrt a) ≫ b), ← hent (b ≫ ent (CFC.sqrt a)), hcomp, hcomp, htoCLM]
      exact congrArg ent hsq.eq.symm

end FinHilb

/-- The unitary representations of `U_q(su₂)` on finite-dimensional Hilbert spaces form a
C*-tensor category, for every unit `q`. -/
noncomputable example (q : ℂˣ) : CStarCategory (UqRep ℂ q FinHilb) := inferInstance

end QOU.OperatorAlgebra
