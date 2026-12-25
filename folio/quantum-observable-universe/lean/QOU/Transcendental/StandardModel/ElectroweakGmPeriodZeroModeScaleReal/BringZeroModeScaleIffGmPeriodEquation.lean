import QOU.Transcendental.StandardModel.ElectroweakGmPeriodZeroModeScaleReal.EwTranscendentalsFromGmPeriodAndBringMap
import QOU.Transcendental.FormalGroups.GmPeriod
import QOU.Transcendental.FormalGroups.GmPeriod.InvEightPiEq
import QOU.Transcendental.StandardModel.ElectroweakConditionalDischargeReal

/-!
# `ElectroweakGmPeriodZeroModeScaleReal`, step 4 of 4: `bringZeroModeScale_iff_gmPeriod_equation`

Split from `QOU.Transcendental.StandardModel.ElectroweakGmPeriodZeroModeScaleReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 bringZeroModeScale_iff_gmPeriod_equation
-/

set_option autoImplicit false


namespace QOU.Transcendental.StandardModel


namespace ElectroweakGmPeriodZeroModeScaleReal

open Complex Real
open QOU.QInteger (qIntBal)
open QOU.Archimedean (gaussBonnetArea)
open QOU.StandardModel
open QOU.StandardModel.EwVevGaps (perCarrierZeroMode perCarrier_ew oneLoopB0 signRule signRule_su2)
open QOU.StandardModel.ElectroweakConditionalDischarge
  (bringMapEuler bringMapBettiOne ewSeifertSum
   bringMap_connected_and_euler bringMapBettiOne_eq_eight_and_genus_four
   ewSeifertSum_eq_neg_bringMapEuler
   ElectroweakDressingFactor electroweakDressingFactor_iff_half_qInt2
   BringZeroModeScaleIdentification)
open QOU.Transcendental.FormalGroups.GmPeriod (gm_period)


/-- **Equivalence of `BringZeroModeScaleIdentification` with the `G_m`-Period Self-Consistency Equation:**
For `1 < q` and `0 < Nv`, `BringZeroModeScaleIdentification q Nv` holds if and only if `Nv`
satisfies the single `gmCirclePeriod`-parametrized equation (with `[2]_q / 2` already discharged by
`OqSU2HaarYukawaAndPodlesHiggs`, all `π` factors supplied by `GmPeriod.gm_period`, and custodial
loop sign `σ = -1` per owner ruling 2026-12-24 22:35Z). -/
theorem bringZeroModeScale_iff_gmPeriod_equation (q Nv : ℝ) (hq : 1 < q) (hNv : 0 < Nv) :
    BringZeroModeScaleIdentification q Nv ↔
      Nv =
        ewBareCrossingComplexity q * (qIntBal q 2 / 2) +
        2 / gmCirclePeriod -
        (1 / Nv) * (qIntBal q 2 / (((bringMapBettiOne / 2 : ℤ) : ℝ) * gmCirclePeriod)) *
          (1 - ewLoopContraction q * (1 / Nv)) := by
  have hg4 : ((bringMapBettiOne / 2 : ℤ) : ℝ) = 4 := by
    rw [bringMapBettiOne_eq_eight_and_genus_four.2]; norm_num
  obtain ⟨_, _, hz, hhab⟩ := ew_transcendentals_from_gmPeriod_and_bringMap q
  constructor
  · intro inst
    have hdress : ElectroweakDressingFactor q (qIntBal q 2 / 2) :=
      (electroweakDressingFactor_iff_half_qInt2 q hq (qIntBal q 2 / 2)).mpr rfl
    have heq := inst.scale_fixed_point (qIntBal q 2 / 2) hdress
    rw [hg4, perCarrier_ew, signRule_su2, hz, hhab, hg4] at heq
    rw [hg4]
    linear_combination heq
  · intro heq
    refine { one_lt_q := hq, Nv_pos := hNv, scale_fixed_point := ?_ }
    intro D hD
    have hDeq : D = qIntBal q 2 / 2 :=
      (electroweakDressingFactor_iff_half_qInt2 q hq D).mp hD
    rw [hDeq, hg4, perCarrier_ew, signRule_su2, hz, hhab, hg4]
    rw [hg4] at heq
    linear_combination heq


end ElectroweakGmPeriodZeroModeScaleReal
end QOU.Transcendental.StandardModel
