import QOU.Transcendental.StandardModel.ElectroweakGmPeriodZeroModeScaleReal
import QOU.Transcendental.FormalGroups.GmPeriod
import QOU.Transcendental.FormalGroups.GmPeriod.InvEightPiEq
import QOU.Transcendental.StandardModel.ElectroweakConditionalDischargeReal

/-!
# `ElectroweakGmPeriodZeroModeScaleReal`, step 2 of 4: `gmCirclePeriod_eq_two_pi`

Split from `QOU.Transcendental.StandardModel.ElectroweakGmPeriodZeroModeScaleReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gmCirclePeriod_eq_two_pi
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


/-- `gmCirclePeriod = 2 * Real.pi`. -/
theorem gmCirclePeriod_eq_two_pi :
    gmCirclePeriod = 2 * Real.pi := by
  unfold gmCirclePeriod
  rw [gm_period, norm_mul, norm_mul, Complex.norm_I, mul_one,
      Complex.norm_real, Complex.norm_two, Real.norm_eq_abs, abs_of_pos Real.pi_pos]


end ElectroweakGmPeriodZeroModeScaleReal
end QOU.Transcendental.StandardModel
