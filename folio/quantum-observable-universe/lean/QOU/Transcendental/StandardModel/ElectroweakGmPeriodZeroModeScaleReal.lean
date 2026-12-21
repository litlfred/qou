/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FormalGroups.GmPeriod
import QOU.Transcendental.FormalGroups.GmPeriod.InvEightPiEq
import QOU.Transcendental.StandardModel.ElectroweakConditionalDischargeReal

/-!
# `G_m` Residue Period Reduction for `BringZeroModeScaleIdentification` (`qou-vewd`)

Analytic companion inside `QOU/Transcendental/` checking how far `BringZeroModeScaleIdentification`
reduces to `QOU.Transcendental.FormalGroups.GmPeriod.gm_period` (`∮_{|z|=1} z⁻¹ = 2πi`):

1. **`gm_residue_unit` & `gmCirclePeriod_eq_two_pi`:**
   `(∮ z in C(0, 1), z⁻¹) / (2 * π * I) = 1` and `‖∮ z in C(0, 1), z⁻¹‖ = 2 * Real.pi`.
2. **`ew_transcendentals_from_gmPeriod_and_bringMap`:**
   Every occurrence of `Real.pi` in the electroweak fixed-point constants (`gaussBonnetArea`,
   `ewBringZeroMode`, and `ewHabiroNorm q`) factors through `gmCirclePeriod = ‖∮ z in C(0, 1), z⁻¹‖`
   and the finite `S₅` regular-map integers (`bringMapEuler = -6`, `bringMapBettiOne = 8`,
   `ewSeifertSum = 6`), identifying `GmPeriod.inv_eight_pi_eq`'s rational factor `1/4` with
   `1 / g(Σ₄) = 2 / bringMapBettiOne`.
3. **`bringZeroModeScale_iff_gmPeriod_equation` (Honest Scope Boundary):**
   `BringZeroModeScaleIdentification q Nv` is algebraically equivalent to the `gmCirclePeriod`
   self-consistency equation with zero independent transcendental inputs, while keeping the
   physical scale-coupling premise (`N_v = v_weak / m_p` satisfies the additive Bring–Schwinger
   self-consistency equation) explicitly conditional (`v_weak` remains `Conditional` on this
   single geometric premise).

Archimedean step: T3 `gm_residue_unit`. The remaining 3 statement(s) of this file are one per module in the `ElectroweakGmPeriodZeroModeScaleReal/` chain; import `QOU.Transcendental.StandardModel.ElectroweakGmPeriodZeroModeScaleReal.BringZeroModeScaleIffGmPeriodEquation` for all of them.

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

/-- Fundamental archimedean period magnitude `‖∮_{|z|=1} dz/z‖` of `G_m`. -/
noncomputable def gmCirclePeriod : ℝ :=
  ‖∮ z in C(0, 1), z⁻¹‖

/-- **Cauchy residue normalization (`∮ dz / (2πi z) = 1`):** -/
theorem gm_residue_unit :
    (∮ z in C(0, 1), z⁻¹) / (2 * (Real.pi : ℂ) * Complex.I) = 1 := by
  rw [gm_period]
  have hpi : (Real.pi : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr Real.pi_ne_zero
  have hne : 2 * (Real.pi : ℂ) * Complex.I ≠ 0 :=
    mul_ne_zero (mul_ne_zero two_ne_zero hpi) Complex.I_ne_zero
  exact div_self hne


end ElectroweakGmPeriodZeroModeScaleReal
end QOU.Transcendental.StandardModel
