import QOU.Core.CategoricalFoundations
import QOU.PreTranscription.T2QuVsQouAxiomUnbundling

/-!
# The bundled universes supply the unbundled interfaces

`QOU.PreTranscription.T2QuVsQouAxiomUnbundling` states the quantum-universe axioms and the
observability axioms as separate interfaces with no fibre functor. This module shows that the
bundled structures of `QOU.Core.CategoricalFoundations` supply them, by forgetting the fibre
functor `τ` and the fields a given interface does not use:

* a `QuantumUniverse` gives `QuLoopData` with `SymmetricFrobenius`, and a `UniversalCalculus`;
* a `QuantumObservableUniverse` gives `AdjointObservability` and, with a cup on the fundamental
  object, `VolumeLoopData`.

So a lemma proved from an interface applies to every bundled universe, and its hypotheses say
which axioms it uses. This file is post-transcription only because the bundled structures mention
`ModuleCat`; the constructions themselves do not touch the fibre functor.
-/

set_option autoImplicit false

open scoped CategoryTheory CategoryTheory.MonoidalCategory

namespace QOU

open CategoryTheory QOU.PreTranscription.T2QuVsQouAxiomUnbundling

universe u v w

attribute [local instance] QuantumUniverse.catInst QuantumUniverse.monInst
  QuantumUniverse.preInst QuantumUniverse.linInst
  QuantumUniverse.braidedInst QuantumUniverse.balancedInst

variable {R : Type w} [CommRing R]

/-- The loop data of a quantum universe: multiplication, Frobenius form and coevaluation of its
Frobenius–Hopf object. The fibre functor is forgotten. -/
def QuantumUniverse.toQuLoopData (U : QuantumUniverse.{u, v, w} R) :
    QuLoopData U.frobHopf.obj where
  mul := U.frobHopf.mul
  form := U.frobHopf.frobeniusForm
  coev := U.frobHopf.coevaluation

/-- Axiom 3 of a quantum universe is the unbundled `SymmetricFrobenius`. -/
theorem QuantumUniverse.toQuLoopData_symmetricFrobenius (U : QuantumUniverse.{u, v, w} R) :
    U.toQuLoopData.SymmetricFrobenius :=
  fun f => U.frobenius_symmetric f

/-- The universal calculus `Ω¹(A) = ker μ` of a quantum universe. -/
def QuantumUniverse.toUniversalCalculus (U : QuantumUniverse.{u, v, w} R) :
    UniversalCalculus U.frobHopf.mul where
  fork := U.differentialForms
  isLimit := U.differentialForms_isLimit

/-- Condition (ii) of a quantum observable universe is the unbundled `AdjointObservability`. -/
def QuantumObservableUniverse.toAdjointObservability
    (Q : QuantumObservableUniverse.{u, v, w} R) :
    AdjointObservability Q.frobHopf.counit where
  adjointObj := Q.adjointObj
  incl := Q.adjointIncl
  mono := Q.adjoint_mono
  augmented := Q.adjoint_augmented
  nontrivial := Q.adjoint_nontrivial
  vanishing := Q.adjoint_vanishing

/-- Condition (iii) of a quantum observable universe supplies the cap; with a cup on the
fundamental object it gives the `VolumeLoopData` from which `(k, δ)` is extracted. -/
def QuantumObservableUniverse.toVolumeLoopData (Q : QuantumObservableUniverse.{u, v, w} R)
    (cup : 𝟙_ Q.C ⟶ Q.fundamentalObj ⊗ Q.fundamentalObj) :
    VolumeLoopData Q.fundamentalObj :=
  VolumeLoopData.ofExteriorSquare Q.exteriorSquareProj Q.volumeIso cup

/-- **Loop extraction for a quantum observable universe.** The Temperley–Lieb relation
`e ≫ e = δ · e` holds for the cap of condition (iii) and any cup, with `δ` a closed diagram of
`Q.C`. Only the volume constraint is used. -/
theorem QuantumObservableUniverse.loop_extraction (Q : QuantumObservableUniverse.{u, v, w} R)
    (cup : 𝟙_ Q.C ⟶ Q.fundamentalObj ⊗ Q.fundamentalObj) :
    (Q.toVolumeLoopData cup).tlGen ≫ (Q.toVolumeLoopData cup).tlGen
      = QOU.PreTranscription.T0VacuumScalars.scalarSMul (Q.toVolumeLoopData cup).loop
          (Q.toVolumeLoopData cup).tlGen :=
  qou_loop_extraction _

end QOU
