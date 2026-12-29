import QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures.BringFigureEightDepth2GrouplikeTranscendentalOfGpc

/-!
# `GrothendieckPeriodDownstreamConjectures`, step 4 of 5: `kashaevSurreal_volume_transcendental_of_gpc`

Split from `QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GrothendieckPeriodDownstreamConjectures.lean`.

Archimedean step: T1 kashaevSurreal_volume_transcendental_of_gpc
-/

namespace QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures

open MotivicPeriodFiltration
open QOU.Core.GrothendieckPeriod
open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky
open QOU.BraidKnot
open QOU.AppendixSurreals
open scoped BigOperators

/-- **Surreal Kashaev Standard-Part Transcendence under GPC (`0 sorry`):**
Under `[KashaevSurreal K KnotType kashaevLogModulus vol]` and `[GrothendieckPeriodConjecture ℝ ...]`,
the surreal standard-part Kashaev asymptotics at `k41` and `k52` are transcendental and irrational
over `ℚ`. -/
theorem kashaevSurreal_volume_transcendental_of_gpc
    {K : Type*} [SurrealField K]
    {KnotType : Type} (kashaevLogModulus : KnotType → K) (vol : KnotType → ℝ)
    (k41 k52 : KnotType) (catalanG : ℝ)
    [hk : KashaevSurreal K Real.pi KnotType kashaevLogModulus vol]
    [GrothendieckPeriodConjecture ℝ
      (qouFourKnotMotiveWitness Real.pi (vol k41) catalanG (vol k52))] :
    Transcendental ℚ
      (standardPart (2 * SurrealField.ofReal (K := K) Real.pi * kashaevLogModulus k41 / omegaSurreal K)) ∧
    Irrational
      (standardPart (2 * SurrealField.ofReal (K := K) Real.pi * kashaevLogModulus k41 / omegaSurreal K)) ∧
    Transcendental ℚ
      (standardPart (2 * SurrealField.ofReal (K := K) Real.pi * kashaevLogModulus k52 / omegaSurreal K)) := by
  obtain ⟨_, _, h41, _, h52⟩ :=
    gpc_four_knot_periods_independent_and_transcendental Real.pi (vol k41) catalanG (vol k52)
  rw [hk.st_volume_eq_asymptotic k41, hk.st_volume_eq_asymptotic k52]
  exact ⟨h41, irrational_of_transcendental_rat h41, h52⟩

end QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures
