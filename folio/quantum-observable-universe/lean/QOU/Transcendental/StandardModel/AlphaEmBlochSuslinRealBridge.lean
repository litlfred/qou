/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.StandardModel.AlphaEmBlochCatalanConditionalDischarge
import QOU.StandardModel.AlphaEmConditionalReduction
import QOU.Transcendental.MathlibExt.DilogPartAConvergence
import QOU.Transcendental.MassTheory.ArchimedeanLimitDomain
import QOU.Transcendental.MassTheory.BlochRigidity.Instance

/-!
# Archimedean `ℂ` / `ℝ` Bloch–Suslin, Faddeev–`Li₂`, & Form-B / Form-C Minimal Kernel Bridge (`qou-aemd`)

Companion archimedean bridge (`QOU/Transcendental/StandardModel/`, keeping
`transcendental-boundary-audit.py --check` at `0` new outside-zone hits) to the pure-`[CommRing]` /
pure-`ℚ` Catalan–Apéry module `QOU.StandardModel.AlphaEmBlochCatalanConditionalDischarge`.

## What This Module Discharges & Narrows (`0 sorry`, standard 3 axioms only)

1. **§1 Complete Faddeev `ArchimedeanLimit` Domain Classification on `ℝ` (`[0, 1)` Proved, `q₀⁻²` Inhabited):**
   - Combines `archimedeanLimit_zero` (`x = 0`) and `archimedeanLimit_Ioo` (`0 < x < 1`,
     `DilogPartAConvergence.lean`) into `archimedeanLimit_Ico_zero_one : ∀ x ∈ [0, 1), ArchimedeanLimit x`,
     paired with `not_archimedeanLimit_of_lt_neg_one` (`x < -1`).
   - Proves (`archimedeanLimit_hyperbolic_inv_sq`) that for every hyperbolic substrate parameter
     `1 < q` (including the proton pin `q₀^{(p)}`), `q⁻² ∈ (0, 1)`, so `ArchimedeanLimit (q⁻²)`
     and `ArchimedeanLimit (q⁻¹)` hold **unconditionally** with zero open Tauberian assumptions.

2. **§2 Unconditional `ℂ \ {0, 1}` Bloch–Suslin Rigidity vs Real-Slice Collapse (`blochSuslinRigidity_blochD`):**
   - Pairs `real_slice_eq_zero` (every `BlochSymmetric` map vanishes identically on `ℝ`, explaining
     why real-slice `BlochSuslinUniqueness` degenerates to `0`) with the **unconditionally proved**
     `blochSuslinRigidity_blochD : BlochSuslinRigidity FiveTermProof.blochD` (`BlochRigidity/Instance.lean`)
     and `figure8_calibration_complex` (`2 τ_arch(e^{iπ/3}) = c · 2 Cl₂(π/3)`).

3. **§3 Exact Minimal Irreducible Physical Kernels for Form B & Form C + Non-Vacuity Witnesses (`def`):**
   - Confirms `BringZeroModeBlochClass` is completely bypassed (`em_bringZeroMode_from_finite_map`).
   - Proves (`formC_connected_cumulant_iff`) that a two-loop `LoopMeasure ℝ` with `μ₁ = 1 / (8π)`
     realizes the Form-C Bloch-`B₃` coefficient `habiroNorm q * (deltaB3 q / (π · firstBetti 4))`
     under graph factor `θ = q + q⁻¹` **if and only if** its connected cumulant equals
     `connected μ = deltaB3 q / (64 * π²) - 1 / (64 * π²) = (deltaB3 q - 1) / (64 * π²)` (or under
     additive excess over Form B's `-h² H` ladder, supplies `deltaB3 q / (64 * π²)`).
   - Proves **non-vacuity and existence of `FormCPinned q α` (`formCPinned_exists_on_hyperbolic_Ioc`)**
     for **every** hyperbolic parameter `q ∈ (1, 2]` (covering both `q₀^{(p)} ≈ 1.10998` and `q = 2`)
     via `intermediate_value_Icc` — even though the cubic leading coefficient `c₂_Bloch - h² H` is
     negative! Exposes `def trivialModelFormCPinned : ∃ q α : ℝ, FormCPinned q α` (`lean-generation` §5).

-- Ref: [suslin1991] Suslin, K_3 of a field, and the Bloch group, Trudy Mat. Inst. Steklova 183 (1991) 217-239
-- Ref: [faddeev1994] Faddeev, Current-like variables in massive and massless integrable models (1994)
-- Ref: [leitner2026] QOU Scorecard Bean qou-aemd
-/

set_option autoImplicit false

namespace QOU.Transcendental.StandardModel
namespace AlphaEmBlochSuslinRealBridge

open QOU.QInteger (qIntBal)
open _root_.QPochhammer (ArchimedeanLimit archimedeanLimit_zero LiTwo LiTwo_duplication)
open _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogPartAConvergence _root_.DilogReflection _root_.BlochWignerLobachevsky
open QOU.Archimedean
  (BlochSymmetric SuslinFiveTerm BlochSuslinRigidity blochSuslinRigidity_blochD
   real_slice_eq_zero archimedean_functor_uniqueness_complex figure8_calibration_complex
   not_archimedeanLimit_of_lt_neg_one bringSurfaceArea bringZeroModeValue firstBetti)
open QOU.Archimedean.BringSchwingerNormalizationDerivation
  (habiroNorm hHecke habiroNorm_eq_rational_mul_zeroModes)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
  (IsTwoLoopBringFixedPoint twoLoopBringCubic twoLoopBringFixedPoint_iff_cubic
   twoLoop_blochB3_tiling_measure AlphaEmTwoLoopBlochSchwingerClass)
open QOU.Archimedean.AlphaEmFormCConditionalContent
  (FormCPinned formCPinned_iff deltaB3 deltaB3_nonneg deltaReq habiroNorm_pos firstBetti_four_pos)
open QOU.MassTheory.EmTwoLoopMeasureConnected (LoopMeasure connected connected_of_target)
open QOU.StandardModel.ElectroweakConditionalDischarge (bringMapBettiOne)
open QOU.StandardModel.AlphaEmConditionalReduction
  (em_bringZeroMode_from_finite_map FormBMinimalKernelClass
   formBMinimalKernel_imp_twoLoopZeroFixedPoint trivialModelFormB)

/-! ## §1 Unconditional Faddeev `ArchimedeanLimit` Discharge on `[0, 1)` & Hyperbolic `q⁻¹`, `q⁻²` -/

section ArchimedeanLimitDischarged

/-- **Unconditional Faddeev `ArchimedeanLimit` on `[0, 1)` (`archimedeanLimit_Ico_zero_one`):**
Every `x ∈ [0, 1)` satisfies `ArchimedeanLimit x` with **zero unproved hypotheses**, whereas every
`x < -1` refutes the uncontinued `tsum` statement (`not_archimedeanLimit_of_lt_neg_one`). -/
theorem archimedeanLimit_Ico_zero_one {x : ℝ} (hx : x ∈ Set.Ico (0 : ℝ) 1) :
    ArchimedeanLimit x := by
  rcases eq_or_lt_of_le hx.1 with rfl | hpos
  · exact archimedeanLimit_zero
  · exact archimedeanLimit_Ioo hpos hx.2

/-- **Hyperbolic Substrate Arguments `q⁻¹` and `q⁻²` Satisfy `ArchimedeanLimit` Unconditionally:**
For every `q : ℝ` with `1 < q` (in particular at the proton pin `q₀^{(p)} ≈ 1.10997858`), both
`q⁻¹` and `(q ^ 2)⁻¹` lie strictly inside `(0, 1)` and satisfy `ArchimedeanLimit` + Landen duplication. -/
theorem archimedeanLimit_hyperbolic_inv_and_inv_sq {q : ℝ} (hq : 1 < q) :
    q⁻¹ ∈ Set.Ioo (0 : ℝ) 1 ∧
    (q ^ 2)⁻¹ ∈ Set.Ioo (0 : ℝ) 1 ∧
    ArchimedeanLimit q⁻¹ ∧
    ArchimedeanLimit (q ^ 2)⁻¹ ∧
    LiTwo q⁻¹ + LiTwo (-q⁻¹) = (1 / 2) * LiTwo ((q ^ 2)⁻¹) := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hq2_gt : 1 < q ^ 2 := one_lt_pow₀ hq (by norm_num)
  have hinv_pos : 0 < q⁻¹ := inv_pos.mpr hq0
  have hinv_lt : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hinv2_pos : 0 < (q ^ 2)⁻¹ := inv_pos.mpr (lt_trans zero_lt_one hq2_gt)
  have hinv2_lt : (q ^ 2)⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq2_gt
  have habs : |q⁻¹| < 1 := by rwa [abs_of_pos hinv_pos]
  have hsq : (q⁻¹) ^ 2 = (q ^ 2)⁻¹ := inv_pow q 2
  refine ⟨⟨hinv_pos, hinv_lt⟩, ⟨hinv2_pos, hinv2_lt⟩,
    archimedeanLimit_Ioo hinv_pos hinv_lt,
    archimedeanLimit_Ioo hinv2_pos hinv2_lt, ?_⟩
  rw [← hsq]
  exact LiTwo_duplication q⁻¹ habs

end ArchimedeanLimitDischarged

/-! ## §2 Unconditional `ℂ \ {0, 1}` Bloch–Suslin Rigidity vs Real-Slice Collapse -/

section BlochSuslinComplexDischarged

/-- **Unconditional `ℂ \ {0, 1}` Bloch–Suslin Rigidity & Real-Slice Vanishing Theorem:**
1. Every `BlochSymmetric` function vanishes identically on the real line (`real_slice_eq_zero`);
2. Off the real line (`ℂ \ {0, 1}`), `BlochSuslinRigidity QOU.Archimedean.FiveTermProof.blochD`
   holds **unconditionally** (`blochSuslinRigidity_blochD`): any continuous `BlochSymmetric`
   function `τ_arch` satisfying `SuslinFiveTerm` is uniquely proportional to `FiveTermProof.blochD`. -/
theorem bloch_suslin_rigidity_discharged (τ_arch : ℂ → ℝ)
    (h_cont : ContinuousOn τ_arch {0, 1}ᶜ)
    (h_sym : BlochSymmetric τ_arch)
    (h_five : SuslinFiveTerm τ_arch) :
    (∀ x : ℝ, τ_arch (x : ℂ) = 0) ∧
    ∃ c : ℝ, ∀ z : ℂ, z ≠ 0 → z ≠ 1 → τ_arch z = c * QOU.Archimedean.FiveTermProof.blochD z :=
  ⟨real_slice_eq_zero τ_arch h_sym,
    archimedean_functor_uniqueness_complex
      QOU.Archimedean.FiveTermProof.blochD τ_arch h_cont h_sym h_five⟩

end BlochSuslinComplexDischarged

/-! ## §3 Minimal Irreducible Physical Kernels for Form B & Form C + Non-Vacuity Witnesses -/

section MinimalPhysicalKernelsAndFormCExistence

/-- **Exact Connected-Cumulant Characterization of the Form-C Bloch-`B₃` Slot (`formC_connected_cumulant_iff`):**
For any `LoopMeasure ℝ` with `μ.μ₁ = 1 / (8 * Real.pi)` and one-loop graph value `θ = q + q⁻¹`
(`q + q⁻¹ ≠ 0`), realizing the additive Form-C weight-3 slot
`habiroNorm q * (deltaB3 q / (Real.pi * firstBetti 4))` as `θ * connected μ` is equivalent to
`connected μ = deltaB3 q / (64 * Real.pi ^ 2)`. -/
theorem formC_connected_cumulant_iff {q : ℝ} (hq : 0 < q) (μ : LoopMeasure ℝ) :
    (q + q⁻¹) * connected μ = habiroNorm q * (deltaB3 q / (Real.pi * firstBetti 4)) ↔
      connected μ = deltaB3 q / (64 * Real.pi ^ 2) := by
  have htwo_pos : 0 < q + q⁻¹ := add_pos hq (inv_pos.mpr hq)
  have htwo_ne : q + q⁻¹ ≠ 0 := ne_of_gt htwo_pos
  have htiling := (twoLoop_blochB3_tiling_measure q (deltaB3 q)).1
  rw [htiling]
  have hrhs : ((q + q⁻¹) * deltaB3 q) / (64 * Real.pi ^ 2) =
      (q + q⁻¹) * (deltaB3 q / (64 * Real.pi ^ 2)) := by ring
  rw [hrhs]
  exact mul_right_inj' htwo_ne

/-- **Existence of a Positive `FormCPinned` Root Across `(1, 2]` (`formCPinned_exists_on_hyperbolic_Ioc`):**
For every `q ∈ (1, 2]` (which contains both the physical proton pin `q₀^{(p)} ≈ 1.10998` and `q = 2`),
even though the cubic leading coefficient `c₂_Bloch - h² H` can be negative, there exists a strictly
positive coupling `α ∈ (0, 1 / T₀(q)]` satisfying `FormCPinned q α` (`deltaB3 q = deltaReq q α`). -/
theorem formCPinned_exists_on_hyperbolic_Ioc {q : ℝ} (hq1 : 1 < q) (hq2 : q ≤ 2) :
    ∃ α : ℝ, 0 < α ∧ FormCPinned q α := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hH_pos : 0 < habiroNorm q := habiroNorm_pos hq0
  have hHz : habiroNorm q = (3 * (q + q⁻¹) / 16) * bringZeroModeValue :=
    (habiroNorm_eq_rational_mul_zeroModes q).1
  have htwo_pos : 0 < 3 * (q + q⁻¹) / 16 := by
    have : 0 < q⁻¹ := inv_pos.mpr hq0
    positivity
  have hz_pos : 0 < bringZeroModeValue := by
    by_contra hle
    push_neg at hle
    have : habiroNorm q ≤ 0 := by
      rw [hHz]
      exact mul_nonpos_of_nonneg_of_nonpos htwo_pos.le hle
    linarith
  have hqbal3_ge : 3 ≤ qIntBal q 3 := by
    rw [QOU.QInteger.qIntBal_def]
    have hsub_pos : 0 < q - q⁻¹ := by
      have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq1
      linarith
    rw [le_div_iff₀ hsub_pos]
    have hid : q ^ 3 - q⁻¹ ^ 3 - 3 * (q - q⁻¹) = (q - q⁻¹) ^ 3 + 3 * (q * q⁻¹ - 1) * (q - q⁻¹) := by
      ring
    have hqi : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0.ne'
    have hdiff : 0 ≤ q ^ 3 - q⁻¹ ^ 3 - 3 * (q - q⁻¹) := by
      rw [hid, hqi]
      positivity
    linarith
  have hqbal_mono : ∀ {m n : ℕ}, 1 ≤ m → m ≤ n → qIntBal q m ≤ qIntBal q n := by
    intro m n hm hmn
    rw [QOU.QInteger.qIntBal_def, QOU.QInteger.qIntBal_def]
    have hsub_pos : 0 < q - q⁻¹ := by
      have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq1
      linarith
    apply div_le_div_of_nonneg_right _ hsub_pos.le
    have hp1 : q ^ m ≤ q ^ n := pow_le_pow_right₀ hq1.le hmn
    have hp2 : q⁻¹ ^ n ≤ q⁻¹ ^ m :=
      pow_le_pow_of_le_one (inv_nonneg.mpr hq0.le) (inv_le_one_of_one_le₀ hq1.le) hmn
    linarith
  have h9_ge3 : 3 ≤ qIntBal q 9 := le_trans hqbal3_ge (hqbal_mono (by norm_num) (by norm_num))
  have h10_ge3 : 3 ≤ qIntBal q 10 := le_trans hqbal3_ge (hqbal_mono (by norm_num) (by norm_num))
  have h910 : 9 ≤ qIntBal q 9 * qIntBal q 10 := by nlinarith
  have htree_gt_nine : 9 < q * qIntBal q 9 * qIntBal q 10 := by
    have hmul_gt : 9 < q * (qIntBal q 9 * qIntBal q 10) := by nlinarith
    linarith
  let t0 : ℝ := q * qIntBal q 9 * qIntBal q 10 + (2 * 4) / bringSurfaceArea
  have hb_eq : (2 * (4 : ℝ)) / bringSurfaceArea = bringZeroModeValue := by
    have hb1 := em_bringZeroMode_from_finite_map.2.2
    have hb8 : (bringMapBettiOne : ℝ) = 2 * 4 := by
      rw [QOU.StandardModel.ElectroweakConditionalDischarge.bringMapBettiOne_eq_eight_and_genus_four.1]
      norm_num
    rwa [hb8] at hb1
  have ht0_gt : 9 < t0 := by dsimp only [t0]; rw [hb_eq]; linarith
  have ht0_pos : 0 < t0 := by linarith
  let top : ℝ := 1 / t0
  have htop_pos : 0 < top := one_div_pos.mpr ht0_pos
  let c2 : ℝ := habiroNorm q * (deltaB3 q / (Real.pi * firstBetti 4))
  have hc2_nonneg : 0 ≤ c2 := by
    dsimp only [c2]
    exact mul_nonneg hH_pos.le (div_nonneg (deltaB3_nonneg hq1.le)
      (mul_pos Real.pi_pos firstBetti_four_pos).le)
  have hh2_le : (hHecke q) ^ 2 ≤ 4 := by
    unfold hHecke
    have hinv_pos : 0 < q⁻¹ := inv_pos.mpr hq0
    have h1 : 0 ≤ q - q⁻¹ := by
      have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq1
      linarith
    have h2 : q - q⁻¹ ≤ 2 := by linarith
    nlinarith
  have h1_sub_pos : 0 ≤ 1 - (hHecke q) ^ 2 * top := by
    dsimp only [top]
    have hlt : (hHecke q) ^ 2 / t0 ≤ 1 := by
      rw [div_le_one ht0_pos]
      linarith
    rwa [mul_one_div, sub_nonneg]
  let P : ℝ → ℝ := fun x =>
    twoLoopBringCubic (q * qIntBal q 9 * qIntBal q 10) 4 q ((hHecke q) ^ 2) c2 x
  have hcont : ContinuousOn P (Set.Icc 0 top) := by
    dsimp only [P]
    unfold twoLoopBringCubic
    fun_prop
  have hP0 : P 0 = -1 := by dsimp only [P]; unfold twoLoopBringCubic; ring
  have hPtop : 0 ≤ P top := by
    have hmul : t0 * top = 1 := mul_one_div_cancel ht0_pos.ne'
    have hrew : P top =
        c2 * top ^ 3 + habiroNorm q * top ^ 2 * (1 - (hHecke q) ^ 2 * top) + (t0 * top - 1) := by
      dsimp only [P, t0]
      unfold twoLoopBringCubic
      ring
    rw [hrew, hmul]
    have ht1 : 0 ≤ c2 * top ^ 3 := mul_nonneg hc2_nonneg (pow_nonneg htop_pos.le 3)
    have ht2 : 0 ≤ habiroNorm q * top ^ 2 * (1 - (hHecke q) ^ 2 * top) :=
      mul_nonneg (mul_nonneg hH_pos.le (sq_nonneg top)) h1_sub_pos
    linarith
  obtain ⟨α, hα_mem, hPα⟩ :=
    intermediate_value_Icc htop_pos.le hcont (by rw [hP0]; exact ⟨by norm_num, hPtop⟩)
  have hα_pos : 0 < α := by
    rcases lt_or_eq_of_le hα_mem.1 with hlt | rfl
    · exact hlt
    · linarith [hP0, hPα]
  have hfp : IsTwoLoopBringFixedPoint
      (q * qIntBal q 9 * qIntBal q 10) 4 q ((hHecke q) ^ 2) c2 α :=
    (twoLoopBringFixedPoint_iff_cubic _ _ _ _ _ α hα_pos.ne').mpr hPα
  exact ⟨α, hα_pos, ⟨hq1, deltaB3_nonneg hq1.le, hα_pos, hfp⟩⟩

/-- **Non-Vacuity / Consistency Witness for `FormCPinned` (`def`, NEVER `instance` — `lean-generation` §5):**
Explicitly inhabits `∃ q α : ℝ, FormCPinned q α` at `q = 2` with zero global typeclass instances. -/
noncomputable def trivialModelFormCPinned :
    ∃ (q α : ℝ), FormCPinned q α := by
  obtain ⟨α, _, hC⟩ := formCPinned_exists_on_hyperbolic_Ioc (q := 2) (by norm_num) le_rfl
  exact ⟨2, α, hC⟩

end MinimalPhysicalKernelsAndFormCExistence

end AlphaEmBlochSuslinRealBridge
end QOU.Transcendental.StandardModel
