import QOU.PreTranscription.T2TwistScalars
import Mathlib.CategoryTheory.Preadditive.Schur
import Mathlib.CategoryTheory.Monoidal.Linear

/-!
# `SchurField`: Schur's lemma for the twist and for centre weights

The only field-bound step of the twist/Casimir/Cartan arc (scope (a), no `sorry`).  Everything
else lives over a commutative ring in `T2TwistScalars` and `T3Sl2Casimir`.  Over an
algebraically closed field `k`, on a simple object with finite-dimensional endomorphisms:

* `centre_simple_scalar`, `twist_simple_scalar` — the twist, and any element of the categorical
  centre, is a scalar;
* `exists_weight`, `IsWeight.unique` — a centre element has a unique weight on a simple object.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.PreTranscription.SchurField

open CategoryTheory CategoryTheory.Limits MonoidalCategory BraidedCategory Module
open QOU.PreTranscription.T0FullTwist QOU.PreTranscription.T0CentreWeights
open QOU.PreTranscription.T2TwistScalars

universe v u

variable (k : Type*) [Field k] [IsAlgClosed k]
variable {C : Type u} [Category.{v} C] [Preadditive C] [Linear k C] [HasKernels C]

/-- **Schur for the centre**: any natural endomorphism of the identity acts on a simple object
by a scalar. -/
theorem centre_simple_scalar (a : Centre C) (X : C) [Simple X]
    [FiniteDimensional k (X ⟶ X)] : ∃ c : k, a.app X = c • 𝟙 X := by
  obtain ⟨c, hc⟩ := endomorphism_simple_eq_smul_id k (show X ⟶ X from a.app X)
  exact ⟨c, hc.symm⟩

/-- **Schur for the twist.** -/
theorem twist_simple_scalar [MonoidalCategory C] [BraidedCategory C] (T : Twist C) (X : C)
    [Simple X] [FiniteDimensional k (X ⟶ X)] : ∃ c : k, T.θ.hom.app X = c • 𝟙 X :=
  centre_simple_scalar k T.θ.hom X

theorem smul_id_inj {X : C} [Simple X] {c d : k} (h : c • 𝟙 X = d • 𝟙 X) : c = d := by
  by_contra hne
  have h0 : (c - d) • 𝟙 X = 0 := by rw [sub_smul, h, sub_self]
  have : 𝟙 X = 0 := by
    have := congrArg (fun f => (c - d)⁻¹ • f) h0
    simpa [smul_smul, inv_mul_cancel₀ (sub_ne_zero.mpr hne)] using this
  exact id_nonzero X this

theorem exists_weight (a : Centre C) (X : C) [Simple X] [FiniteDimensional k (X ⟶ X)] :
    ∃ c : k, IsWeight k a X c := centre_simple_scalar k a X

theorem IsWeight.unique {a : Centre C} {X : C} [Simple X] {c d : k}
    (hc : IsWeight k a X c) (hd : IsWeight k a X d) : c = d :=
  smul_id_inj k (hc.symm.trans hd)

end QOU.PreTranscription.SchurField
