import QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge
import QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge.GpcDischargesProtonPinQ0TranscendentalAndCds1
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.PairwiseDistinct
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.ImpliesBorelZagier
import QOU.MassTheory.SingleVolumeIrrationality
import QOU.MassTheory.BorelZagierQouVolumes
import BraidKnotOctonion.BringFigureEightDepth2Witness
import BraidKnotOctonion.BringTrilogDepth3Witness
import QOU.Observations.QouInfraDischargesGoncharovZeta5
import QOU.Observations.Conjectures
import QOU.Core.GrothendieckPeriodDownstreamConjectures
import QOU.Transcendental.MassTheory.VolumeTriple.Irrational
import QOU.Transcendental.MassTheory.VolumeTriple.LinIndep

/-!
# `GrothendieckPeriodDownstreamConjectures`, step 1 of 5: `gpc_all_three_qou_volumes_transcendental`

Split from `QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GrothendieckPeriodDownstreamConjectures.lean`.

The volumes are the numbers `2 Cl₂(π/3)`, `3 D(z)` and `8 G` themselves. (For decimal
approximations of them the hypothesis would be false, since a decimal is rational.)

Archimedean step: T1 gpc_all_three_qou_volumes_transcendental
-/

namespace QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures

open MotivicPeriodFiltration
open QOU.Core.GrothendieckPeriod
open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky
open QOU.BraidKnot
open QOU.Transcendental
open QOU.AppendixSurreals
open scoped BigOperators

/-- **The Period Conjecture implies the algebraic independence of the three knot volumes.**
If `π`, `2 Cl₂(π/3)`, Catalan's constant `G` and `3 D(z)` are algebraically independent over `ℚ`,
then so are `2 Cl₂(π/3)`, `3 D(z)` and `8 G`: leave out `π`, and apply to each number a polynomial
in one variable that is not constant (`X`, `X`, `8 X`). -/
def hyperbolicVolumeIndependenceOfGPC
    [h : GrothendieckPeriodConjecture ℝ (qouFourKnotMotiveWitness Real.pi
      Volumes.volFigureEightSeries Volumes.catalanConstant Volumes.volFiveTwoBloch)] :
    VolumeTripleAlgebraicallyIndependent := by
  have h4 : AlgebraicIndependent ℚ ![Real.pi, Volumes.volFigureEightSeries,
      Volumes.catalanConstant, Volumes.volFiveTwoBloch] := h.periods_algebraically_independent
  have h3 := h4.comp ![1, 3, 2] (by decide)
  have hp : ∀ i, Transcendental ℚ
      ((![Polynomial.X, Polynomial.X, Polynomial.C 8 * Polynomial.X] : Fin 3 → Polynomial ℚ) i) := by
    have h8 : Transcendental ℚ (Polynomial.C 8 * Polynomial.X : Polynomial ℚ) :=
      Polynomial.transcendental _ (by
        rw [Polynomial.natDegree_C_mul_X _ (by norm_num)]; exact one_ne_zero)
        (by simp)
    intro i
    fin_cases i
    · exact Polynomial.transcendental_X ℚ
    · exact Polynomial.transcendental_X ℚ
    · exact h8
  refine VolumeTriple.volumeTriple_iff.mpr ?_
  convert h3.polynomial_aeval_of_transcendental hp using 1
  funext i
  fin_cases i <;> simp [Volumes.volBorromeanSeries]

/-- **The Period Conjecture implies the irrationality of the three knot volumes.** -/
def singleVolumeIrrationalOfGPC
    [GrothendieckPeriodConjecture ℝ (qouFourKnotMotiveWitness Real.pi
      Volumes.volFigureEightSeries Volumes.catalanConstant Volumes.volFiveTwoBloch)] :
    Volumes.QOUVolumesIrrational :=
  VolumeTriple.qouVolumesIrrational hyperbolicVolumeIndependenceOfGPC

/-- **The Period Conjecture implies the linear independence of the three knot volumes over
`ℚ`.** -/
def borelZagierQOUOfGPC
    [GrothendieckPeriodConjecture ℝ (qouFourKnotMotiveWitness Real.pi
      Volumes.volFigureEightSeries Volumes.catalanConstant Volumes.volFiveTwoBloch)] :
    Volumes.QOUVolumesLinIndep :=
  VolumeTriple.qouVolumesLinIndep hyperbolicVolumeIndependenceOfGPC

/-- **The Period Conjecture implies that each of the three knot volumes is transcendental.** -/
theorem gpc_all_three_qou_volumes_transcendental
    [GrothendieckPeriodConjecture ℝ (qouFourKnotMotiveWitness Real.pi
      Volumes.volFigureEightSeries Volumes.catalanConstant Volumes.volFiveTwoBloch)] :
    Transcendental ℚ Volumes.volFigureEightSeries ∧ Transcendental ℚ Volumes.volFiveTwoBloch ∧
      Transcendental ℚ Volumes.volBorromeanSeries :=
  VolumeTriple.transcendental_volumes hyperbolicVolumeIndependenceOfGPC

end QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures
