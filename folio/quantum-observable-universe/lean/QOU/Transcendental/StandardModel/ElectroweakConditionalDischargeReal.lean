/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.StandardModel.ElectroweakConditionalDischargeReal.MinimalBridge

/-!
# `QOU.Transcendental.StandardModel.ElectroweakConditionalDischargeReal` — the `ℝ` reductions
# of the electroweak weak-scale conditional (`qou-vhm1`, `qou-vewd`)

The `π`-valued part of `QOU.StandardModel.ElectroweakConditionalDischarge`, moved behind the
transcendental boundary (the `ℝ` statements evaluate the Bring period through `ewHabiroNorm`
and `perCarrierZeroMode`). Names and namespace are unchanged.

1. **Minimal bridge class.** `MinimalElectroweakVevBridgeClass q Nv α_v` (three fields: `N_v > 0`,
   `α_v N_v = 1`, and the abelian-loop self-consistency assembly) implies `EwVevReducedHypotheses`,
   `EwVevHypotheses`, `ElectroweakVevFixedPointClass q α_v` and `ewFixedPointCubic q α_v = 0`
   (`minimalEwBridge_discharges_legacy_classes`); `trivialModelMinimalEwBridge` shows it is
   consistent at `q = 2`.
2. **One scale premise.** With the Haar dressing `ElectroweakDressingFactor q D` solved by
   `D = [2]_q / 2` (`π`-free, in the base module), `BringZeroModeScaleIdentification q Nv` implies
   the classes above (`bringZeroModeScale_discharges_all_ew_classes`), with witness
   `trivialModelBringZeroModeScale`.

Step 1 is the chain module `ElectroweakConditionalDischargeReal/MinimalBridge.lean`; this file is
step 2.

**The loop sign is not discharged.** Both premises name the abelian loop content (owner ruling 2026-12-19, `σ = +1`; fallback `SU(2)_L`)
`oneLoopB0 0 6 (1/2)` in their statement. That is the premise `sector_group` of
`EwVevReducedHypotheses` (the vev sector's loop is the abelian loop); the reductions close it
by `rfl` because it is part of the hypothesis. What is proved is only the arithmetic
`signRule (oneLoopB0 0 6 (1/2)) = 1` (`signRule_ew_abelian`).
For the recorded `σ = -1` fallback, the named sign premise is `EwLoopClosedThroughEps` (`QOU.StandardModel.EwLoopClosedThroughEps`): the vev loop is closed through ε, which gives `σ = -1` (`ewLoopClosedThroughEps_signs`).

The loop parameter is `c = h² = ewLoopContraction q` (owner ruling 2026-12-18).

Archimedean step: T3 bringZeroModeScale_discharges_all_ew_classes (π enters as the Gauss–Bonnet area of Σ₄, a geometric step)
-/

set_option autoImplicit false

namespace QOU.StandardModel
namespace ElectroweakConditionalDischarge

open QOU.Archimedean.BringSchwingerNormalizationDerivation
  (habiroNorm habiroNorm_eq_ewHabiroNorm habiroNorm_eq_rational_mul_zeroModes)
open QOU.Archimedean.AlphaEmFormCConditionalContent (habiroNorm_pos)
open QOU.StandardModel.EwVevDecomposition
  (EwVevHypotheses ewVevHypotheses_imp_class ewShapeCubic_existsUnique_root
   ewFixedPointCubic_eq_shape)
open QOU.StandardModel.EwVevGaps
  (EwVevReducedHypotheses ewVevReduced_imp_hypotheses treeK treeK_one
   perCarrierZeroMode perCarrier_ew oneLoopB0 signRule signRule_ew_abelian)

/-! ## Section 2: the scale premise `BringZeroModeScaleIdentification` (`qou-vewd`) -/

section SinglePremiseReduction

open QOU.QInteger (qIntBal)

/-- **Scale-identification premise (`BringZeroModeScaleIdentification`, `§3b-cond`, NO global instance):**
With `ElectroweakDressingFactor` solved by Woronowicz's normalized Haar variance on
`O_q(SU(2))` (`electroweakDressingFactor_iff_half_qInt2`), the electroweak weak-scale chain
reduces to this premise (`qou-vewd`). It is not the only premise: `scale_fixed_point` names the
abelian loop content (owner ruling 2026-12-19, `σ = +1`; fallback `SU(2)_L`) `oneLoopB0 0 6 (1/2)`, i.e. it carries the loop-sign premise
`sector_group`, which the reduction closes by `rfl`. -/
class BringZeroModeScaleIdentification (q Nv : ℝ) : Prop where
  /-- Substrate deformation parameter lies in `1 < q`. -/
  one_lt_q : 1 < q
  /-- Weak-to-proton crossing scale `N_v = v_weak / m_p` is strictly positive. -/
  Nv_pos : 0 < Nv
  /-- For the unique `O_q(SU(2))` Haar RMS dressing `D`, `N_v` satisfies the abelian-loop
      Bring zero-mode self-consistency fixed point at `α_v = 1 / N_v`. -/
  scale_fixed_point :
    ∀ D : ℝ, ElectroweakDressingFactor q D →
      Nv =
        ewBareCrossingComplexity q * D +
        perCarrierZeroMode 3 ((bringMapBettiOne / 2 : ℤ) : ℝ) +
        signRule (oneLoopB0 (0 : ℝ) (12 * (1 / 2)) (1 / 2)) *
          (1 / Nv) * ewHabiroNorm q * (1 - ewLoopContraction q * (1 / Nv))

/-- **Reduction (`BringZeroModeScaleIdentification` ⇒ the EW VEV classes):**
Under `[BringZeroModeScaleIdentification q Nv]` (which carries the loop-sign premise
`sector_group` in its statement), `ElectroweakDressingFactor` is uniquely satisfied by
`[2]_q / 2`, and `MinimalElectroweakVevBridgeClass q Nv (1 / Nv)`,
`ElectroweakVevFixedPointClass q (1 / Nv)` and `ewFixedPointCubic q (1 / Nv) = 0` hold
(`0 sorry`). -/
theorem bringZeroModeScale_discharges_all_ew_classes (q Nv : ℝ)
    [inst : BringZeroModeScaleIdentification q Nv] :
    ElectroweakDressingFactor q (qIntBal q 2 / 2) ∧
    MinimalElectroweakVevBridgeClass q Nv (1 / Nv) ∧
    ElectroweakVevFixedPointClass q (1 / Nv) ∧
    ewFixedPointCubic q (1 / Nv) = 0 := by
  have hdress : ElectroweakDressingFactor q (qIntBal q 2 / 2) :=
    (electroweakDressingFactor_iff_half_qInt2 q inst.one_lt_q (qIntBal q 2 / 2)).mpr rfl
  have hNv_ne : Nv ≠ 0 := ne_of_gt inst.Nv_pos
  have hsc : (1 / Nv) * Nv = 1 := one_div_mul_cancel hNv_ne
  have hasm :
      Nv =
        treeK q 1 +
        perCarrierZeroMode 3 ((bringMapBettiOne / 2 : ℤ) : ℝ) +
        signRule (oneLoopB0 (0 : ℝ) (12 * (1 / 2)) (1 / 2)) *
          (1 / Nv) * ewHabiroNorm q * (1 - ewLoopContraction q * (1 / Nv)) := by
    rw [treeK_one, (show ewDressedTreeComplexity q = ewBareCrossingComplexity q * (qIntBal q 2 / 2) by
      unfold ewDressedTreeComplexity; rw [Ring.inverse_eq_inv', div_eq_mul_inv])]
    exact inst.scale_fixed_point (qIntBal q 2 / 2) hdress
  have hmin : MinimalElectroweakVevBridgeClass q Nv (1 / Nv) :=
    { Nv_pos := inst.Nv_pos
      duality_self_consistency := hsc
      su2_vev_assembly := hasm }
  have hall := @minimalEwBridge_discharges_legacy_classes q Nv (1 / Nv) hmin
  exact ⟨hdress, hmin, hall.2.2.1, hall.2.2.2⟩

/-- **Non-vacuity / consistency witness (`def`, NEVER `instance` — `lean-generation` §5):**
Constructs `(q = 2, Nv)` satisfying `BringZeroModeScaleIdentification q Nv`. -/
noncomputable def trivialModelBringZeroModeScale :
    ∃ (q Nv : ℝ), BringZeroModeScaleIdentification q Nv := by
  let q : ℝ := 2
  have hq1 : 1 < q := by dsimp only [q]; norm_num
  have hq_pos : 0 < q := by linarith
  have hqsub : q - q⁻¹ ≠ 0 := by dsimp only [q]; norm_num
  have hhab_eq : habiroNorm q = ewHabiroNorm q := habiroNorm_eq_ewHabiroNorm q hqsub
  have hH_pos : 0 < ewHabiroNorm q := by rw [← hhab_eq]; exact habiroNorm_pos hq_pos
  have hH_z : ewHabiroNorm q = ((q + q⁻¹) / 8) * ewBringZeroMode := by
    rw [← hhab_eq]; exact (habiroNorm_eq_rational_mul_zeroModes q).2
  have hH_z' : ewHabiroNorm q = (5 / 16) * ewBringZeroMode := by
    rw [hH_z]; dsimp only [q]; norm_num
  have htree_pos : 10 < ewDressedTreeComplexity q := by
    unfold ewDressedTreeComplexity ewBareCrossingComplexity
    rw [QOU.QInteger.qIntBal_def, QOU.QInteger.qIntBal_def,
        QOU.QInteger.qIntBal_def, QOU.QInteger.qIntBal_def]
    dsimp only [q]
    norm_num
  have hT_pos : 0 < ewFixedPointConst q := by
    unfold ewFixedPointConst; linarith
  have hz_pos' : 0 < ewBringZeroMode := by rw [ewBringZeroMode_eq_one_div_pi]; positivity
  have hz_le : ewBringZeroMode ≤ 1 / 2 := by
    rw [ewBringZeroMode_eq_one_div_pi]
    exact one_div_le_one_div_of_le (by norm_num) Real.two_le_pi
  have hc94 : ewLoopContraction q = 9 / 4 := by
    unfold ewLoopContraction; rw [Ring.inverse_eq_inv']; dsimp only [q]; norm_num
  have hT10 : 10 < ewFixedPointConst q := by unfold ewFixedPointConst; linarith
  have hHT : 12 * ewLoopContraction q * ewHabiroNorm q +
      4 * ewHabiroNorm q * ewFixedPointConst q < (ewFixedPointConst q) ^ 3 := by
    rw [hc94, hH_z']
    have hT2 : 100 < ewFixedPointConst q ^ 2 := by nlinarith
    have hT3 : 100 * ewFixedPointConst q < ewFixedPointConst q ^ 3 := by nlinarith
    have hzT : ewBringZeroMode * ewFixedPointConst q ≤ ewFixedPointConst q / 2 := by nlinarith
    nlinarith
  obtain ⟨α_v, ⟨hα_in, hα_root⟩, _⟩ :=
    ewShapeCubic_existsUnique_root hT_pos (le_of_lt hH_pos) (ewLoopContraction_nonneg q) hHT
  have hα_pos : 0 < α_v := hα_in.1
  have hα_ne : α_v ≠ 0 := ne_of_gt hα_pos
  have hfp : IsElectroweakVevFixedPoint q α_v := by
    rw [ewFixedPoint_iff_cubic q α_v hα_ne, ewFixedPointCubic_eq_shape]
    exact hα_root
  let Nv : ℝ := 1 / α_v
  have hNv_pos : 0 < Nv := one_div_pos.mpr hα_pos
  have hinv_Nv : 1 / Nv = α_v := one_div_one_div α_v
  have hg4 : ((bringMapBettiOne / 2 : ℤ) : ℝ) = 4 := by
    rw [bringMapBettiOne_eq_eight_and_genus_four.2]; norm_num
  refine ⟨q, Nv, { one_lt_q := hq1, Nv_pos := hNv_pos, scale_fixed_point := ?_ }⟩
  intro D hD
  have hDeq : D = qIntBal q 2 / 2 :=
    (electroweakDressingFactor_iff_half_qInt2 q hq1 D).mp hD
  rw [hDeq, hg4, perCarrier_ew, signRule_ew_abelian, hinv_Nv]
  unfold IsElectroweakVevFixedPoint ewFixedPointConst ewLoopSign at hfp
  rw [(show ewDressedTreeComplexity q = ewBareCrossingComplexity q * (qIntBal q 2 / 2) by
      unfold ewDressedTreeComplexity; rw [Ring.inverse_eq_inv', div_eq_mul_inv])] at hfp
  dsimp only [Nv]
  linarith

end SinglePremiseReduction

end ElectroweakConditionalDischarge
end QOU.StandardModel
