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

/-- `gmCirclePeriod = 2 * Real.pi`. -/
theorem gmCirclePeriod_eq_two_pi :
    gmCirclePeriod = 2 * Real.pi := by
  unfold gmCirclePeriod
  rw [gm_period, norm_mul, norm_mul, Complex.norm_I, mul_one,
      Complex.norm_real, Complex.norm_two, Real.norm_eq_abs, abs_of_pos Real.pi_pos]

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

/-- **Equivalence of `BringZeroModeScaleIdentification` with the `G_m`-Period Self-Consistency Equation:**
For `1 < q` and `0 < Nv`, `BringZeroModeScaleIdentification q Nv` holds if and only if `Nv`
satisfies the single `gmCirclePeriod`-parametrized equation (with `[2]_q / 2` already discharged by
`OqSU2HaarYukawaAndPodlesHiggs` and all `π` factors supplied by `GmPeriod.gm_period`). -/
theorem bringZeroModeScale_iff_gmPeriod_equation (q Nv : ℝ) (hq : 1 < q) (hNv : 0 < Nv) :
    BringZeroModeScaleIdentification q Nv ↔
      Nv =
        ewBareCrossingComplexity q * (qIntBal q 2 / 2) +
        2 / gmCirclePeriod +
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
    rw [hg4, perCarrier_ew, signRule_ew_abelian, hz, hhab, hg4] at heq
    rw [hg4]
    linear_combination heq
  · intro heq
    refine { one_lt_q := hq, Nv_pos := hNv, scale_fixed_point := ?_ }
    intro D hD
    have hDeq : D = qIntBal q 2 / 2 :=
      (electroweakDressingFactor_iff_half_qInt2 q hq D).mp hD
    rw [hDeq, hg4, perCarrier_ew, signRule_ew_abelian, hz, hhab, hg4]
    rw [hg4] at heq
    linear_combination heq

end ElectroweakGmPeriodZeroModeScaleReal
end QOU.Transcendental.StandardModel
