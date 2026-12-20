import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic
import QOU.StandardModel.ElectroweakVevFixedPointDecomposition
import QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal
import QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal
import QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal.UnifiedGaugeFixedPointCubicAndPiFreeRatio

/-!
# Real (`p = Real.pi`) & IVT Companion for `ElectroweakVevFixedPointDecomposition`

Archimedean (`ℝ`) zero-mode specializations, intermediate-value root existence/uniqueness
(`ewShapeCubic_existsUnique_root`, `ew_vev_unique_in_window`), and `EwVevHypotheses` on `ℝ`,
split behind the `QOU/Transcendental/` boundary (`epic qou-dk7p`).
-/

set_option autoImplicit false

namespace QOU.StandardModel.EwVevDecomposition

open QOU.Archimedean (gaussBonnetArea firstBetti bringZeroModeValue)
open QOU.Archimedean.BringSchwingerNormalizationDerivation
  (habiroNorm IsUnifiedBringFixedPoint)

/-- Carrier-genus rule on `ℝ` (`p = Real.pi`). -/
noncomputable def carrierRuleZeroMode (G : ℝ) : ℝ := 2 * G / gaussBonnetArea 4

/-- Surface-genus rule on `ℝ` (`p = Real.pi`). -/
noncomputable def surfaceRuleZeroMode (g : ℝ) : ℝ := firstBetti g / gaussBonnetArea g

theorem carrierRule_ew : carrierRuleZeroMode (ewSeifertGenusSum : ℝ) = ewBringZeroMode := rfl

theorem surfaceRule_em : surfaceRuleZeroMode 4 = bringZeroModeValue := by
  have h := surfaceRuleP_em (K := ℝ) Real.pi_ne_zero
  unfold QOU.Archimedean.bringZeroModeValueP at h
  rw [Ring.inverse_eq_inv', ← div_eq_mul_inv] at h
  exact h

theorem carrierRule_em :
    carrierRuleZeroMode ((torusKnotSeifertGenus 2 9 : ℝ) + torusKnotSeifertGenus 3 5) =
      4 / (3 * Real.pi) :=
  carrierRuleP_em Real.pi_ne_zero

theorem carrierRule_em_ne :
    carrierRuleZeroMode ((torusKnotSeifertGenus 2 9 : ℝ) + torusKnotSeifertGenus 3 5) ≠
      bringZeroModeValue := by
  have h := carrierRuleP_em_ne (K := ℝ) Real.pi_ne_zero
  unfold QOU.Archimedean.bringZeroModeValueP at h
  rw [Ring.inverse_eq_inv', ← div_eq_mul_inv] at h
  exact h

theorem surfaceRule_ew_ne : surfaceRuleZeroMode 4 ≠ ewBringZeroMode := by
  rw [ewBringZeroMode_eq_one_div_pi, ← (show ewBringZeroModeP Real.pi = 1 / Real.pi by rw [ewBringZeroModeP_eq_inverse _ (isUnit_iff_ne_zero.mpr two_ne_zero) (isUnit_iff_ne_zero.mpr three_ne_zero), Ring.inverse_eq_inv', one_div])]
  exact surfaceRuleP_ew_ne Real.pi_ne_zero

theorem no_single_zero_mode_rule :
    carrierRuleZeroMode ((torusKnotSeifertGenus 2 9 : ℝ) + torusKnotSeifertGenus 3 5) ≠
        bringZeroModeValue ∧
      surfaceRuleZeroMode 4 ≠ ewBringZeroMode :=
  ⟨carrierRule_em_ne, surfaceRule_ew_ne⟩

theorem loop_sign_both_imp (T G q c α : ℝ) (hα : α ≠ 0) (hH : habiroNorm q ≠ 0)
    (hm : IsUnifiedBringFixedPoint (-1) T G q c α)
    (hp : IsUnifiedBringFixedPoint 1 T G q c α) : c * α = 1 := by
  unfold IsUnifiedBringFixedPoint at hm hp
  have h0 : 2 * α * habiroNorm q * (1 - c * α) = 0 := by linear_combination hm - hp
  have h2 : (2 : ℝ) * α * habiroNorm q ≠ 0 :=
    mul_ne_zero (mul_ne_zero (by norm_num) hα) hH
  rcases mul_eq_zero.mp h0 with h | h
  · exact absurd h h2
  · linarith

theorem ewFixedPointCubic_eq_shape (q α : ℝ) :
    ewFixedPointCubic q α =
      ewShapeCubic (ewFixedPointConst q) (ewHabiroNorm q) (ewLoopContraction q) α := by
  have hh : ewHabiroNorm q = ewHabiroNormP Real.pi q := by
    unfold ewHabiroNorm ewHabiroNormP
    rw [Ring.inverse_eq_inv', div_eq_mul_inv]
  have hc : ewFixedPointConst q = ewFixedPointConstP Real.pi q := by
    unfold ewFixedPointConst ewFixedPointConstP
    rw [ewBringZeroMode_eq_one_div_pi, (show ewBringZeroModeP Real.pi = 1 / Real.pi by rw [ewBringZeroModeP_eq_inverse _ (isUnit_iff_ne_zero.mpr two_ne_zero) (isUnit_iff_ne_zero.mpr three_ne_zero), Ring.inverse_eq_inv', one_div])]
  have hcub : ewFixedPointCubic q α = ewFixedPointCubicP Real.pi q α := by
    unfold ewFixedPointCubic ewFixedPointCubicP
    rw [hc, hh]
  rw [hcub, hc, hh]
  exact ewFixedPointCubicP_eq_shape Real.pi q α

/-- **Existence and uniqueness (IVT on `ℝ`).** Under `T > 0`, `H ≥ 0`, `c ≥ 0`,
`12·c·H + 4·H·T < T³`, the cubic `ewShapeCubic T H c` has a unique root in `(0, 2/T)`, for either
loop sign. -/
theorem ewShapeCubic_existsUnique_root {T H c : ℝ} (hT : 0 < T) (hH : 0 ≤ H) (hc : 0 ≤ c)
    (hHT : 12 * c * H + 4 * H * T < T ^ 3) :
    ∃! α : ℝ, α ∈ Set.Ioo 0 (2 / T) ∧ ewShapeCubic T H c α = 0 := by
  set t : ℝ := 2 / T with ht
  have htpos : 0 < t := by positivity
  have htT : t * T = 2 := by rw [ht]; field_simp
  have hT3 : 0 < T ^ 3 := by positivity
  have hcH : 0 ≤ c * H := mul_nonneg hc hH
  have hHt : H * t ^ 2 < 1 := by
    have e : H * t ^ 2 * T ^ 3 = 4 * H * T := by
      have : H * t ^ 2 * T ^ 3 = H * (t * T) ^ 2 * T := by ring
      rw [this, htT]; ring
    by_contra hcon
    push_neg at hcon
    have : T ^ 3 ≤ H * t ^ 2 * T ^ 3 := by nlinarith
    nlinarith
  have hcHt : c * H * t ^ 3 < 1 := by
    have e : c * H * t ^ 3 * T ^ 3 = 8 * (c * H) := by
      have : c * H * t ^ 3 * T ^ 3 = c * H * (t * T) ^ 3 := by ring
      rw [this, htT]; ring
    by_contra hcon
    push_neg at hcon
    have : T ^ 3 ≤ c * H * t ^ 3 * T ^ 3 := by nlinarith
    nlinarith
  have hP0 : ewShapeCubic T H c 0 = -1 := by unfold ewShapeCubic; ring
  have hPt : 0 < ewShapeCubic T H c t := by
    have hct : 0 ≤ c * H * t ^ 3 := by positivity
    have hht : 0 ≤ H * t ^ 2 := by positivity
    have : ewShapeCubic T H c t = ewLoopSign * (H * t ^ 2 - c * H * t ^ 3) + t * T - 1 := by
      unfold ewShapeCubic; ring
    rw [this, htT]
    rcases ewLoopSign_cases (K := ℝ) with h | h <;> rw [h] <;> linarith
  have hcont : ContinuousOn (ewShapeCubic T H c) (Set.Icc 0 t) := by
    have : Continuous (ewShapeCubic T H c) := by
      unfold ewShapeCubic; fun_prop
    exact this.continuousOn
  have hmem : (0 : ℝ) ∈ Set.Ioo (ewShapeCubic T H c 0) (ewShapeCubic T H c t) := by
    rw [hP0]; exact ⟨by norm_num, hPt⟩
  obtain ⟨α, hα, hPα⟩ := intermediate_value_Ioo htpos.le hcont hmem
  refine ⟨α, ⟨hα, hPα⟩, ?_⟩
  rintro β ⟨hβ, hPβ⟩
  have hmono := ewShapeCubic_strictMonoOn hT hH hc hHT
  exact hmono.injOn ⟨hβ.1.le, hβ.2.le⟩ ⟨hα.1.le, hα.2.le⟩ (hPβ.trans hPα.symm)

theorem ew_vev_unique_in_window (q α_v : ℝ) [inst : ElectroweakVevFixedPointClass q α_v]
    (hT : 0 < ewFixedPointConst q)
    (hHT : 12 * ewLoopContraction q * ewHabiroNorm q + 4 * ewHabiroNorm q * ewFixedPointConst q <
      (ewFixedPointConst q) ^ 3)
    (hH : 0 ≤ ewHabiroNorm q) (hwin : α_v < 2 / ewFixedPointConst q) (β : ℝ)
    (hβ : β ∈ Set.Ioo 0 (2 / ewFixedPointConst q)) (hPβ : ewFixedPointCubic q β = 0) :
    β = α_v := by
  have hroot := (ew_vev_is_fixed_point_root q α_v).1
  rw [ewFixedPointCubic_eq_shape] at hroot hPβ
  obtain ⟨γ, _, huniq⟩ :=
    ewShapeCubic_existsUnique_root hT hH (ewLoopContraction_nonneg q) hHT
  have e1 := huniq β ⟨hβ, hPβ⟩
  have e2 := huniq α_v ⟨⟨inst.alpha_v_pos, hwin⟩, hroot⟩
  rw [e1, e2]

/-- Six named hypotheses (`§3b-cond`, NO instance) on `ℝ`. -/
class EwVevHypotheses (q Nv treeTerm zeroMode s c αloop : ℝ) : Prop where
  Nv_pos : 0 < Nv
  assembly : Nv = treeTerm + zeroMode + s * αloop * ewHabiroNorm q * (1 - c * αloop)
  tree : treeTerm = ewDressedTreeComplexity q
  zero_mode : zeroMode = carrierRuleZeroMode (ewSeifertGenusSum : ℝ)
  sign : s = ewLoopSign
  c_loop : c = ewLoopContraction q
  self_consistency : αloop * Nv = 1

theorem ewVevHypotheses_imp_class (q Nv treeTerm zeroMode s c αloop : ℝ)
    [hyp : EwVevHypotheses q Nv treeTerm zeroMode s c αloop] :
    ElectroweakVevFixedPointClass q αloop := by
  have hh : ewHabiroNorm q = ewHabiroNormP Real.pi q := by
    unfold ewHabiroNorm ewHabiroNormP
    rw [Ring.inverse_eq_inv', div_eq_mul_inv]
  have hc : ewFixedPointConst q = ewFixedPointConstP Real.pi q := by
    unfold ewFixedPointConst ewFixedPointConstP
    rw [ewBringZeroMode_eq_one_div_pi, (show ewBringZeroModeP Real.pi = 1 / Real.pi by rw [ewBringZeroModeP_eq_inverse _ (isUnit_iff_ne_zero.mpr two_ne_zero) (isUnit_iff_ne_zero.mpr three_ne_zero), Ring.inverse_eq_inv', one_div])]
  have hfp : IsElectroweakVevFixedPoint q αloop ↔ IsElectroweakVevFixedPointP Real.pi q αloop := by
    unfold IsElectroweakVevFixedPoint IsElectroweakVevFixedPointP
    rw [hc, hh, one_div, Ring.inverse_eq_inv']
  letI : EwVevHypothesesP Real.pi q Nv treeTerm zeroMode s c αloop :=
    ⟨hyp.Nv_pos, by rw [← hh]; exact hyp.assembly, hyp.tree, hyp.zero_mode,
      hyp.sign, hyp.c_loop, hyp.self_consistency⟩
  have hP := ewVevHypothesesP_imp_class Real.pi q Nv treeTerm zeroMode s c αloop
  exact ⟨hP.alpha_v_pos, hfp.mpr hP.fixed_point⟩

end QOU.StandardModel.EwVevDecomposition
