import QOU.Core.CategoricalFoundations
import MathlibExt.DualizableFibre
import CompactQuantumMetrics.OqSU2PBW

/-!
# No quantum observable universe has the Hopf algebra `O_q(SU(2))`

The rigidity axiom of a quantum observable universe asks that every object has a dual. The Hopf–Haar
object `A` is one of the objects, and the fibre functor is strong monoidal, so `τ(A)` is finitely generated
and projective (`QuantumObservableUniverse.finite_fibre`). The coordinate algebra `O_q(SU(2))` is free on
the infinite basis `α^k β^m γ^n`, `δ^k β^m γ^n`. So over a nonzero ring there is no quantum observable
universe with `τ(A) ≅ O_q(SU(2))` as modules (`isEmpty_universe_oqSU2`): of the axioms, rigidity on the
object `A` itself is the one that fails, for any choice of category, braiding and fundamental object.

The same holds for the structure `QuantumUniverse`, whose Frobenius–Hopf object carries a global
coevaluation (`QuantumUniverse.finite_fibre`).
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory MathlibExt.DualizableFibre QOU.AlgebraicSubstrate

universe u v w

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

end QOU
