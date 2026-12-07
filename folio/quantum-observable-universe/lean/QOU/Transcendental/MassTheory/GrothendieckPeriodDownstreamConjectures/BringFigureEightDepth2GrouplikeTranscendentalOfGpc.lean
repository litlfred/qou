import QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures.GpcFourPeriodsQLinearIndependent

/-!
# `GrothendieckPeriodDownstreamConjectures`, step 3 of 5: `bringFigureEightDepth2_grouplike_transcendental_of_gpc`

Split from `QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GrothendieckPeriodDownstreamConjectures.lean`.

Archimedean step: T1 bringFigureEightDepth2_grouplike_transcendental_of_gpc
-/

namespace QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures

open MotivicPeriodFiltration
open QOU.Core.GrothendieckPeriod
open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky
open QOU.BraidKnot
open QOU.AppendixSurreals
open scoped BigOperators

/-- **Conditional Transcendence of the Depth-2 Grouplike Standard Part (`cj27e`, `0 sorry`):**
Composing `[BringFigureEightDepth2Witness figureEightVolume grouplikeStd]` with GPC proves that
`grouplikeStd = std(2 Im Li₂^q(e^{iπ/3}))` is transcendental and irrational over `ℚ`. -/
theorem bringFigureEightDepth2_grouplike_transcendental_of_gpc
    (figureEightVolume grouplikeStd catalanG vol52 : ℝ)
    [hw : BringFigureEightDepth2Witness figureEightVolume grouplikeStd]
    [GrothendieckPeriodConjecture ℝ
      (qouFourKnotMotiveWitness Real.pi figureEightVolume catalanG vol52)] :
    Transcendental ℚ grouplikeStd ∧ Irrational grouplikeStd := by
  have htr : Transcendental ℚ figureEightVolume :=
    (gpc_four_knot_periods_independent_and_transcendental
      Real.pi figureEightVolume catalanG vol52).2.2.1
  rw [hw.identifies] at htr
  exact ⟨htr, irrational_of_transcendental_rat htr⟩

end QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures
