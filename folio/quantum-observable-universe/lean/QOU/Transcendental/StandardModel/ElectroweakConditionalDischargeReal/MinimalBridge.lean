/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.StandardModel.ElectroweakConditionalDischarge
import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent
import QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal
import QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal.UnifiedGaugeFixedPointCubicAndPiFreeRatio
import QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal
import QOU.Transcendental.StandardModel.ElectroweakVevFixedPointDecompositionReal.EwVevUniqueInWindow
import QOU.Transcendental.StandardModel.ElectroweakVevGapsReal

/-!
# `ElectroweakConditionalDischargeReal`, step 1 of 2: the minimal bridge class

Split from `QOU.Transcendental.StandardModel.ElectroweakConditionalDischargeReal` so that each
module carries one archimedean step. The overview is in that file.

`MinimalElectroweakVevBridgeClass q Nv α_v` (three fields: `N_v > 0`, `α_v N_v = 1`, and the
abelian-loop self-consistency assembly) implies `EwVevReducedHypotheses`, `EwVevHypotheses`,
`ElectroweakVevFixedPointClass q α_v` and `ewFixedPointCubic q α_v = 0`; `trivialModelMinimalEwBridge`
shows the class is consistent at `q = 2`. The loop sign is not discharged: the class names the
abelian loop content (owner ruling 2026-12-19, `σ = +1`; fallback `SU(2)_L`), which is the premise `sector_group`, closed by `rfl`.
For the recorded `σ = -1` fallback, the named sign premise is `EwLoopClosedThroughEps` (`QOU.StandardModel.EwLoopClosedThroughEps`): the vev loop is closed through ε, which gives `σ = -1` (`ewLoopClosedThroughEps_signs`).

Archimedean step: T3 minimalEwBridge_discharges_legacy_classes (π enters as the Gauss–Bonnet area of Σ₄, a geometric step)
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

/-! ## Section 1: Minimal Physical Bridge Class (`MinimalElectroweakVevBridgeClass`) -/

section MinimalBridgeReduction

/-- **Physical bridge hypothesis (`§3b-cond`, zero global instances):**
Bring genus `g = bringMapBettiOne / 2 = 4` is proved (`BringMapChain`) and cubic root
existence/uniqueness is proved, so the `EwVevReducedHypotheses` / `EwVevHypotheses` /
`ElectroweakVevFixedPointClass` tower reduces to this 3-field kernel (`qou-rpt1` / `qou-myxi`).
The loop sign is **not** discharged here: `su2_vev_assembly` names the abelian loop content (owner ruling 2026-12-19; fallback `SU(2)_L`)
`oneLoopB0 0 6 (1/2)` of the loop, which is the premise `sector_group` of
`EwVevReducedHypotheses`; it is built into this statement, so the reduction closes it by `rfl`.
Only the arithmetic `signRule (oneLoopB0 0 6 (1/2)) = 1` (`signRule_ew_abelian`) is proved.
For the recorded `σ = -1` fallback, the named sign premise is `EwLoopClosedThroughEps` (`QOU.StandardModel.EwLoopClosedThroughEps`): the vev loop is closed through ε, which gives `σ = -1` (`ewLoopClosedThroughEps_signs`). -/
class MinimalElectroweakVevBridgeClass (q Nv α_v : ℝ) : Prop where
  /-- Crossing count `N_v = v / m_p` is strictly positive. -/
  Nv_pos : 0 < Nv
  /-- Loop-coupling self-consistency `α_v · N_v = 1`. -/
  duality_self_consistency : α_v * Nv = 1
  /-- Abelian-loop (screening, `s = +1`) `k = 1` dressed-tree + Bring-map zero-mode self-consistency assembly. -/
  su2_vev_assembly :
    Nv =
      treeK q 1 +
      perCarrierZeroMode 3 ((bringMapBettiOne / 2 : ℤ) : ℝ) +
      signRule (oneLoopB0 (0 : ℝ) (12 * (1 / 2)) (1 / 2)) *
        α_v * ewHabiroNorm q * (1 - ewLoopContraction q * α_v)

/-- **Conditional reduction (`MinimalElectroweakVevBridgeClass` ⇒ the three EW classes):**
Under `[MinimalElectroweakVevBridgeClass q Nv α_v]`, `EwVevReducedHypotheses`, `EwVevHypotheses`,
`ElectroweakVevFixedPointClass q α_v`, and `ewFixedPointCubic q α_v = 0` follow without `sorry`.
The fields `sector_group` (the loop is the abelian loop, which fixes the sign `+1`) and `sign_rule`
are closed by `rfl` because the class statement already contains them; the sign premise is
carried by the class, not discharged. -/
theorem minimalEwBridge_discharges_legacy_classes (q Nv α_v : ℝ)
    [inst : MinimalElectroweakVevBridgeClass q Nv α_v] :
    EwVevReducedHypotheses
      q Nv (treeK q 1) (perCarrierZeroMode 3 4)
      (signRule (oneLoopB0 (0 : ℝ) (12 * (1 / 2)) (1 / 2)))
      (ewLoopContraction q) α_v (oneLoopB0 (0 : ℝ) (12 * (1 / 2)) (1 / 2)) 1 ∧
    EwVevHypotheses
      q Nv (treeK q 1) (perCarrierZeroMode 3 4)
      (signRule (oneLoopB0 (0 : ℝ) (12 * (1 / 2)) (1 / 2)))
      (ewLoopContraction q) α_v ∧
    ElectroweakVevFixedPointClass q α_v ∧
    ewFixedPointCubic q α_v = 0 := by
  have hg4 : ((bringMapBettiOne / 2 : ℤ) : ℝ) = 4 := by
    rw [bringMapBettiOne_eq_eight_and_genus_four.2]
    norm_num
  have hred :
      EwVevReducedHypotheses
        q Nv (treeK q 1) (perCarrierZeroMode 3 4)
        (signRule (oneLoopB0 (0 : ℝ) (12 * (1 / 2)) (1 / 2)))
        (ewLoopContraction q) α_v (oneLoopB0 (0 : ℝ) (12 * (1 / 2)) (1 / 2)) 1 :=
    { Nv_pos := inst.Nv_pos
      assembly := by rw [← hg4]; exact inst.su2_vev_assembly
      tree := rfl
      dressing_exponent := rfl
      zero_mode := rfl
      sector_group := rfl
      sign_rule := rfl
      c_loop := rfl
      self_consistency := inst.duality_self_consistency }
  have hhyp :
      EwVevHypotheses
        q Nv (treeK q 1) (perCarrierZeroMode 3 4)
        (signRule (oneLoopB0 (0 : ℝ) (12 * (1 / 2)) (1 / 2)))
        (ewLoopContraction q) α_v :=
    @ewVevReduced_imp_hypotheses _ _ _ _ _ _ _ _ 1 hred
  have hcls : ElectroweakVevFixedPointClass q α_v :=
    @ewVevHypotheses_imp_class _ _ _ _ _ _ _ hhyp
  have hcub : ewFixedPointCubic q α_v = 0 :=
    (@ew_vev_is_fixed_point_root q α_v hcls).1
  exact ⟨hred, hhyp, hcls, hcub⟩

/-- **Non-vacuity / consistency witness (`def`, NEVER `instance` — `lean-generation` §5):**
Exhibits an explicit `(q = 2, Nv, α_v)` satisfying `MinimalElectroweakVevBridgeClass` without
registering any global typeclass instance. -/
noncomputable def trivialModelMinimalEwBridge :
    ∃ (q Nv α_v : ℝ), MinimalElectroweakVevBridgeClass q Nv α_v := by
  let q : ℝ := 2
  have hq_pos : 0 < q := by dsimp only [q]; norm_num
  have hqsub : q - q⁻¹ ≠ 0 := by dsimp only [q]; norm_num
  have hhab_eq : habiroNorm q = ewHabiroNorm q := habiroNorm_eq_ewHabiroNorm q hqsub
  have hH_pos : 0 < ewHabiroNorm q := by rw [← hhab_eq]; exact habiroNorm_pos hq_pos
  have hH_z : ewHabiroNorm q = ((q + q⁻¹) / 8) * ewBringZeroMode := by
    rw [← hhab_eq]; exact (habiroNorm_eq_rational_mul_zeroModes q).2
  have hH_z' : ewHabiroNorm q = (5 / 16) * ewBringZeroMode := by
    rw [hH_z]; dsimp only [q]; norm_num
  have hz_pos : 0 < ewBringZeroMode := by linarith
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
  have hsc : α_v * Nv = 1 := mul_one_div_cancel hα_ne
  have hg4 : ((bringMapBettiOne / 2 : ℤ) : ℝ) = 4 := by
    rw [bringMapBettiOne_eq_eight_and_genus_four.2]; norm_num
  refine ⟨q, Nv, α_v, { Nv_pos := hNv_pos, duality_self_consistency := hsc, su2_vev_assembly := ?_ }⟩
  rw [hg4, treeK_one, perCarrier_ew, signRule_ew_abelian]
  unfold IsElectroweakVevFixedPoint ewFixedPointConst ewLoopSign at hfp
  dsimp only [Nv]
  linarith

end MinimalBridgeReduction

end ElectroweakConditionalDischarge
end QOU.StandardModel
