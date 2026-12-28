import QOU.Core.FunctorialQOUModelsAndNaturality
import MathlibExt.DualizableFibre
import Mathlib.CategoryTheory.Monoidal.Rigid.Braided
import CompactQuantumMetrics.OqSU2PBW

/-!
# Which objects of a universe can have a dual

The fibre functor of a model of a quantum universe is strong monoidal, so an object with a dual has a
finitely generated projective fibre. In a model of a quantum observable universe the converse is the
rigidity axiom, so the objects with duals are exactly those with finitely generated projective fibre
(`QOUModel.hasRightDual_iff`, `QOUModel.hasLeftDual_iff`).

The coordinate algebra `O_q(SU(2))` is free on the infinite basis `α^k β^m γ^n`, `δ^k β^m γ^n`. So over a
nonzero ring no model of a quantum universe in which every object has a dual has a Hopf–Haar object with
the fibre `O_q(SU(2))` (`isEmpty_rigidModel_oqSU2`), for any category, braiding and fundamental object.
This is why the rigidity axiom is restricted to objects with finitely generated projective fibre.

The structures `QuantumUniverse` and `QuantumObservableUniverse` have a global coevaluation on the Hopf
object, so their Hopf object always has finite rank (`QuantumUniverse.finite_fibre`).
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory MathlibExt.DualizableFibre QOU.AlgebraicSubstrate

universe u v u' v' w

namespace QOU

variable {R : Type w} [CommRing R]

/-- In a quantum observable universe every fibre is finitely generated. -/
theorem QuantumObservableUniverse.finite_fibre (Q : QuantumObservableUniverse.{u, v, w} R) (X : Q.C) :
    letI := Q.catInst
    Module.Finite R (Q.fibreFunctor.obj X) := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.rigidInst; letI := Q.fibreMonoidal
  exact finite_of_exactPairing Q.fibreFunctor X Xᘁ

/-- The Frobenius form and the coevaluation make the Hopf object its own dual. -/
theorem QuantumUniverse.finite_fibre (Q : QuantumUniverse.{u, v, w} R) :
    letI := Q.catInst; letI := Q.monInst; letI := Q.braidedInst
    Module.Finite R (Q.fibreFunctor.obj Q.frobHopf.obj) := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.braidedInst; letI := Q.fibreMonoidal
  letI : ExactPairing Q.frobHopf.obj Q.frobHopf.obj :=
    { coevaluation' := Q.frobHopf.coevaluation
      evaluation' := Q.frobHopf.mul ≫ Q.frobHopf.frobeniusForm
      coevaluation_evaluation' := by
        rw [← cancel_epi (ρ_ Q.frobHopf.obj).inv, ← cancel_mono (λ_ Q.frobHopf.obj).hom]
        simpa using Q.frobHopf.pairing_snake_left
      evaluation_coevaluation' := by
        rw [← cancel_epi (λ_ Q.frobHopf.obj).inv, ← cancel_mono (ρ_ Q.frobHopf.obj).hom]
        simpa using Q.frobHopf.pairing_snake_right }
  exact finite_of_exactPairing Q.fibreFunctor Q.frobHopf.obj Q.frobHopf.obj

/-- Over a nonzero ring `O_q(SU(2))` is not finitely generated as a module. -/
theorem not_finite_oqSU2 [Nontrivial R] (q : Rˣ) : ¬ Module.Finite R (OqSU2 R q) := fun _ =>
  not_finite_iff_infinite.mpr (inferInstanceAs (Infinite (ℤ × ℕ × ℕ)))
    (Module.Finite.finite_basis (OqSU2.pbwBasis (R := R) q))

/-- **No universe over `O_q(SU(2))`.** Over a nonzero ring there is no quantum observable universe whose
Hopf–Haar object has the fibre `O_q(SU(2))`. -/
theorem isEmpty_universe_oqSU2 [Nontrivial R] (q : Rˣ) (Q : QuantumObservableUniverse.{u, v, w} R) :
    letI := Q.catInst; letI := Q.monInst; letI := Q.braidedInst
    IsEmpty (Q.fibreFunctor.obj Q.frobHopf.obj ≃ₗ[R] OqSU2 R q) := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.braidedInst
  refine ⟨fun e => not_finite_oqSU2 q ?_⟩
  haveI := Q.finite_fibre Q.frobHopf.obj
  exact Module.Finite.equiv e

namespace Core.FunctorialModels

/-- An object with a right dual has a finitely generated projective fibre, in every model of a quantum
universe. -/
theorem QUModel.finite_projective_of_hasRightDual (M : QUModel.{u, v, u', v', w} R) (W : M.D)
    [HasRightDual W] :
    Module.Finite R (M.fibre.obj W) ∧ Module.Projective R (M.fibre.obj W) :=
  ⟨finite_of_exactPairing M.fibre W Wᘁ, projective_of_exactPairing M.fibre W Wᘁ⟩

/-- An object with a left dual has a finitely generated projective fibre, in every model of a quantum
universe: the braiding makes a left dual a right dual. -/
theorem QUModel.finite_projective_of_hasLeftDual (M : QUModel.{u, v, u', v', w} R) (W : M.D)
    [HasLeftDual W] :
    Module.Finite R (M.fibre.obj W) ∧ Module.Projective R (M.fibre.obj W) :=
  letI : ExactPairing W (ᘁW) := BraidedCategory.exactPairing_swap (ᘁW) W
  ⟨finite_of_exactPairing M.fibre W (ᘁW), projective_of_exactPairing M.fibre W (ᘁW)⟩

/-- **The objects with a right dual** are exactly those with finitely generated projective fibre. -/
theorem QOUModel.hasRightDual_iff (M : QOUModel.{u, v, u', v', w} R) (W : M.D) :
    Nonempty (HasRightDual W) ↔
      Module.Finite R (M.fibre.obj W) ∧ Module.Projective R (M.fibre.obj W) :=
  ⟨fun ⟨_⟩ => M.toQUModel.finite_projective_of_hasRightDual W, fun h => (M.rigid W h.1 h.2).2⟩

/-- **The objects with a left dual** are exactly those with finitely generated projective fibre. -/
theorem QOUModel.hasLeftDual_iff (M : QOUModel.{u, v, u', v', w} R) (W : M.D) :
    Nonempty (HasLeftDual W) ↔
      Module.Finite R (M.fibre.obj W) ∧ Module.Projective R (M.fibre.obj W) :=
  ⟨fun ⟨_⟩ => M.toQUModel.finite_projective_of_hasLeftDual W, fun h => (M.rigid W h.1 h.2).1⟩

/-- **Rigidity for all objects excludes `O_q(SU(2))`.** Over a nonzero ring, if the Hopf–Haar object of
a model of a quantum universe has a right dual, its fibre is not `O_q(SU(2))`. -/
theorem isEmpty_model_oqSU2 [Nontrivial R] (q : Rˣ) (M : QUModel.{u, v, u', v', w} R)
    [HasRightDual M.transcribedHopfHaar.obj] :
    IsEmpty (M.fibre.obj M.transcribedHopfHaar.obj ≃ₗ[R] OqSU2 R q) := by
  refine ⟨fun e => not_finite_oqSU2 q ?_⟩
  haveI := (M.finite_projective_of_hasRightDual M.transcribedHopfHaar.obj).1
  exact Module.Finite.equiv e

/-- **Rigidity for all objects excludes `O_q(SU(2))`**, for a rigid category. -/
theorem isEmpty_rigidModel_oqSU2 [Nontrivial R] (q : Rˣ) (M : QUModel.{u, v, u', v', w} R)
    [RigidCategory M.D] :
    IsEmpty (M.fibre.obj M.transcribedHopfHaar.obj ≃ₗ[R] OqSU2 R q) :=
  isEmpty_model_oqSU2 q M

/-- **Which objects have duals.** In a model of a quantum universe an object with a left or a right dual
has a finitely generated projective fibre; over a nonzero ring, if the fibre of the Hopf–Haar object is
`O_q(SU(2))`, then this object has no dual on either side; and in a model of a quantum observable universe
the objects with finitely generated projective fibre are exactly those with a left dual and exactly those
with a right dual. -/
theorem objects_with_duals :
    (∀ (M : QUModel.{u, v, u', v', w} R) (W : M.D), Nonempty (HasLeftDual W) ∨ Nonempty (HasRightDual W) →
      Module.Finite R (M.fibre.obj W) ∧ Module.Projective R (M.fibre.obj W)) ∧
    (∀ (M : QOUModel.{u, v, u', v', w} R) (W : M.D),
      (Nonempty (HasLeftDual W) ↔
        Module.Finite R (M.fibre.obj W) ∧ Module.Projective R (M.fibre.obj W)) ∧
      (Nonempty (HasRightDual W) ↔
        Module.Finite R (M.fibre.obj W) ∧ Module.Projective R (M.fibre.obj W))) ∧
    (Nontrivial R → ∀ (q : Rˣ) (M : QUModel.{u, v, u', v', w} R),
      Nonempty (M.fibre.obj M.transcribedHopfHaar.obj ≃ₗ[R] OqSU2 R q) →
        IsEmpty (HasLeftDual M.transcribedHopfHaar.obj) ∧
        IsEmpty (HasRightDual M.transcribedHopfHaar.obj)) := by
  refine ⟨fun M W h => ?_, fun M W => ⟨M.hasLeftDual_iff W, M.hasRightDual_iff W⟩,
    fun _ q M ⟨e⟩ => ⟨⟨fun _ => not_finite_oqSU2 q ?_⟩, ⟨fun _ => not_finite_oqSU2 q ?_⟩⟩⟩
  · rcases h with ⟨⟨_⟩⟩ | ⟨⟨_⟩⟩
    · exact M.finite_projective_of_hasLeftDual W
    · exact M.finite_projective_of_hasRightDual W
  · haveI := (M.finite_projective_of_hasLeftDual M.transcribedHopfHaar.obj).1
    exact Module.Finite.equiv e
  · haveI := (M.finite_projective_of_hasRightDual M.transcribedHopfHaar.obj).1
    exact Module.Finite.equiv e

end Core.FunctorialModels

end QOU
