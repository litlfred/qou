/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Electroweak `F6` (Custodial Two-Stage LR Threshold Running) & `F7` (Form C Bloch `B_3` Defect)

Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` formalization
(`0 sorry`, `0 Matrix`, `0 [Field]`, `0 Classical`, `0 ℝ`/`ℂ`/`ℚ`, `0` custom axioms) narrowing:

## Section 1 — `F6`: Custodial Two-Stage Left-Right Weinberg Threshold Running
Building on the 4D custodial Higgs bidoublet `Φ = V_L ⊗ V_R ≅ V_0 ⊕ V_1` (`N_H = 1, N_Φ = 1`,
PRs `#18917` & `#18929`; Pati–Salam 1974; Mohapatra–Senjanović 1975/1980; Machacek–Vaughn 1983;
Chang–Mohapatra–Parida 1984; Amaldi–de Boer–Fürstenau 1991; Furey–Hughes 2022):
* `f6_beta_identities_ng_cancel`: 30-fold cleared one-loop SM & LR beta identities and exact
  determinant gap `Δ_det = C_IR - C_UV = 30 (22 + N_H - 2 N_Φ - 2 N_χ - 10 N_Δ)` (`N_g` cancels).
* `f6_triangle_shift_law` & `f6_custodial_nh1_decouples_tIR`: at `N_H = 1` (single SM Higgs inside
  custodial `Φ`), `t_IR` drops out identically from the minimal-SM coupling triangle `T_SM1`,
  fixing `(16500 + 630 N_χ + 1140 N_Δ) t_UV = -T_SM1` independently of `u_U` and `t_IR`.
* `f6_custodial_cell_determinants`: non-degeneracy of all four minimal custodial cells
  (`630, 570, 330, 360`).
* `f6_two_stage_cleared_scale_solve` & `f6_scales_unique_of_det_pos`: exact cleared solutions for
  `(t_UV, t_IR)` from `(u_U, A_em, u_3)` (zero free log-lengths once couplings & content are given).
* `f6_physical_hierarchy_window_iff`: for `Δ_det > 0`, `M_Z < M_R < M_U` (`t_IR > 0 ∧ t_UV > 0`)
  holds iff `C_UV (u_U - u_3) < 210 (3 A_em - 8 u_U) < C_IR (u_U - u_3)`, yielding the exact lower
  bound `(1680 + C_IR) u_U > 630 A_em + C_IR u_3` (`2010 u_U > 630 A_em + 330 u_3` at `N_H = 1`).
* `f6_sin2_cleared_exact_formula`: eliminates both `t_UV` and `t_IR` into a single cleared affine
  formula for `1680 Δ_det A_em sin²θ_W(M_Z)`.
* `CustodialTwoStageLRPremise` (`§3b-cond`, zero global instances) +
  `custodialTwoStageLR_fixes_scales`.

## Section 2 — `F7`: Two-Loop Form C Bloch `B_3` Defect (`Δ = ζ(3) - Li_3(q⁻²)`)
Complementing `QOU.Core.FormCModeCountAndBringRatio` and `QOU.Core.FormCQDilogBridge`:
* `f7_termwise_doubling_window`: for `0 < λ < 1` and `n ≥ 1`,
  `1 - λⁿ < 1 - λ^(2n) < 2 (1 - λⁿ)`, forcing `Δ(q) < Δ(q²) < 2 Δ(q)`.
* `f7_fermi_slot_half_to_three_quarters`: `2 Δ₁ < 4 Δ₁ - Δ₂ < 3 Δ₁` (so a Fermi mode counts
  strictly between `1/2` and `3/4` of a Bose mode).
* `f7_bose_fermi_integer_uniqueness`: for ALL `b f : ℕ`,
  `4 b Δ₁ + f (4 Δ₁ - Δ₂) = 4 Δ₁ ↔ b = 1 ∧ f = 0` (uniquely forces 1 Bose, 0 Fermi modes).
* `f7_nth_mode_bar_splitting` & `f7_bar_even_negative_and_bar_odd_pos`:
  `2 (1 - qi^(2n)) = -(qⁿ - qiⁿ)² + (q^(2n) - qi^(2n))` (`n = 1`: `2(1 - qi²) = -h² + [2]_q h`),
  proving the bar-even part is strictly negative for all `q > 1, n ≥ 1` so `Δ_{B_3} > 0` is 100%
  bar-odd.
* `f7_effective_action_sextic_sign`: in the zero-mode effective action `S(A)`,
  `8 π (N + 2)(N + 4) v = H (Δ - 8 π h²)`, hence `v < 0 ↔ Δ < 8 π h²`.
* `f7_formC_vs_formB_shift_cleared`: exact cleared shift `N_C - N_B` between Form C and Form B.
* `FormCTwoLoopBosePremise` (`§3b-cond`, zero global instances) +
  `formCTwoLoopBose_fixes_mode_and_sextic`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.ElectroweakF6F7RunningBridge

/-! ## Section 1: `F6` — Custodial Two-Stage Left-Right Threshold Running -/

section F6TwoStageLR

variable {R : Type*} [CommRing R]

/-- 30-fold cleared one-loop SM hypercharge slope `B_1^SM = 40 N_g + 3 N_H`. -/
def B1SM (Ng NH : R) : R := 40 * Ng + 3 * NH

/-- 30-fold cleared one-loop SM `SU(2)_L` slope `B_2^SM = 40 N_g - 220 + 5 N_H`. -/
def B2SM (Ng NH : R) : R := 40 * Ng - 220 + 5 * NH

/-- 30-fold cleared one-loop `SU(3)_c` slope `B_3 = 40 N_g - 330`. -/
def B3QCD (Ng : R) : R := 40 * Ng - 330

/-- 30-fold cleared one-loop LR `U(1)_{B-L}` slope `B_{BL}^LR = 40 N_g + 15 N_χ + 90 N_Δ`. -/
def BBL (Ng Nchi NDel : R) : R := 40 * Ng + 15 * Nchi + 90 * NDel

/-- 30-fold cleared one-loop LR `SU(2)_{L,R}` slope
`B_2^LR = 40 N_g - 220 + 10 N_Φ + 5 N_χ + 20 N_Δ`. -/
def B2LR (Ng NPhi Nchi NDel : R) : R :=
  40 * Ng - 220 + 10 * NPhi + 5 * Nchi + 20 * NDel

/-- 30-fold cleared one-loop LR matched hypercharge slope
`B_1^LR = 40 N_g - 132 + 6 N_Φ + 9 N_χ + 48 N_Δ`. -/
def B1LR (Ng NPhi Nchi NDel : R) : R :=
  40 * Ng - 132 + 6 * NPhi + 9 * Nchi + 48 * NDel

/-- Electromagnetic linear combination `C_IR = 5 B_1^SM + 3 B_2^SM`. -/
def CIR (Ng NH : R) : R := 5 * B1SM Ng NH + 3 * B2SM Ng NH

/-- Electromagnetic linear combination `C_UV = 5 B_1^LR + 3 B_2^LR`. -/
def CUV (Ng NPhi Nchi NDel : R) : R :=
  5 * B1LR Ng NPhi Nchi NDel + 3 * B2LR Ng NPhi Nchi NDel

/-- Exact two-stage determinant gap `Δ_det = C_IR - C_UV`. -/
def detGap (NH NPhi Nchi NDel : R) : R :=
  30 * (22 + NH - 2 * NPhi - 2 * Nchi - 10 * NDel)

/-- Minimal-SM coupling triangle `T_SM1(u_1, u_2, u_3) = 115 u_1 - 333 u_2 + 218 u_3`. -/
def triSM1 (u1 u2 u3 : R) : R := 115 * u1 - 333 * u2 + 218 * u3

/-- **Exact beta-polynomial & determinant-gap identities (`N_g` cancels identically):**
1. `5 B_1^LR = 3 B_2^LR + 2 B_{BL}^LR` (LR hypercharge embedding);
2. `B_1^LR - B_2^LR = 88 - 4 N_Φ + 4 N_χ + 28 N_Δ` and `B_1^SM - B_2^SM = 220 - 2 N_H`;
3. `C_IR - C_UV = detGap(N_H, N_Φ, N_χ, N_Δ)` (independent of `N_g`);
4. At `N_g = 3`: `B_3 = -210`, `C_IR = 300 + 30 N_H`, `C_UV = -360 + 60 N_Φ + 60 N_χ + 300 N_Δ`. -/
theorem f6_beta_identities_ng_cancel (Ng NH NPhi Nchi NDel : R) :
    5 * B1LR Ng NPhi Nchi NDel = 3 * B2LR Ng NPhi Nchi NDel + 2 * BBL Ng Nchi NDel ∧
    B1LR Ng NPhi Nchi NDel - B2LR Ng NPhi Nchi NDel = 88 - 4 * NPhi + 4 * Nchi + 28 * NDel ∧
    B1SM Ng NH - B2SM Ng NH = 220 - 2 * NH ∧
    CIR Ng NH - CUV Ng NPhi Nchi NDel = detGap NH NPhi Nchi NDel ∧
    B3QCD (3 : R) = -210 ∧
    CIR (3 : R) NH = 300 + 30 * NH ∧
    CUV (3 : R) NPhi Nchi NDel = -360 + 60 * NPhi + 60 * Nchi + 300 * NDel := by
  unfold CIR CUV detGap
  unfold B1LR B2LR BBL B1SM B2SM B3QCD
  refine ⟨by ring, by ring, by ring, by ring, by norm_num, by ring, by ring⟩

/-- **Minimal-SM coupling-triangle shift law (`N_g` cancels identically):**
For `u_i = u_U + B_i^LR t_UV + B_i^SM t_IR` (`i = 1, 2, 3`),
`triSM1 u1 u2 u3 = -(13860 + 2640 N_Φ + 630 N_χ + 1140 N_Δ) t_UV - 1320 (N_H - 1) t_IR`. -/
theorem f6_triangle_shift_law (uU Ng NH NPhi Nchi NDel tUV tIR : R) :
    triSM1
      (uU + B1LR Ng NPhi Nchi NDel * tUV + B1SM Ng NH * tIR)
      (uU + B2LR Ng NPhi Nchi NDel * tUV + B2SM Ng NH * tIR)
      (uU + B3QCD Ng * tUV + B3QCD Ng * tIR) =
      -(13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDel) * tUV - 1320 * (NH - 1) * tIR := by
  unfold triSM1 B1LR B2LR B1SM B2SM B3QCD
  ring

/-- **Custodial minimal Higgs (`N_H = 1, N_Φ = 1`) completely decouples `t_IR` from `T_SM1`:**
Under the single-doublet custodial bidoublet (`N_H = 1, N_Φ = 1`), the `t_IR` term vanishes
identically, fixing `(16500 + 630 N_χ + 1140 N_Δ) t_UV = -triSM1` independently of `u_U` and `t_IR`. -/
theorem f6_custodial_nh1_decouples_tIR (uU Ng Nchi NDel tUV tIR : R) :
    triSM1
      (uU + B1LR Ng 1 Nchi NDel * tUV + B1SM Ng 1 * tIR)
      (uU + B2LR Ng 1 Nchi NDel * tUV + B2SM Ng 1 * tIR)
      (uU + B3QCD Ng * tUV + B3QCD Ng * tIR) =
      -(16500 + 630 * Nchi + 1140 * NDel) * tUV := by
  rw [f6_triangle_shift_law]
  ring

/-- **Determinant values across the four minimal custodial scalar cells (`N_g = 3`):**
All four minimal custodial cells have strictly positive determinant gap `detGap`:
`(1,1,0,0) → 630`, `(1,1,1,0) → 570`, `(1,1,0,1) → 330`, `(2,1,0,1) → 360`. -/
theorem f6_custodial_cell_determinants :
    detGap (1 : R) 1 0 0 = 630 ∧
    detGap (1 : R) 1 1 0 = 570 ∧
    detGap (1 : R) 1 0 1 = 330 ∧
    detGap (2 : R) 1 0 1 = 360 := by
  unfold detGap
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- **Exact cleared two-stage scale solve (`N_g = 3`, zero free log-lengths):**
Given `u_3 = u_U - 210 (t_UV + t_IR)` and `3 A_em - 8 u_U = C_UV t_UV + C_IR t_IR`,
both log-periods `(t_UV, t_IR)` are uniquely determined by `(u_U, A_em, u_3)` via:
* `Δ_det * (210 t_UV) = C_IR (u_U - u_3) - 210 (3 A_em - 8 u_U)`
* `Δ_det * (210 t_IR) = 210 (3 A_em - 8 u_U) - C_UV (u_U - u_3)`. -/
theorem f6_two_stage_cleared_scale_solve (NH NPhi Nchi NDel uU Aem u3 tUV tIR : R)
    (h3 : u3 = uU - 210 * (tUV + tIR))
    (hem : 3 * Aem - 8 * uU = CUV 3 NPhi Nchi NDel * tUV + CIR 3 NH * tIR) :
    detGap NH NPhi Nchi NDel * (210 * tUV) =
      CIR 3 NH * (uU - u3) - 210 * (3 * Aem - 8 * uU) ∧
    detGap NH NPhi Nchi NDel * (210 * tIR) =
      210 * (3 * Aem - 8 * uU) - CUV 3 NPhi Nchi NDel * (uU - u3) := by
  have hdet : CIR (3 : R) NH - CUV (3 : R) NPhi Nchi NDel = detGap NH NPhi Nchi NDel :=
    (f6_beta_identities_ng_cancel 3 NH NPhi Nchi NDel).2.2.2.1
  refine ⟨?_, ?_⟩
  · linear_combination CIR 3 NH * h3 + 210 * hem - (210 * tUV) * hdet
  · linear_combination -CUV 3 NPhi Nchi NDel * h3 - 210 * hem - (210 * tIR) * hdet

/-- **Exact cleared two-stage Weinberg-angle elimination (`t_UV, t_IR` eliminated):**
Under `u_3 = u_U - 210 (t_UV + t_IR)`, `3 A_em - 8 u_U = C_UV t_UV + C_IR t_IR`, and
`8 A_em sin2 = 3 A_em - 5 ((B_1^LR - B_2^LR) t_UV + (B_1^SM - B_2^SM) t_IR)`,
multiplying by `210 Δ_det` eliminates BOTH `t_UV` and `t_IR` identically over `[CommRing R]`. -/
theorem f6_sin2_cleared_exact_formula (NH NPhi Nchi NDel uU Aem u3 tUV tIR sin2 : R)
    (h3 : u3 = uU - 210 * (tUV + tIR))
    (hem : 3 * Aem - 8 * uU = CUV 3 NPhi Nchi NDel * tUV + CIR 3 NH * tIR)
    (hs2 : 8 * Aem * sin2 =
      3 * Aem - 5 * ((B1LR 3 NPhi Nchi NDel - B2LR 3 NPhi Nchi NDel) * tUV +
                     (B1SM 3 NH - B2SM 3 NH) * tIR)) :
    210 * detGap NH NPhi Nchi NDel * (8 * Aem * sin2) =
      210 * detGap NH NPhi Nchi NDel * (3 * Aem)
      - 5 * (B1LR 3 NPhi Nchi NDel - B2LR 3 NPhi Nchi NDel) *
          (CIR 3 NH * (uU - u3) - 210 * (3 * Aem - 8 * uU))
      - 5 * (B1SM 3 NH - B2SM 3 NH) *
          (210 * (3 * Aem - 8 * uU) - CUV 3 NPhi Nchi NDel * (uU - u3)) := by
  have ⟨hUV, hIR⟩ := f6_two_stage_cleared_scale_solve NH NPhi Nchi NDel uU Aem u3 tUV tIR h3 hem
  linear_combination
    210 * detGap NH NPhi Nchi NDel * hs2
    - 5 * (B1LR 3 NPhi Nchi NDel - B2LR 3 NPhi Nchi NDel) * hUV
    - 5 * (B1SM 3 NH - B2SM 3 NH) * hIR

section F6Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Uniqueness of `(t_UV, t_IR)` whenever `detGap > 0`:** -/
theorem f6_scales_unique_of_det_pos (NH NPhi Nchi NDel uU Aem u3 tUV tIR tUV' tIR' : K)
    (hdet : 0 < detGap NH NPhi Nchi NDel)
    (h3 : u3 = uU - 210 * (tUV + tIR))
    (hem : 3 * Aem - 8 * uU = CUV 3 NPhi Nchi NDel * tUV + CIR 3 NH * tIR)
    (h3' : u3 = uU - 210 * (tUV' + tIR'))
    (hem' : 3 * Aem - 8 * uU = CUV 3 NPhi Nchi NDel * tUV' + CIR 3 NH * tIR') :
    tUV = tUV' ∧ tIR = tIR' := by
  have ⟨hUV, hIR⟩ := f6_two_stage_cleared_scale_solve NH NPhi Nchi NDel uU Aem u3 tUV tIR h3 hem
  have ⟨hUV', hIR'⟩ := f6_two_stage_cleared_scale_solve NH NPhi Nchi NDel uU Aem u3 tUV' tIR' h3' hem'
  have hpos : (0 : K) < 210 * detGap NH NPhi Nchi NDel := by linarith
  have hUV_eq : tUV = tUV' := by
    have hmul : (210 * detGap NH NPhi Nchi NDel) * (tUV - tUV') = 0 := by
      linear_combination hUV - hUV'
    rcases lt_trichotomy (tUV - tUV') 0 with hlt | heq | hgt
    · have : (210 * detGap NH NPhi Nchi NDel) * (tUV - tUV') < 0 :=
        mul_neg_of_pos_of_neg hpos hlt
      linarith
    · linarith
    · have : 0 < (210 * detGap NH NPhi Nchi NDel) * (tUV - tUV') := mul_pos hpos hgt
      linarith
  have hIR_eq : tIR = tIR' := by
    have hmul : (210 * detGap NH NPhi Nchi NDel) * (tIR - tIR') = 0 := by
      linear_combination hIR - hIR'
    rcases lt_trichotomy (tIR - tIR') 0 with hlt | heq | hgt
    · have : (210 * detGap NH NPhi Nchi NDel) * (tIR - tIR') < 0 :=
        mul_neg_of_pos_of_neg hpos hlt
      linarith
    · linarith
    · have : 0 < (210 * detGap NH NPhi Nchi NDel) * (tIR - tIR') := mul_pos hpos hgt
      linarith
  exact ⟨hUV_eq, hIR_eq⟩

/-- **Exact physical scale-hierarchy window (`M_Z < M_R < M_U`):**
Whenever `detGap > 0`, `0 < t_UV ∧ 0 < t_IR` holds iff `u_U` satisfies the exact two-sided
threshold inequalities:
* Lower bound (`t_UV > 0`, `M_R < M_U`): `630 A_em + C_IR u_3 < (1680 + C_IR) u_U`;
* Upper bound (`t_IR > 0`, `M_Z < M_R`): `(1680 + C_UV) u_U < 630 A_em + C_UV u_3`. -/
theorem f6_physical_hierarchy_window_iff (NH NPhi Nchi NDel uU Aem u3 tUV tIR : K)
    (hdet : 0 < detGap NH NPhi Nchi NDel)
    (h3 : u3 = uU - 210 * (tUV + tIR))
    (hem : 3 * Aem - 8 * uU = CUV 3 NPhi Nchi NDel * tUV + CIR 3 NH * tIR) :
    (0 < tUV ∧ 0 < tIR) ↔
      (630 * Aem + CIR 3 NH * u3 < (1680 + CIR 3 NH) * uU ∧
       (1680 + CUV 3 NPhi Nchi NDel) * uU < 630 * Aem + CUV 3 NPhi Nchi NDel * u3) := by
  have ⟨hUV, hIR⟩ := f6_two_stage_cleared_scale_solve NH NPhi Nchi NDel uU Aem u3 tUV tIR h3 hem
  have hpos : (0 : K) < 210 * detGap NH NPhi Nchi NDel := by linarith
  have hrew1 : CIR 3 NH * (uU - u3) - 210 * (3 * Aem - 8 * uU) =
      (1680 + CIR 3 NH) * uU - (630 * Aem + CIR 3 NH * u3) := by ring
  have hrew2 : 210 * (3 * Aem - 8 * uU) - CUV 3 NPhi Nchi NDel * (uU - u3) =
      (630 * Aem + CUV 3 NPhi Nchi NDel * u3) - (1680 + CUV 3 NPhi Nchi NDel) * uU := by ring
  constructor
  · rintro ⟨htUV, htIR⟩
    have h1 : 0 < detGap NH NPhi Nchi NDel * (210 * tUV) := by
      have : detGap NH NPhi Nchi NDel * (210 * tUV) = (210 * detGap NH NPhi Nchi NDel) * tUV := by
        ring
      rw [this]; exact mul_pos hpos htUV
    have h2 : 0 < detGap NH NPhi Nchi NDel * (210 * tIR) := by
      have : detGap NH NPhi Nchi NDel * (210 * tIR) = (210 * detGap NH NPhi Nchi NDel) * tIR := by
        ring
      rw [this]; exact mul_pos hpos htIR
    rw [hUV, hrew1] at h1
    rw [hIR, hrew2] at h2
    exact ⟨by linarith, by linarith⟩
  · rintro ⟨hlo, hhi⟩
    have h1 : 0 < (210 * detGap NH NPhi Nchi NDel) * tUV := by
      have : (210 * detGap NH NPhi Nchi NDel) * tUV = detGap NH NPhi Nchi NDel * (210 * tUV) := by
        ring
      rw [this, hUV, hrew1]; linarith
    have h2 : 0 < (210 * detGap NH NPhi Nchi NDel) * tIR := by
      have : (210 * detGap NH NPhi Nchi NDel) * tIR = detGap NH NPhi Nchi NDel * (210 * tIR) := by
        ring
      rw [this, hIR, hrew2]; linarith
    refine ⟨?_, ?_⟩
    · rcases le_or_gt tUV 0 with hle | hgt
      · have := mul_nonpos_of_nonneg_of_nonpos hpos.le hle; linarith
      · exact hgt
    · rcases le_or_gt tIR 0 with hle | hgt
      · have := mul_nonpos_of_nonneg_of_nonpos hpos.le hle; linarith
      · exact hgt

/-- **Specialization of the lower bound at custodial `N_H = 1` (`C_IR = 330`):**
Physical `M_R < M_U` requires `2010 u_U > 630 A_em + 330 u_3`. -/
theorem f6_custodial_nh1_lower_bound (NPhi Nchi NDel uU Aem u3 tUV tIR : K)
    (hdet : 0 < detGap 1 NPhi Nchi NDel)
    (h3 : u3 = uU - 210 * (tUV + tIR))
    (hem : 3 * Aem - 8 * uU = CUV 3 NPhi Nchi NDel * tUV + CIR 3 1 * tIR)
    (htUV : 0 < tUV) (htIR : 0 < tIR) :
    630 * Aem + 330 * u3 < 2010 * uU := by
  have hwin := (f6_physical_hierarchy_window_iff 1 NPhi Nchi NDel uU Aem u3 tUV tIR hdet h3 hem).mp
    ⟨htUV, htIR⟩
  have hCIR : CIR (3 : K) 1 = 330 := by
    have := (f6_beta_identities_ng_cancel (3 : K) 1 NPhi Nchi NDel).2.2.2.2.2.1
    linarith
  have h1 := hwin.1
  rw [hCIR] at h1
  linarith

end F6Ordered

/-- **`CustodialTwoStageLRPremise` (`§3b-cond`, NO global instance):**
Fixes the IR Higgs count to `N_H = 1` and UV custodial bidoublet count to `N_Φ = 1` (from
`Φ = V_L ⊗ V_R`), leaving only the LR-breaking scalar choice `(N_χ, N_Δ)` and the coupling inputs
`(u_U, A_em, u_3)` — with BOTH log-lengths `(t_UV, t_IR)` forced rather than free. -/
class CustodialTwoStageLRPremise (Nchi NDel uU Aem u3 tUV tIR : R) : Prop where
  qcd_running : u3 = uU - 210 * (tUV + tIR)
  em_running : 3 * Aem - 8 * uU = CUV 3 1 Nchi NDel * tUV + CIR 3 1 * tIR

/-- Under `CustodialTwoStageLRPremise`, both `(t_UV, t_IR)` satisfy the exact cleared formulas
with `C_IR = 330` and `Δ_det = 30 (21 - 2 N_χ - 10 N_Δ)`. -/
theorem custodialTwoStageLR_fixes_scales (Nchi NDel uU Aem u3 tUV tIR : R)
    [inst : CustodialTwoStageLRPremise Nchi NDel uU Aem u3 tUV tIR] :
    detGap 1 1 Nchi NDel * (210 * tUV) =
      330 * (uU - u3) - 210 * (3 * Aem - 8 * uU) ∧
    detGap 1 1 Nchi NDel * (210 * tIR) =
      210 * (3 * Aem - 8 * uU) - (-300 + 60 * Nchi + 300 * NDel) * (uU - u3) := by
  have ⟨hUV, hIR⟩ :=
    f6_two_stage_cleared_scale_solve 1 1 Nchi NDel uU Aem u3 tUV tIR inst.qcd_running inst.em_running
  have hCIR : CIR (3 : R) 1 = 330 := by
    have := (f6_beta_identities_ng_cancel (3 : R) 1 1 Nchi NDel).2.2.2.2.2.1
    linear_combination this
  have hCUV : CUV (3 : R) 1 Nchi NDel = -300 + 60 * Nchi + 300 * NDel := by
    have := (f6_beta_identities_ng_cancel (3 : R) 1 1 Nchi NDel).2.2.2.2.2.2
    linear_combination this
  rw [hCIR] at hUV
  rw [hCUV] at hIR
  exact ⟨hUV, hIR⟩

end F6TwoStageLR

/-! ## Section 2: `F7` — Two-Loop Form C Bloch `B_3` Defect (`Δ = ζ(3) - Li_3(q⁻²)`) -/

section F7FormCBlochB3

section F7Ring

variable {R : Type*} [CommRing R]

/-- **Exact `n`-th mode bar-even / bar-odd splitting (`F7`):**
For every `n : ℕ` and reciprocal units `q * qi = 1`:
`2 (1 - qi^(2n)) = -(qⁿ - qiⁿ)² + (q^(2n) - qi^(2n))`.
At `n = 1`, `2 (1 - qi²) = -h² + [2]_q h` (`h = q - qi`, `[2]_q = q + qi`). -/
theorem f7_nth_mode_bar_splitting (q qi : R) (hq : q * qi = 1) (n : ℕ) :
    2 * (1 - qi ^ (2 * n)) = -(q ^ n - qi ^ n) ^ 2 + (q ^ (2 * n) - qi ^ (2 * n)) ∧
    2 * (1 - qi ^ 2) = -(q - qi) ^ 2 + (q + qi) * (q - qi) := by
  have hqn : q ^ n * qi ^ n = 1 := by
    rw [← mul_pow, hq, one_pow]
  have hq2n : q ^ (2 * n) = (q ^ n) ^ 2 := by rw [mul_comm, pow_mul]
  have hqi2n : qi ^ (2 * n) = (qi ^ n) ^ 2 := by rw [mul_comm, pow_mul]
  refine ⟨?_, ?_⟩
  · rw [hq2n, hqi2n]
    linear_combination -2 * hqn
  · linear_combination -2 * hq

/-- **Effective-action sextic coupling identity (`S(A) = ½ T |A|² + ¼ u |A|⁴ + ⅙ v |A|⁶`):**
Given `(N + 2)(N + 4) v = c₂ - H h²` and `8 p c₂ = H Δ` (`p` standing for `π`),
`8 p (N + 2)(N + 4) v = H (Δ - 8 p h²)` identically over `[CommRing R]`. -/
theorem f7_effective_action_sextic_identity (p H h2 c2 Δ N v : R)
    (hv : (N + 2) * (N + 4) * v = c2 - H * h2)
    (hc2 : 8 * p * c2 = H * Δ) :
    8 * p * (N + 2) * (N + 4) * v = H * (Δ - 8 * p * h2) := by
  linear_combination 8 * p * hv + hc2

/-- **Exact Form C vs Form B shift identity (`[CommRing R]`):**
If `N_C = T + α_C H (1 - h² α_C) + c₂ α_C²` and `N_B = T + α_B H (1 - h² α_B)`, then
`N_C - N_B = c₂ α_C² + H (α_C - α_B) (1 - h² (α_C + α_B))`. -/
theorem f7_formC_vs_formB_shift_cleared (T H h2 c2 NC αC NB αB : R)
    (hC : NC = T + αC * H * (1 - h2 * αC) + c2 * αC ^ 2)
    (hB : NB = T + αB * H * (1 - h2 * αB)) :
    NC - NB = c2 * αC ^ 2 + H * (αC - αB) * (1 - h2 * (αC + αB)) := by
  linear_combination hC - hB

end F7Ring

section F7Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Termwise doubling window for the `B_3` polylogarithm defect:**
For `0 < λ < 1` and every `n ≥ 1`, `0 < 1 - λⁿ < 1 - λ^(2n) < 2 (1 - λⁿ)`.
Summing with weight `1 / n³` places `Δ(q²)` strictly inside `(Δ(q), 2 Δ(q))`. -/
theorem f7_termwise_doubling_window (lam : K) (h0 : 0 < lam) (h1 : lam < 1) (n : ℕ) (hn : 1 ≤ n) :
    0 < 1 - lam ^ n ∧
    1 - lam ^ n < 1 - lam ^ (2 * n) ∧
    1 - lam ^ (2 * n) < 2 * (1 - lam ^ n) := by
  have hln_pos : 0 < lam ^ n := pow_pos h0 n
  have hln_lt1 : lam ^ n < 1 := pow_lt_one₀ h0.le h1 (by omega)
  have hfac : 1 - lam ^ (2 * n) = (1 + lam ^ n) * (1 - lam ^ n) := by
    have h2 : lam ^ (2 * n) = (lam ^ n) ^ 2 := by rw [mul_comm, pow_mul]
    rw [h2]; ring
  have hdiff : 0 < 1 - lam ^ n := sub_pos.mpr hln_lt1
  refine ⟨hdiff, ?_, ?_⟩
  · rw [hfac]
    have : (1 + lam ^ n) * (1 - lam ^ n) - (1 - lam ^ n) = lam ^ n * (1 - lam ^ n) := by ring
    have hpos : 0 < lam ^ n * (1 - lam ^ n) := mul_pos hln_pos hdiff
    linarith
  · rw [hfac]
    have : 2 * (1 - lam ^ n) - (1 + lam ^ n) * (1 - lam ^ n) = (1 - lam ^ n) ^ 2 := by ring
    have hsq : 0 < (1 - lam ^ n) ^ 2 := sq_pos_of_pos hdiff
    linarith

/-- **Fermi slot strict `(1/2, 3/4)` window:**
If `0 < Δ₁`, `Δ₁ < Δ₂`, and `Δ₂ < 2 Δ₁`, then `2 Δ₁ < 4 Δ₁ - Δ₂ < 3 Δ₁`. -/
theorem f7_fermi_slot_half_to_three_quarters (Δ1 Δ2 : K)
    (_h1 : 0 < Δ1) (hlo : Δ1 < Δ2) (hhi : Δ2 < 2 * Δ1) :
    2 * Δ1 < 4 * Δ1 - Δ2 ∧ 4 * Δ1 - Δ2 < 3 * Δ1 := by
  exact ⟨by linarith, by linarith⟩

/-- **Exact Bose–Fermi integer mode-uniqueness theorem (`F7`):**
For ANY `b f : ℕ` and ANY `Δ₁, Δ₂ : K` with `0 < Δ₁ < Δ₂ < 2 Δ₁`:
`4 b Δ₁ + f (4 Δ₁ - Δ₂) = 4 Δ₁ ↔ b = 1 ∧ f = 0`.
This proves purely algebraically that `b = 1` Bose mode and `f = 0` Fermi modes is the UNIQUE
non-negative integer mode content matching the Form C two-loop defect `Δ`. -/
theorem f7_bose_fermi_integer_uniqueness (Δ1 Δ2 : K)
    (h1 : 0 < Δ1) (hlo : Δ1 < Δ2) (hhi : Δ2 < 2 * Δ1) (b f : ℕ) :
    (b : K) * (4 * Δ1) + (f : K) * (4 * Δ1 - Δ2) = 4 * Δ1 ↔ b = 1 ∧ f = 0 := by
  have ⟨hF_lo, _⟩ := f7_fermi_slot_half_to_three_quarters Δ1 Δ2 h1 hlo hhi
  have hF_pos : 0 < 4 * Δ1 - Δ2 := by linarith
  constructor
  · intro heq
    match b with
    | 0 =>
      simp only [Nat.cast_zero, zero_mul, zero_add] at heq
      match f with
      | 0 => simp at heq; linarith
      | 1 => simp at heq; linarith
      | k + 2 =>
        have hk : (0 : K) ≤ (k : K) := Nat.cast_nonneg k
        have hfk : (2 : K) ≤ ((k + 2 : ℕ) : K) := by
          push_cast; linarith
        have h2 : 2 * (4 * Δ1 - Δ2) ≤ ((k + 2 : ℕ) : K) * (4 * Δ1 - Δ2) :=
          mul_le_mul_of_nonneg_right hfk hF_pos.le
        linarith
    | 1 =>
      simp only [Nat.cast_one, one_mul] at heq
      have hf0 : (f : K) * (4 * Δ1 - Δ2) = 0 := by linarith
      match f with
      | 0 => exact ⟨rfl, rfl⟩
      | k + 1 =>
        have hfk : (1 : K) ≤ ((k + 1 : ℕ) : K) := by
          have : (0 : K) ≤ (k : K) := Nat.cast_nonneg k
          push_cast; linarith
        have hpos : 0 < ((k + 1 : ℕ) : K) * (4 * Δ1 - Δ2) :=
          mul_pos (by linarith) hF_pos
        linarith
    | k + 2 =>
      have hbk : (2 : K) ≤ ((k + 2 : ℕ) : K) := by
        have : (0 : K) ≤ (k : K) := Nat.cast_nonneg k
        push_cast; linarith
      have hb_ge : 8 * Δ1 ≤ ((k + 2 : ℕ) : K) * (4 * Δ1) := by
        have : 8 * Δ1 = 2 * (4 * Δ1) := by ring
        rw [this]
        exact mul_le_mul_of_nonneg_right hbk (by linarith)
      have hf_ge : 0 ≤ (f : K) * (4 * Δ1 - Δ2) :=
        mul_nonneg (Nat.cast_nonneg f) hF_pos.le
      linarith
  · rintro ⟨rfl, rfl⟩
    simp

/-- **Bar-even negativity obstruction for every `B_3` mode (`q > 1, n ≥ 1`):**
For `1 < q` (`q * qi = 1`) and `n ≥ 1`, the bar-even part `-(qⁿ - qiⁿ)² < 0` is strictly negative
while the physical Bose weight `1 - qi^(2n) > 0` is strictly positive; hence positivity of
`Δ_{B_3}(q)` arises 100% from its bar-odd component. -/
theorem f7_bar_even_negative_and_bar_odd_pos (q qi : K) (hq : q * qi = 1) (hgt : 1 < q)
    (n : ℕ) (hn : 1 ≤ n) :
    -(q ^ n - qi ^ n) ^ 2 < 0 ∧ 0 < 1 - qi ^ (2 * n) ∧ 0 < q ^ (2 * n) - qi ^ (2 * n) := by
  have hqi_pos : 0 < qi := by
    rcases le_or_gt qi 0 with hle | hpos
    · have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) hle; linarith
    · exact hpos
  have hqi_lt1 : qi < 1 := by nlinarith
  have hqn_gt1 : 1 < q ^ n := one_lt_pow₀ hgt (by omega)
  have hqin_lt1 : qi ^ n < 1 := pow_lt_one₀ hqi_pos.le hqi_lt1 (by omega)
  have hq2n_gt1 : 1 < q ^ (2 * n) := one_lt_pow₀ hgt (by omega)
  have hqi2n_lt1 : qi ^ (2 * n) < 1 := pow_lt_one₀ hqi_pos.le hqi_lt1 (by omega)
  have hdiff_pos : 0 < q ^ n - qi ^ n := by linarith
  have hsq : 0 < (q ^ n - qi ^ n) ^ 2 := sq_pos_of_pos hdiff_pos
  exact ⟨by linarith, by linarith, by linarith⟩

/-- **Effective-action sextic sign criterion (`v < 0 ↔ Δ < 8 π h²`):**
For `p > 0`, `H > 0`, and `N ≥ 0` (so `8 p (N + 2)(N + 4) > 0`), the sextic coupling `v` of the
zero-mode effective action `S(A)` is strictly negative iff `Δ < 8 p h²`. -/
theorem f7_effective_action_sextic_sign (p H h2 c2 Δ N v : K)
    (hp : 0 < p) (hH : 0 < H) (hN : 0 ≤ N)
    (hv : (N + 2) * (N + 4) * v = c2 - H * h2)
    (hc2 : 8 * p * c2 = H * Δ) :
    v < 0 ↔ Δ < 8 * p * h2 := by
  have hid := f7_effective_action_sextic_identity p H h2 c2 Δ N v hv hc2
  have hcoeff : 0 < 8 * p * (N + 2) * (N + 4) := by
    have h1 : 0 < N + 2 := by linarith
    have h2' : 0 < N + 4 := by linarith
    positivity
  constructor
  · intro hvneg
    have hprod : 8 * p * (N + 2) * (N + 4) * v < 0 := mul_neg_of_pos_of_neg hcoeff hvneg
    rw [hid] at hprod
    rcases le_or_gt (8 * p * h2) Δ with hge | hlt
    · have : 0 ≤ H * (Δ - 8 * p * h2) := mul_nonneg hH.le (sub_nonneg.mpr hge)
      linarith
    · exact hlt
  · intro hlt
    have hrhs : H * (Δ - 8 * p * h2) < 0 := mul_neg_of_pos_of_neg hH (sub_neg.mpr hlt)
    rw [← hid] at hrhs
    rcases le_or_gt 0 v with hge | hvneg
    · have : 0 ≤ 8 * p * (N + 2) * (N + 4) * v := mul_nonneg hcoeff.le hge
      linarith
    · exact hvneg

end F7Ordered

/-- **`FormCTwoLoopBosePremise` (`§3b-cond`, NO global instance):**
Combines the `b, f : ℕ` thermal slot match `4 b Δ₁ + f (4 Δ₁ - Δ₂) = 4 Δ₁` with the effective-action
matching equations `(N + 2)(N + 4) v = c₂ - H h²` and `8 p c₂ = H Δ₁`. -/
class FormCTwoLoopBosePremise {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (p H h2 c2 Δ1 Δ2 N v : K) (b f : ℕ) : Prop where
  p_pos : 0 < p
  H_pos : 0 < H
  N_nonneg : 0 ≤ N
  delta_pos : 0 < Δ1
  delta_double_lo : Δ1 < Δ2
  delta_double_hi : Δ2 < 2 * Δ1
  mode_match : (b : K) * (4 * Δ1) + (f : K) * (4 * Δ1 - Δ2) = 4 * Δ1
  action_sextic : (N + 2) * (N + 4) * v = c2 - H * h2
  bloch_coeff : 8 * p * c2 = H * Δ1
  sub_threshold : Δ1 < 8 * p * h2

/-- Discharges `b = 1 ∧ f = 0 ∧ v < 0` directly from `FormCTwoLoopBosePremise`. -/
theorem formCTwoLoopBose_fixes_mode_and_sextic
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (p H h2 c2 Δ1 Δ2 N v : K) (b f : ℕ)
    [inst : FormCTwoLoopBosePremise p H h2 c2 Δ1 Δ2 N v b f] :
    b = 1 ∧ f = 0 ∧ v < 0 := by
  have ⟨hb, hf⟩ :=
    (f7_bose_fermi_integer_uniqueness Δ1 Δ2 inst.delta_pos inst.delta_double_lo
      inst.delta_double_hi b f).mp inst.mode_match
  have hv :=
    (f7_effective_action_sextic_sign p H h2 c2 Δ1 N v inst.p_pos inst.H_pos inst.N_nonneg
      inst.action_sextic inst.bloch_coeff).mpr inst.sub_threshold
  exact ⟨hb, hf, hv⟩

end F7FormCBlochB3

end QOU.StandardModel.ElectroweakF6F7RunningBridge
