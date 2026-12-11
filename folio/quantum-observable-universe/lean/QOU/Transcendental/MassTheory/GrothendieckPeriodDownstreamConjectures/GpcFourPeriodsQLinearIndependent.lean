import QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures.GpcAllThreeQouVolumesTranscendental

/-!
# `GrothendieckPeriodDownstreamConjectures`, step 2 of 5: `gpc_four_periods_qLinearIndependent`

Split from `QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GrothendieckPeriodDownstreamConjectures.lean`.

Archimedean step: T1 gpc_four_periods_qLinearIndependent
-/

namespace QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures

open MotivicPeriodFiltration
open QOU.Core.GrothendieckPeriod
open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky
open QOU.BraidKnot
open QOU.AppendixSurreals
open scoped BigOperators

/-- **Conditional Discharge of `SingleVolumeIrrationality` (`cj21f`, `0 sorry`):** -/
noncomputable def singleVolumeIrrationalityOfGPC
    (vol41 catalanG vol52 : ℝ)
    [GrothendieckPeriodConjecture ℝ
      (qouFourKnotMotiveWitness Real.pi vol41 catalanG vol52)] :
    SingleVolumeIrrationality where
  vol41 := vol41
  vol52 := vol52
  volBorromean := 8 * catalanG
  vol41_irrational :=
    irrational_of_transcendental_rat
      (gpc_four_knot_periods_independent_and_transcendental Real.pi vol41 catalanG vol52).2.2.1
  vol52_irrational :=
    irrational_of_transcendental_rat
      (gpc_four_knot_periods_independent_and_transcendental Real.pi vol41 catalanG vol52).2.2.2.2
  volBorromean_irrational := by
    apply irrational_of_transcendental_rat
    intro halg
    have hG := (gpc_four_knot_periods_independent_and_transcendental Real.pi vol41 catalanG vol52).2.2.2.1
    apply hG
    have hmul : IsAlgebraic ℚ (algebraMap ℚ ℝ (1 / 8) * (8 * catalanG)) :=
      (isAlgebraic_algebraMap (1 / 8)).mul halg
    have heq : algebraMap ℚ ℝ (1 / 8) * (8 * catalanG) = catalanG := by
      rw [map_div₀, map_one, map_ofNat]
      ring
    rwa [heq] at hmul

/-- **Conditional Discharge of `BorelZagierQouVolumes` (`cj2d5`, `0 sorry`) + 4-Period `ℚ`-Linear Independence:** -/
noncomputable def borelZagierQouVolumesOfGPC
    (vol41 catalanG vol52 : ℝ)
    [GrothendieckPeriodConjecture ℝ
      (qouFourKnotMotiveWitness Real.pi vol41 catalanG vol52)] :
    BorelZagierQouVolumes where
  vol41 := vol41
  vol52 := vol52
  volBorromean := 8 * catalanG
  qLinearIndependent a b c hrel := by
    have halg4 : AlgebraicIndependent ℚ ![Real.pi, vol41, catalanG, vol52] :=
      (gpc_four_knot_periods_independent_and_transcendental Real.pi vol41 catalanG vol52).1
    have hlin := (linearIndependent_fintype_iff ![Real.pi, vol41, catalanG, vol52]).mp
      (linearIndependent_of_algebraicIndependent halg4)
    let coeff : Fin 4 → ℚ := ![0, a, 8 * c, b]
    have hsum : ∑ i : Fin 4, coeff i • (![Real.pi, vol41, catalanG, vol52] i) = 0 := by
      simp only [Fin.sum_univ_four, coeff, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
        Rat.smul_def]
      push_cast
      linarith
    have ha : a = 0 := by simpa [coeff] using hlin coeff hsum 1
    have h8c : 8 * c = 0 := by simpa [coeff] using hlin coeff hsum 2
    have hb : b = 0 := by simpa [coeff] using hlin coeff hsum 3
    exact ⟨ha, hb, (mul_eq_zero.mp h8c).resolve_left (by norm_num)⟩

theorem gpc_four_periods_qLinearIndependent
    (vol41 catalanG vol52 : ℝ)
    [GrothendieckPeriodConjecture ℝ
      (qouFourKnotMotiveWitness Real.pi vol41 catalanG vol52)] :
    LinearIndependent ℚ ![Real.pi, vol41, vol52, 8 * catalanG] := by
  have halg4 : AlgebraicIndependent ℚ ![Real.pi, vol41, catalanG, vol52] :=
    (gpc_four_knot_periods_independent_and_transcendental Real.pi vol41 catalanG vol52).1
  have hlin := (linearIndependent_fintype_iff ![Real.pi, vol41, catalanG, vol52]).mp
    (linearIndependent_of_algebraicIndependent halg4)
  rw [linearIndependent_fintype_iff]
  intro c hc i₀
  let coeff : Fin 4 → ℚ := ![c 0, c 1, 8 * c 3, c 2]
  have hsum : ∑ i : Fin 4, coeff i • (![Real.pi, vol41, catalanG, vol52] i) = 0 := by
    simp only [Fin.sum_univ_four, coeff, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      Rat.smul_def] at hc ⊢
    push_cast at hc ⊢
    linarith
  fin_cases i₀
  · simpa [coeff] using hlin coeff hsum 0
  · simpa [coeff] using hlin coeff hsum 1
  · simpa [coeff] using hlin coeff hsum 3
  · have h3 : 8 * c 3 = 0 := by simpa [coeff] using hlin coeff hsum 2
    exact (mul_eq_zero.mp h3).resolve_left (by norm_num)

end QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures
