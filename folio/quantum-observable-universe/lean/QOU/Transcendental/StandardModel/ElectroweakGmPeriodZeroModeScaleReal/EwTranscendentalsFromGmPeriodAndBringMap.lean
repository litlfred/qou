import QOU.Transcendental.StandardModel.ElectroweakGmPeriodZeroModeScaleReal.GmCirclePeriodEqTwoPi
import QOU.Transcendental.FormalGroups.GmPeriod
import QOU.Transcendental.FormalGroups.GmPeriod.InvEightPiEq
import QOU.Transcendental.StandardModel.ElectroweakConditionalDischargeReal

/-!
# `ElectroweakGmPeriodZeroModeScaleReal`, step 3 of 4: `ew_transcendentals_from_gmPeriod_and_bringMap`

Split from `QOU.Transcendental.StandardModel.ElectroweakGmPeriodZeroModeScaleReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ew_transcendentals_from_gmPeriod_and_bringMap
-/

set_option autoImplicit false


namespace QOU.Transcendental.StandardModel


namespace ElectroweakGmPeriodZeroModeScaleReal

open Complex Real
open QOU.QInteger (qIntBal)
open QOU.Archimedean (gaussBonnetArea)
open QOU.StandardModel
open QOU.StandardModel.EwVevGaps (perCarrierZeroMode perCarrier_ew oneLoopB0 signRule signRule_ew_abelian)
open QOU.StandardModel.ElectroweakConditionalDischarge
  (bringMapEuler bringMapBettiOne ewSeifertSum
   bringMap_connected_and_euler bringMapBettiOne_eq_eight_and_genus_four
   ewSeifertSum_eq_neg_bringMapEuler
   ElectroweakDressingFactor electroweakDressingFactor_iff_half_qInt2
   BringZeroModeScaleIdentification)
open QOU.Transcendental.FormalGroups.GmPeriod (gm_period)


/-- **Complete Reduction of Electroweak Transcendental Constants to `gmCirclePeriod` + `BringMapChain`:**
1. `gaussBonnetArea (bringMapBettiOne / 2) = (-bringMapEuler) * gmCirclePeriod` (`12π = 6 · 2π`),
2. `ewBringZeroMode = 2 * ewSeifertSum / ((-bringMapEuler) * gmCirclePeriod) = 2 / gmCirclePeriod`,
3. `ewHabiroNorm q = [2]_q / ((bringMapBettiOne / 2) * gmCirclePeriod)` (`1/4 = 1 / g(Σ₄)`). -/
theorem ew_transcendentals_from_gmPeriod_and_bringMap (q : ℝ) :
    gaussBonnetArea ((bringMapBettiOne / 2 : ℤ) : ℝ) =
      ((-bringMapEuler : ℤ) : ℝ) * gmCirclePeriod ∧
    ewBringZeroMode =
      (2 * (ewSeifertSum : ℝ)) / (((-bringMapEuler : ℤ) : ℝ) * gmCirclePeriod) ∧
    ewBringZeroMode = 2 / gmCirclePeriod ∧
    ewHabiroNorm q =
      qIntBal q 2 / (((bringMapBettiOne / 2 : ℤ) : ℝ) * gmCirclePeriod) := by
  have hpi_ne : Real.pi ≠ 0 := Real.pi_ne_zero
  rw [gmCirclePeriod_eq_two_pi, bringMapBettiOne_eq_eight_and_genus_four.2,
      bringMap_connected_and_euler.2.2.2.2, ewSeifertSum_eq_neg_bringMapEuler.1]
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold gaussBonnetArea; push_cast; ring
  · rw [ewBringZeroMode_eq_one_div_pi]; push_cast; field_simp
  · rw [ewBringZeroMode_eq_one_div_pi]; field_simp
  · unfold ewHabiroNorm; push_cast; field_simp; ring


end ElectroweakGmPeriodZeroModeScaleReal
end QOU.Transcendental.StandardModel
