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

/-!
# `GrothendieckPeriodDownstreamConjectures`, step 1 of 5: `gpc_all_three_qou_volumes_transcendental`

Split from `QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GrothendieckPeriodDownstreamConjectures.lean`.

Archimedean step: T1 gpc_all_three_qou_volumes_transcendental
-/

namespace QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures

open MotivicPeriodFiltration
open QOU.Core.GrothendieckPeriod
open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky
open QOU.BraidKnot
open QOU.AppendixSurreals
open scoped BigOperators

/-- **Conditional Discharge of `HyperbolicVolumeIndependence` (`conj:hyperbolic-volume-transcendence`, `0 sorry`):**
Under `[GrothendieckPeriodConjecture ℝ (qouFourKnotMotiveWitness Real.pi vol_4_1 catalan_G vol_5_2)]`,
the three QOU volumes `(vol_4_1, vol_5_2, vol_B3 = 8 * catalan_G)` have zero non-trivial polynomial
relations over `ℚ`. -/
def hyperbolicVolumeIndependenceOfGPC
    [h : GrothendieckPeriodConjecture ℝ
      (qouFourKnotMotiveWitness Real.pi vol_4_1 catalan_G vol_5_2)] :
    HyperbolicVolumeIndependence where
  no_relation S f hsupp hsum ijk := by
    by_cases hmem : ijk ∈ S
    · let P : MvPolynomial (Fin 4) ℚ :=
        ∑ u ∈ S, MvPolynomial.monomial (expTripleToFin4 u) (f u * (8 : ℚ) ^ u.2.2)
      have hP_eval : MvPolynomial.aeval ![Real.pi, vol_4_1, catalan_G, vol_5_2] P = 0 := by
        simp only [P, map_sum, MvPolynomial.aeval_monomial, Algebra.algebraMap_eq_smul_one]
        rw [← hsum]
        refine Finset.sum_congr rfl fun u _ => ?_
        rw [Finsupp.prod_pow]
        unfold vol_B3
        simp only [Fin.prod_univ_four, expTripleToFin4, Finsupp.equivFunOnFinite_symm_apply_apply,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
          Matrix.head_cons, Matrix.tail_cons, Rat.smul_def, mul_one, pow_zero, one_mul]
        push_cast
        ring
      have hP0 : P = 0 :=
        (algebraicIndependent_iff.mp h.periods_algebraically_independent) P hP_eval
      have hc := congrArg (fun Q : MvPolynomial (Fin 4) ℚ => Q.coeff (expTripleToFin4 ijk)) hP0
      simp only [P, MvPolynomial.coeff_sum, MvPolynomial.coeff_monomial,
        MvPolynomial.coeff_zero, Finsupp.coe_zero, Pi.zero_apply] at hc
      rw [Finset.sum_eq_single ijk] at hc
      · simp only [if_true] at hc
        have h8_ne : (8 : ℚ) ^ ijk.2.2 ≠ 0 := pow_ne_zero _ (by norm_num)
        exact (mul_eq_zero.mp hc).resolve_right h8_ne
      · intro u _ hu_ne
        exact if_neg (fun heq => hu_ne (expTripleToFin4_injective heq))
      · intro habs
        exact False.elim (habs hmem)
    · exact hsupp ijk hmem

/-- **Conditional Discharge of `SingleVolumeIrrational` (`0 sorry`):** -/
def singleVolumeIrrationalOfGPC
    [GrothendieckPeriodConjecture ℝ
      (qouFourKnotMotiveWitness Real.pi vol_4_1 catalan_G vol_5_2)] :
    QOU.Archimedean.SingleVolumeIrrational := by
  letI : HyperbolicVolumeIndependence := hyperbolicVolumeIndependenceOfGPC
  exact implies_single_irrational

/-- **Conditional Discharge of `BorelZagierQOU` (`0 sorry`):** -/
def borelZagierQOUOfGPC
    [GrothendieckPeriodConjecture ℝ
      (qouFourKnotMotiveWitness Real.pi vol_4_1 catalan_G vol_5_2)] :
    BorelZagierQOU := by
  letI : HyperbolicVolumeIndependence := hyperbolicVolumeIndependenceOfGPC
  exact implies_borel_zagier

/-- **All Three QOU Volumes (`vol_4_1`, `vol_5_2`, `vol_B3 = 8 * catalan_G`) Are Transcendental under GPC:** -/
theorem gpc_all_three_qou_volumes_transcendental
    [GrothendieckPeriodConjecture ℝ
      (qouFourKnotMotiveWitness Real.pi vol_4_1 catalan_G vol_5_2)] :
    Transcendental ℚ vol_4_1 ∧
    Transcendental ℚ vol_5_2 ∧
    Transcendental ℚ vol_B3 := by
  obtain ⟨_, _, h41, hG, h52⟩ :=
    gpc_four_knot_periods_independent_and_transcendental Real.pi vol_4_1 catalan_G vol_5_2
  refine ⟨h41, h52, ?_⟩
  intro halg
  apply hG
  have hmul : IsAlgebraic ℚ (algebraMap ℚ ℝ (1 / 8) * vol_B3) :=
    (isAlgebraic_algebraMap (1 / 8)).mul halg
  have heq : algebraMap ℚ ℝ (1 / 8) * vol_B3 = catalan_G := by
    unfold vol_B3
    rw [map_div₀, map_one, map_ofNat]
    ring
  rwa [heq] at hmul

end QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures
