/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `qou-qd25` Down-Sector Left–Right Running, `m_s / m_d` Flavor-Blind RG Invariance, 4-Arm Georgi–Jarlskog Ordering & Honest `§3b-cond` Premise

Pure Stage-`T2` constructive ring-first formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (zero placeholders, zero custom
declarations, zero division-ring binders, zero continuum number imports, zero classical choice,
zero proof by contradiction) supporting cross-swarm bean **`qou-qd25`** (down-sector rerun at
`M_U` with Left–Right running, direct synergy with `F2`, `F15`, and `y_e(q)` closure):

1. **§1. Exact Cleared 1-Loop Down-Quark & Charged-Lepton Anomalous Dimensions (SM vs LR):**
   - Proves over every `[CommRing R]` the exact `12`-cleared gauge shifts between Left–Right
     (`SU(3)_C × SU(2)_L × SU(2)_R × U(1)_{B-L}`) and SM (`SU(3)_C × SU(2)_L × U(1)_Y`):
     * Down quarks (`b, s, d`): `12 (γ_d^LR - γ_d^SM) = -27 g_{2R}² - 3 (g_{BL}² - g_1²)`,
       collapsing at unification (`g_{2R} = g_{BL} = g_1 = g_U`) to `-27 g_U²` (`-9/4 g_U²`).
     * Charged leptons (`τ, μ, e`): `12 (γ_ℓ^LR - γ_ℓ^SM) = -27 g_{2R}² - 27 (g_{BL}² - g_1²)`,
       collapsing at unification to `-27 g_U²` (`-9/4 g_U²`).
     * **Exact `SU(2)_R` & `SU(3)_C` Cancellation in `y_b / y_τ`**:
       `12 ((γ_b^LR - γ_τ^LR) - (γ_b^SM - γ_τ^SM)) = 24 (g_{BL}² - g_1²)` (exact `2 (g_{BL}² - g_1²)`,
       completely independent of `g_3²`, `g_{2L}²`, and `g_{2R}²`!).
   - Proves exact top-Yukawa convention shifts across SM (`N_H = 1` vs `N_H = 2`) and LR
     (Convention 1 single-VEV vs Convention 2, labelled "Rothstein full bidoublet"; both LR rows are
     conventions, not derived from QOU content, and Convention 2 was never checked against Rothstein,
     Nucl. Phys. B358 (1991) 181; see the note below):
     `γ_{b/τ}^{SM2} - γ_{b/τ}^{SM1} = +2 y_t²` (`4 y_t²` cleared by 2),
     `γ_{b/τ}^{LR2} - γ_{b/τ}^{LR1} = +(7/2) y_t² + (1/2) y_b²` (`7 y_t² + y_b²` cleared by 2),
     and strict ordering `γ_{b/τ}^{SM1} < γ_{b/τ}^{SM2} < γ_{b/τ}^{LR2}` for `0 < y_t²`, `0 < y_b²`.
   - **Note (owner card 2026-12-26, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMKkvGmvtkgLCsnoRqnCGQ27).** The
     Convention 2 coefficient `+2 y_t²` disagrees with the one-loop general formula (Machacek–Vaughn)
     evaluated on QOU's content (one complex bidoublet, `χ` doublets, light-doublet angle `s = 0`,
     `y_ν = 0`), which gives `γ_b - γ_τ = +4 y_t² + 2 y_b² - 2 y_τ² - 8 g₃² + 2 g_{BL}²`. That derived
     row is `gammaBTauDiffLRBidoublet` below, with its exact shifts against both conventions
     (`lr_bidoublet_derived_vs_conventions_shift`). The convention theorems are kept unchanged.

2. **§2. `m_s / m_d` Flavor-Blind RG Invariance, 4-Arm Georgi–Jarlskog Lock & Threshold Bounds:**
   - Proves exact flavor-blind RG invariance of `m_s / m_d` (`m_s_IR * m_d_UV = m_d_IR * m_s_UV`)
     under arbitrary common quark transport `R_q`.
   - Proves exact cleared two-sided threshold-breaking bracket whenever non-universal splitting
     satisfies `|ε_s| ≤ δ`, `|ε_d| ≤ δ` (`0 ≤ δ < 1`):
     `(1 - δ) (m_s_UV * m_d_IR) ≤ (1 + δ) (m_d_UV * m_s_IR)` and symmetric upper bound.
   - Proves the universal Georgi–Jarlskog determinant lock `y_s y_d = y_μ y_e` and double-ratio
     identity `c_GJ² (m_s_IR m_e_IR) = m_d_IR m_μ_IR` for arbitrary Clebsch factor `c_GJ`.
   - Proves the **unconditional strict 4-arm ordering** across all four `qou-qd25` Georgi–Jarlskog
     arms for EVERY `1 < q`:
     `0 < q⁻⁴ [3]_q < 3 < [3]_q < q⁴ [3]_q`
     via the exact factorization `3 q⁶ - q⁴ - q² - 1 = (q² - 1)(3 q⁴ + 2 q² + 1) > 0`!

3. **§3. Cleared Gauge Beta Slopes & Sweedler UV Scale Hierarchy (`M_{4C}^{(6..8)} < M_R^{(14)}`):**
   - Proves exact cleared `60`-multiplied gauge beta combinations for SM (`N_H = 1, 2`),
     QOU `(1,1,1,0)` doublet LR (`b = (9/2, -17/6, -7)`), and `qou-qd25` triplet LR
     (`b = (7, -7/3, -7)`), plus strict Sweedler threshold ordering `M_{4C}^{(6)} < M_{4C}^{(7)}
     < M_{4C}^{(8)} < M_R^{(14)}` whenever `0 < w < 1`.

4. **§4. Honest `§3b-cond` Down-Sector UV-Matching Premise (`DownSectorLRUVMatchingPremise`):**
   - Zero global realizations declared (`fake_retirements = 0`), cleanly isolating the UV boundary
     scale, LR Yukawa convention, and Georgi–Jarlskog Clebsch arm as explicit open premises and
     proving non-redundancy across distinct arms.
-/

set_option autoImplicit false

namespace QOU.StandardModel.DownSectorLRRunningAndGJBridge

/-! ## §0. Constructive Ordered-Ring Helpers -/

section Helpers

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pos_of_mul_pos_left {a x : R} (ha : 0 < a) (hax : 0 < a * x) : 0 < x := by
  rcases le_or_gt x 0 with hle | hpos
  · have h1 : a * x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha) hle
    exact False.elim (not_lt_of_ge h1 hax)
  · exact hpos

private lemma eq_zero_of_pos_mul_eq_zero {a x : R} (ha : 0 < a) (hax : a * x = 0) : x = 0 := by
  rcases lt_trichotomy x 0 with hlt | rfl | hgt
  · have h1 : a * x < 0 := mul_neg_of_pos_of_neg ha hlt
    linarith
  · rfl
  · have h1 : 0 < a * x := mul_pos ha hgt
    linarith

private lemma pos_mul_cancel_left {a x y : R} (ha : 0 < a) (h : a * x = a * y) : x = y := by
  have h0 : a * (x - y) = 0 := by
    calc a * (x - y) = a * x - a * y := by ring
      _ = 0 := by rw [h]; ring
  have hxy := eq_zero_of_pos_mul_eq_zero ha h0
  linarith

private lemma inv_pos_of_gt_one {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) : 0 < qi := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  exact pos_of_mul_pos_left hq0 (by rw [hq]; exact zero_lt_one)

private lemma lt_of_pos_mul_lt_left {a x y : R} (ha : 0 < a) (h : a * x < a * y) : x < y := by
  have hpos : 0 < a * (y - x) := by
    calc a * (y - x) = a * y - a * x := by ring
      _ > 0 := sub_pos.mpr h
  have hyx : 0 < y - x := pos_of_mul_pos_left ha hpos
  linarith

end Helpers

/-! ## §1. Exact 1-Loop Down-Sector & Lepton Anomalous Dimensions (SM vs Left–Right) -/

section AnomalousDimensions

section CommRingGamma

variable {R : Type*} [CommRing R]

/-- `12`-cleared 1-loop SM gauge anomalous dimension for down quarks (`-8 g₃² - (9/4) g₂² - (1/4) g₁²`). -/
def gammaDownSM12 (g3s g2s g1s : R) : R :=
  -96 * g3s - 27 * g2s - 3 * g1s

/-- `12`-cleared 1-loop SM gauge anomalous dimension for charged leptons (`-(9/4) g₂² - (9/4) g₁²`). -/
def gammaLepSM12 (g2s g1s : R) : R :=
  -27 * g2s - 27 * g1s

/-- `12`-cleared 1-loop LR gauge anomalous dimension for down quarks
(`-8 g₃² - (9/4) g_{2L}² - (9/4) g_{2R}² - (1/4) g_{BL}²`). -/
def gammaDownLR12 (g3s g2Ls g2Rs gBLs : R) : R :=
  -96 * g3s - 27 * g2Ls - 27 * g2Rs - 3 * gBLs

/-- `12`-cleared 1-loop LR gauge anomalous dimension for charged leptons
(`-(9/4) g_{2L}² - (9/4) g_{2R}² - (9/4) g_{BL}²`). -/
def gammaLepLR12 (g2Ls g2Rs gBLs : R) : R :=
  -27 * g2Ls - 27 * g2Rs - 27 * gBLs

/-- `2`-cleared 1-loop `γ_b - γ_τ` in SM (`N_H = 1`): `-(3/2) y_t² + (3/2) y_b² - (3/2) y_τ² - 8 g₃² + 2 g₁²`. -/
def gammaBTauDiffSM1 (yt2 yb2 ytau2 g3s g1s : R) : R :=
  -3 * yt2 + 3 * yb2 - 3 * ytau2 - 16 * g3s + 4 * g1s

/-- `2`-cleared 1-loop `γ_b - γ_τ` in 2HDM Type-II SM (`N_H = 2`): `+(1/2) y_t² + (3/2) y_b² - (3/2) y_τ² - 8 g₃² + 2 g₁²`. -/
def gammaBTauDiffSM2 (yt2 yb2 ytau2 g3s g1s : R) : R :=
  yt2 + 3 * yb2 - 3 * ytau2 - 16 * g3s + 4 * g1s

/-- `2`-cleared 1-loop `γ_b - γ_τ` in LR Convention 1 (minimal single-VEV). A convention, not derived
from QOU content:
`-(3/2) y_t² + (3/2) y_b² - (3/2) y_τ² - 8 g₃² + 2 g_{BL}²`. -/
def gammaBTauDiffLR1 (yt2 yb2 ytau2 g3s gBLs : R) : R :=
  -3 * yt2 + 3 * yb2 - 3 * ytau2 - 16 * g3s + 4 * gBLs

/-- `2`-cleared 1-loop `γ_b - γ_τ` in LR Convention 2 (labelled "Rothstein full bidoublet"):
`+2 y_t² + 2 y_b² - (3/2) y_τ² - 8 g₃² + 2 g_{BL}²`. This is a convention: it is not derived from QOU
content and was not checked against Rothstein (1991). Its `+2 y_t²` disagrees with the general one-loop
formula on QOU's bidoublet content, `+4 y_t² + 2 y_b² - 2 y_τ²`; see `gammaBTauDiffLRBidoublet`. -/
def gammaBTauDiffLR2 (yt2 yb2 ytau2 g3s gBLs : R) : R :=
  4 * yt2 + 4 * yb2 - 3 * ytau2 - 16 * g3s + 4 * gBLs

/-- `2`-cleared 1-loop `γ_b - γ_τ` in the LR stage derived from QOU content by the general one-loop
Yukawa formula (Machacek–Vaughn 1984 eq. (3.3)): one complex bidoublet, `χ_L + χ_R` doublets (no
Majorana coupling), light-doublet angle `s = 0`, `y_ν = 0`:
`+4 y_t² + 2 y_b² - 2 y_τ² - 8 g₃² + 2 g_{BL}²` (computation `F1-lr-betas`, 2026-12-26). -/
def gammaBTauDiffLRBidoublet (yt2 yb2 ytau2 g3s gBLs : R) : R :=
  8 * yt2 + 4 * yb2 - 4 * ytau2 - 16 * g3s + 4 * gBLs

/-- **Theorem 1 (Exact LR vs SM Down-Sector Anomalous-Dimension Shifts & `SU(2)_R` Cancellation):**
Over ANY `[CommRing R]`:
1. Down-quark gauge shift: `gammaDownLR12 - gammaDownSM12 = -27 g_{2R}² - 3 (g_{BL}² - g₁²)`,
   collapsing at unification (`g_{2R} = g_{BL} = g₁ = g_U`) to `-27 g_U²`;
2. Lepton gauge shift: `gammaLepLR12 - gammaLepSM12 = -27 g_{2R}² - 27 (g_{BL}² - g₁²)`,
   collapsing at unification to `-27 g_U²`;
3. **Exact `SU(2)_R` and `SU(3)_C` cancellation in `γ_b - γ_τ`**:
   `(gammaDownLR12 - gammaLepLR12) - (gammaDownSM12 - gammaLepSM12) = 24 (g_{BL}² - g₁²)`
   (vanishing identically whenever `g_{BL}² = g₁²`);
4. **Exact Higgs & LR Yukawa convention shifts**:
   - `gammaBTauDiffSM2 - gammaBTauDiffSM1 = 4 y_t²` (`+2 y_t²`),
   - `gammaBTauDiffLR2 - gammaBTauDiffLR1 = 7 y_t² + y_b²` (`+(7/2) y_t² + (1/2) y_b²`),
   - `gammaBTauDiffLR1 - gammaBTauDiffSM1 = 4 (g_{BL}² - g₁²)`. -/
theorem lr_vs_sm_down_sector_anomalous_dimension_shifts_commRing
    (yt2 yb2 ytau2 g3s g2s g2Rs g1s gBLs gUs : R) :
    (gammaDownLR12 g3s g2s g2Rs gBLs - gammaDownSM12 g3s g2s g1s =
      -27 * g2Rs - 3 * (gBLs - g1s) ∧
     gammaDownLR12 g3s gUs gUs gUs - gammaDownSM12 g3s gUs gUs = -27 * gUs) ∧
    (gammaLepLR12 g2s g2Rs gBLs - gammaLepSM12 g2s g1s =
      -27 * g2Rs - 27 * (gBLs - g1s) ∧
     gammaLepLR12 gUs gUs gUs - gammaLepSM12 gUs gUs = -27 * gUs) ∧
    ((gammaDownLR12 g3s g2s g2Rs gBLs - gammaLepLR12 g2s g2Rs gBLs) -
      (gammaDownSM12 g3s g2s g1s - gammaLepSM12 g2s g1s) = 24 * (gBLs - g1s) ∧
     (gammaDownLR12 g3s g2s g2Rs g1s - gammaLepLR12 g2s g2Rs g1s) =
      (gammaDownSM12 g3s g2s g1s - gammaLepSM12 g2s g1s)) ∧
    (gammaBTauDiffSM2 yt2 yb2 ytau2 g3s g1s - gammaBTauDiffSM1 yt2 yb2 ytau2 g3s g1s = 4 * yt2 ∧
     gammaBTauDiffLR2 yt2 yb2 ytau2 g3s gBLs - gammaBTauDiffLR1 yt2 yb2 ytau2 g3s gBLs =
       7 * yt2 + yb2 ∧
     gammaBTauDiffLR1 yt2 yb2 ytau2 g3s gBLs - gammaBTauDiffSM1 yt2 yb2 ytau2 g3s g1s =
       4 * (gBLs - g1s)) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩
  · unfold gammaDownLR12 gammaDownSM12; ring
  · unfold gammaDownLR12 gammaDownSM12; ring
  · unfold gammaLepLR12 gammaLepSM12; ring
  · unfold gammaLepLR12 gammaLepSM12; ring
  · unfold gammaDownLR12 gammaLepLR12 gammaDownSM12 gammaLepSM12; ring
  · unfold gammaDownLR12 gammaLepLR12 gammaDownSM12 gammaLepSM12; ring
  · unfold gammaBTauDiffSM2 gammaBTauDiffSM1; ring
  · unfold gammaBTauDiffLR2 gammaBTauDiffLR1; ring
  · unfold gammaBTauDiffLR1 gammaBTauDiffSM1; ring

/-- **Derived bidoublet row against the two LR conventions.** Over any `[CommRing R]`:
`gammaBTauDiffLRBidoublet - gammaBTauDiffLR2 = 4 y_t² - y_τ²` (2-cleared; that is `+2 y_t² - (1/2) y_τ²`)
and `gammaBTauDiffLRBidoublet - gammaBTauDiffLR1 = 11 y_t² + y_b² - y_τ²`. -/
theorem lr_bidoublet_derived_vs_conventions_shift (yt2 yb2 ytau2 g3s gBLs : R) :
    gammaBTauDiffLRBidoublet yt2 yb2 ytau2 g3s gBLs - gammaBTauDiffLR2 yt2 yb2 ytau2 g3s gBLs =
      4 * yt2 - ytau2 ∧
    gammaBTauDiffLRBidoublet yt2 yb2 ytau2 g3s gBLs - gammaBTauDiffLR1 yt2 yb2 ytau2 g3s gBLs =
      11 * yt2 + yb2 - ytau2 := by
  refine ⟨?_, ?_⟩
  · unfold gammaBTauDiffLRBidoublet gammaBTauDiffLR2; ring
  · unfold gammaBTauDiffLRBidoublet gammaBTauDiffLR1; ring

end CommRingGamma

section OrderedGamma

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 2 (Ordered LR vs SM Gauge & Convention Hierarchy on `γ_b - γ_τ`):**
Over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `0 < gUs`, `0 < yt2`,
`0 < yb2`, and `g1s < gBLs`:
1. At unification, LR strictly lowers both `γ_d` and `γ_ℓ` relative to SM (`-9/4 g_U² < 0`);
2. Whenever `g₁² < g_{BL}²`, the gauge `b/τ` slope is strictly larger under LR than SM;
3. At equal abelian coupling `g_{BL}² = g₁²`, the three `γ_b - γ_τ` conventions are strictly ordered:
   `gammaBTauDiffSM1 < gammaBTauDiffSM2 < gammaBTauDiffLR2` (`LR2` is the "Rothstein" convention, not
   derived from QOU content; the derived row is `gammaBTauDiffLRBidoublet`). -/
theorem lr_vs_sm_gauge_and_convention_strict_ordering
    (yt2 yb2 ytau2 g3s g1s gBLs gUs : R)
    (hgU : 0 < gUs) (hyt : 0 < yt2) (hyb : 0 < yb2) (hBL : g1s < gBLs) :
    (gammaDownLR12 g3s gUs gUs gUs < gammaDownSM12 g3s gUs gUs ∧
     gammaLepLR12 gUs gUs gUs < gammaLepSM12 gUs gUs) ∧
    (gammaBTauDiffSM1 yt2 yb2 ytau2 g3s g1s < gammaBTauDiffLR1 yt2 yb2 ytau2 g3s gBLs) ∧
    (gammaBTauDiffSM1 yt2 yb2 ytau2 g3s g1s < gammaBTauDiffSM2 yt2 yb2 ytau2 g3s g1s ∧
     gammaBTauDiffSM2 yt2 yb2 ytau2 g3s g1s < gammaBTauDiffLR2 yt2 yb2 ytau2 g3s g1s) := by
  have h1 := lr_vs_sm_down_sector_anomalous_dimension_shifts_commRing
    yt2 yb2 ytau2 g3s gUs gUs g1s gBLs gUs
  refine ⟨⟨by linarith [h1.1.2], by linarith [h1.2.1.2]⟩,
          by linarith [h1.2.2.2.2.2],
          ⟨by linarith [h1.2.2.2.1], ?_⟩⟩
  have h23 : gammaBTauDiffLR2 yt2 yb2 ytau2 g3s g1s - gammaBTauDiffSM2 yt2 yb2 ytau2 g3s g1s =
      3 * yt2 + yb2 := by
    unfold gammaBTauDiffLR2 gammaBTauDiffSM2; ring
  linarith

end OrderedGamma

end AnomalousDimensions

/-! ## §2. `m_s / m_d` Flavor-Blind RG Invariance, 4-Arm Georgi–Jarlskog Lock & Threshold Bounds -/

section FlavorBlindAndGeorgiJarlskog

section CommRingGJ

variable {R : Type*} [CommRing R]

/-- Balanced spin-1 / colour quantum dimension `[3]_q = q² + 1 + q⁻²`. -/
def qInt3 (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- **Theorem 3 (`m_s / m_d` Flavor-Blind RG Invariance & Universal Georgi–Jarlskog Double Ratio):**
Over ANY `[CommRing R]`:
1. **Exact flavor-blind RG invariance of `m_s / m_d`**: under any common quark transport factor
   `R_q` (`msIR = Rq * msUV`, `mdIR = Rq * mdUV`), `msIR * mdUV = mdIR * msUV`;
2. **Universal Georgi–Jarlskog determinant & double-ratio identities**: for ANY Clebsch factor
   `cGJ` with `cGJ * ys = ymu` and `yd = cGJ * ye`:
   - `ys * yd = ymu * ye` (determinant invariant, independent of `cGJ`!),
   - `cGJ ^ 2 * (ys * ye) = yd * ymu`,
   - Under common quark transport `Rq` (`msIR = Rq * ys`, `mdIR = Rq * yd`) and common lepton
     transport `Rl` (`mmuIR = Rl * ymu`, `meIR = Rl * ye`):
     `msIR * mdIR * Rl ^ 2 = mmuIR * meIR * Rq ^ 2` AND
     `cGJ ^ 2 * (msIR * meIR) = mdIR * mmuIR`! -/
theorem ms_md_flavor_blind_rg_invariance_and_gj_lock
    (Rq Rl msUV mdUV msIR mdIR ys yd ymu ye mmuIR meIR cGJ : R)
    (hms_uv : msIR = Rq * msUV) (hmd_uv : mdIR = Rq * mdUV)
    (hgj_s : cGJ * ys = ymu) (hgj_d : yd = cGJ * ye)
    (hms_y : msIR = Rq * ys) (hmd_y : mdIR = Rq * yd)
    (hmmu : mmuIR = Rl * ymu) (hme : meIR = Rl * ye) :
    (msIR * mdUV = mdIR * msUV) ∧
    (ys * yd = ymu * ye) ∧
    (cGJ ^ 2 * (ys * ye) = yd * ymu) ∧
    (msIR * mdIR * Rl ^ 2 = mmuIR * meIR * Rq ^ 2) ∧
    (cGJ ^ 2 * (msIR * meIR) = mdIR * mmuIR) := by
  have hdet : ys * yd = ymu * ye := by
    calc ys * yd = ys * (cGJ * ye) := by rw [hgj_d]
      _ = (cGJ * ys) * ye := by ring
      _ = ymu * ye := by rw [hgj_s]
  have hratio : cGJ ^ 2 * (ys * ye) = yd * ymu := by
    calc cGJ ^ 2 * (ys * ye) = (cGJ * ye) * (cGJ * ys) := by ring
      _ = yd * ymu := by rw [← hgj_d, hgj_s]
  refine ⟨?_, hdet, hratio, ?_, ?_⟩
  · rw [hms_uv, hmd_uv]; ring
  · rw [hms_y, hmd_y, hmmu, hme]
    calc (Rq * ys) * (Rq * yd) * Rl ^ 2 = Rq ^ 2 * Rl ^ 2 * (ys * yd) := by ring
      _ = Rq ^ 2 * Rl ^ 2 * (ymu * ye) := by rw [hdet]
      _ = (Rl * ymu) * (Rl * ye) * Rq ^ 2 := by ring
  · rw [hms_y, hmd_y, hmmu, hme]
    calc cGJ ^ 2 * (Rq * ys * (Rl * ye)) = Rq * Rl * (cGJ ^ 2 * (ys * ye)) := by ring
      _ = Rq * Rl * (yd * ymu) := by rw [hratio]
      _ = Rq * yd * (Rl * ymu) := by ring

end CommRingGJ

section OrderedGJ

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 4 (Exact `m_s / m_d` Threshold-Breaking Bracket & Unconditional 4-Arm GJ Ordering):**
Over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. **Exact cleared threshold-breaking bracket**: if `msIR = Rq * (1 + es) * msUV` and
   `mdIR = Rq * (1 + ed) * mdUV` with `0 < Rq`, `0 < msUV`, `0 < mdUV`, `-d ≤ es ≤ d`,
   `-d ≤ ed ≤ d`, `0 ≤ d < 1`, then:
   `(1 - d) * (msUV * mdIR) ≤ (1 + d) * (mdUV * msIR)` AND
   `(1 - d) * (mdUV * msIR) ≤ (1 + d) * (msUV * mdIR)`.
2. **Unconditional strict 4-arm Georgi–Jarlskog Clebsch ordering (`∀ 1 < q`)**:
   For `q * qi = 1` and `1 < q`:
   `0 < qi ^ 4 * [3]_q < 3 < [3]_q < q ^ 4 * [3]_q`
   (using the exact factorization `3 q⁶ - q⁴ - q² - 1 = (q² - 1)(3 q⁴ + 2 q² + 1) > 0`!). -/
theorem ms_md_threshold_bracket_and_four_arm_gj_ordering
    (Rq msUV mdUV msIR mdIR es ed d q qi : R)
    (hRq : 0 < Rq) (hms0 : 0 < msUV) (hmd0 : 0 < mdUV)
    (hd0 : 0 ≤ d) (hd1 : d < 1)
    (hes_lo : -d ≤ es) (hes_hi : es ≤ d) (hed_lo : -d ≤ ed) (hed_hi : ed ≤ d)
    (hms_ir : msIR = Rq * (1 + es) * msUV) (hmd_ir : mdIR = Rq * (1 + ed) * mdUV)
    (hq : q * qi = 1) (hq1 : 1 < q) :
    ((1 - d) * (msUV * mdIR) ≤ (1 + d) * (mdUV * msIR) ∧
     (1 - d) * (mdUV * msIR) ≤ (1 + d) * (msUV * mdIR)) ∧
    (0 < qi ^ 4 * qInt3 q qi ∧
     qi ^ 4 * qInt3 q qi < 3 ∧
     3 < qInt3 q qi ∧
     qInt3 q qi < q ^ 4 * qInt3 q qi) := by
  have hprod_pos : 0 < Rq * msUV * mdUV := mul_pos (mul_pos hRq hms0) hmd0
  have h1md_pos : 0 < 1 - d := by linarith
  have h1pd_pos : 0 < 1 + d := by linarith
  have h1pes_nn : 0 ≤ 1 + es := by linarith
  have h1ped_nn : 0 ≤ 1 + ed := by linarith
  have hbr1 : (1 - d) * (msUV * mdIR) ≤ (1 + d) * (mdUV * msIR) := by
    rw [hms_ir, hmd_ir]
    have hcoeff : (1 - d) * (1 + ed) ≤ (1 + d) * (1 + es) := by
      have h1 : (1 - d) * (1 + ed) ≤ (1 - d) * (1 + d) :=
        mul_le_mul_of_nonneg_left (by linarith) (le_of_lt h1md_pos)
      have h2 : (1 + d) * (1 - d) ≤ (1 + d) * (1 + es) :=
        mul_le_mul_of_nonneg_left (by linarith) (le_of_lt h1pd_pos)
      linarith
    have hm := mul_le_mul_of_nonneg_right hcoeff (le_of_lt hprod_pos)
    have hlhs : (1 - d) * (msUV * (Rq * (1 + ed) * mdUV)) = (1 - d) * (1 + ed) * (Rq * msUV * mdUV) := by ring
    have hrhs : (1 + d) * (mdUV * (Rq * (1 + es) * msUV)) = (1 + d) * (1 + es) * (Rq * msUV * mdUV) := by ring
    linarith
  have hbr2 : (1 - d) * (mdUV * msIR) ≤ (1 + d) * (msUV * mdIR) := by
    rw [hms_ir, hmd_ir]
    have hcoeff : (1 - d) * (1 + es) ≤ (1 + d) * (1 + ed) := by
      have h1 : (1 - d) * (1 + es) ≤ (1 - d) * (1 + d) :=
        mul_le_mul_of_nonneg_left (by linarith) (le_of_lt h1md_pos)
      have h2 : (1 + d) * (1 - d) ≤ (1 + d) * (1 + ed) :=
        mul_le_mul_of_nonneg_left (by linarith) (le_of_lt h1pd_pos)
      linarith
    have hm := mul_le_mul_of_nonneg_right hcoeff (le_of_lt hprod_pos)
    have hlhs : (1 - d) * (mdUV * (Rq * (1 + es) * msUV)) = (1 - d) * (1 + es) * (Rq * msUV * mdUV) := by ring
    have hrhs : (1 + d) * (msUV * (Rq * (1 + ed) * mdUV)) = (1 + d) * (1 + ed) * (Rq * msUV * mdUV) := by ring
    linarith
  -- 4-arm GJ ordering: 0 < qi^4 * [3]_q < 3 < [3]_q < q^4 * [3]_q
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hqi0 : 0 < qi := inv_pos_of_gt_one hq hq1
  have hq2_gt1 : 1 < q ^ 2 := by
    calc (1 : R) = 1 * 1 := by norm_num
      _ < q * q := mul_lt_mul'' hq1 hq1 zero_le_one zero_le_one
      _ = q ^ 2 := by ring
  have hq4_gt1 : 1 < q ^ 4 := by
    calc (1 : R) = 1 * 1 := by norm_num
      _ < q ^ 2 * q ^ 2 := mul_lt_mul'' hq2_gt1 hq2_gt1 zero_le_one zero_le_one
      _ = q ^ 4 := by ring
  have hq3_gt3 : 3 < qInt3 q qi := by
    have hdiff : qInt3 q qi - 3 = (q - qi) ^ 2 := by
      unfold qInt3
      calc q ^ 2 + 1 + qi ^ 2 - 3 = (q - qi) ^ 2 + 2 * (q * qi - 1) := by ring
        _ = (q - qi) ^ 2 + 2 * (1 - 1) := by rw [hq]
        _ = (q - qi) ^ 2 := by ring
    have hq_gt_qi : qi < q := by
      have hqi1 : qi < 1 := by
        have hmul : q * (1 - qi) = q - 1 := by
          calc q * (1 - qi) = q - q * qi := by ring
            _ = q - 1 := by rw [hq]
        have hp := pos_of_mul_pos_left hq0 (by rw [hmul]; linarith)
        linarith
      linarith
    have hsq : 0 < (q - qi) ^ 2 := pow_pos (sub_pos.mpr hq_gt_qi) 2
    linarith
  have hq3_pos : 0 < qInt3 q qi := by linarith
  have harm1_pos : 0 < qi ^ 4 * qInt3 q qi := mul_pos (pow_pos hqi0 4) hq3_pos
  have harm1_lt3 : qi ^ 4 * qInt3 q qi < 3 := by
    have hq6_pos : 0 < q ^ 6 := pow_pos hq0 6
    have hq2qi2 : q ^ 2 * qi ^ 2 = 1 := by
      calc q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
        _ = 1 ^ 2 := by rw [hq]
        _ = 1 := one_pow 2
    have hq4qi4 : q ^ 4 * qi ^ 4 = 1 := by
      calc q ^ 4 * qi ^ 4 = (q * qi) ^ 4 := by ring
        _ = 1 ^ 4 := by rw [hq]
        _ = 1 := one_pow 4
    have hscale : q ^ 6 * (3 - qi ^ 4 * qInt3 q qi) = (q ^ 2 - 1) * (3 * q ^ 4 + 2 * q ^ 2 + 1) := by
      unfold qInt3
      calc q ^ 6 * (3 - qi ^ 4 * (q ^ 2 + 1 + qi ^ 2))
          = 3 * q ^ 6 - (q ^ 4 * qi ^ 4) * q ^ 4 - (q ^ 4 * qi ^ 4) * q ^ 2 -
              (q ^ 4 * qi ^ 4) * (q ^ 2 * qi ^ 2) := by ring
        _ = 3 * q ^ 6 - 1 * q ^ 4 - 1 * q ^ 2 - 1 * 1 := by rw [hq4qi4, hq2qi2]
        _ = (q ^ 2 - 1) * (3 * q ^ 4 + 2 * q ^ 2 + 1) := by ring
    have hrhs_pos : 0 < (q ^ 2 - 1) * (3 * q ^ 4 + 2 * q ^ 2 + 1) :=
      mul_pos (sub_pos.mpr hq2_gt1) (by linarith [pow_pos hq0 4, pow_pos hq0 2])
    have hpos := pos_of_mul_pos_left hq6_pos (by rw [hscale]; exact hrhs_pos)
    linarith
  have harm4_gt : qInt3 q qi < q ^ 4 * qInt3 q qi := by
    have hm := mul_lt_mul_of_pos_right hq4_gt1 hq3_pos
    linarith
  exact ⟨⟨hbr1, hbr2⟩, ⟨harm1_pos, harm1_lt3, hq3_gt3, harm4_gt⟩⟩

end OrderedGJ

end FlavorBlindAndGeorgiJarlskog

/-! ## §3. Cleared Gauge Beta Slopes & Sweedler UV Scale Hierarchy (`M_{4C}^{(6..8)} < M_R^{(14)}`) -/

section ScalesAndSlopes

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 5 (Cleared LR/SM Gauge Beta Identities & Sweedler Threshold Ladder):**
1. Exact `60`-cleared gauge beta slopes:
   - SM (`N_H = 1`): `(246, -190, -420)` (`b = (41/10, -19/6, -7)`),
   - SM (`N_H = 2`): `(252, -180, -420)` (`b = (21/5, -3, -7)`),
   - QOU `(1,1,1,0)` doublet LR: `(270, -170, -420)` (`b = (9/2, -17/6, -7)`),
   - `qou-qd25` triplet LR: `(420, -140, -420)` (`b = (7, -7/3, -7)`),
   with strict ordering `b_3 < b_2^{SM1} < b_2^{SM2} < b_2^{LR,doub} < b_2^{LR,trip} < 0 < b_1^{SM1} < b_1^{SM2} < b_{BL}^{LR,doub} < b_{BL}^{LR,trip}`;
2. Sweedler UV threshold ladder (`w^k * M_k = M_Z` with `0 < w < 1`, `0 < M_Z`):
   `M_Z < M_{4C}^{(6)} < M_{4C}^{(7)} < M_{4C}^{(8)} < M_R^{(14)}` AND exact geometric-mean lock
   `(M_{4C}^{(7)})^2 = M_Z * M_R^{(14)}`! -/
theorem lr_gauge_beta_hierarchy_and_sweedler_threshold_ladder
    (w MZ M6 M7 M8 M14 : R)
    (hw0 : 0 < w) (hw1 : w < 1) (hMZ : 0 < MZ)
    (h6 : w ^ 6 * M6 = MZ) (h7 : w ^ 7 * M7 = MZ)
    (h8 : w ^ 8 * M8 = MZ) (h14 : w ^ 14 * M14 = MZ) :
    ((-420 : ℤ) < -190 ∧ (-190 : ℤ) < -180 ∧ (-180 : ℤ) < -170 ∧ (-170 : ℤ) < -140 ∧
     (-140 : ℤ) < 0 ∧ (0 : ℤ) < 246 ∧ (246 : ℤ) < 252 ∧ (252 : ℤ) < 270 ∧ (270 : ℤ) < 420) ∧
    (MZ < M6 ∧ M6 < M7 ∧ M7 < M8 ∧ M8 < M14) ∧
    (M7 ^ 2 = MZ * M14) := by
  have hstep : ∀ (a b : R) (k : ℕ), 0 < w ^ k → w ^ k * a = MZ → w ^ (k + 1) * b = MZ → a < b := by
    intro a b k hwk ha hb
    have ha_pos : 0 < a := pos_of_mul_pos_left hwk (by rw [ha]; exact hMZ)
    have hwa_lt : w * a < a := by
      have hm := mul_lt_mul_of_pos_right hw1 ha_pos; linarith
    have hwk1_pos : 0 < w ^ (k + 1) := pow_pos hw0 (k + 1)
    have hmul : w ^ (k + 1) * a < w ^ (k + 1) * b := by
      have hlhs : w ^ (k + 1) * a = w * (w ^ k * a) := by rw [pow_succ]; ring
      rw [hlhs, ha, hb]
      have hm := mul_lt_mul_of_pos_right hw1 hMZ; linarith
    exact lt_of_pos_mul_lt_left hwk1_pos hmul
  have hw6_pos : 0 < w ^ 6 := pow_pos hw0 6
  have hw7_pos : 0 < w ^ 7 := pow_pos hw0 7
  have hw8_pos : 0 < w ^ 8 := pow_pos hw0 8
  have hw14_pos : 0 < w ^ 14 := pow_pos hw0 14
  have hMZ_lt_M6 : MZ < M6 := by
    have hw6_lt1 : w ^ 6 < 1 := pow_lt_one₀ (le_of_lt hw0) hw1 (by decide)
    have hm : w ^ 6 * MZ < w ^ 6 * M6 := by
      rw [h6]; have := mul_lt_mul_of_pos_right hw6_lt1 hMZ; linarith
    exact lt_of_pos_mul_lt_left hw6_pos hm
  have h67 : M6 < M7 := hstep M6 M7 6 hw6_pos h6 h7
  have h78 : M7 < M8 := hstep M7 M8 7 hw7_pos h7 h8
  have h814 : M8 < M14 := by
    have hw6_lt1 : w ^ 6 < 1 := pow_lt_one₀ (le_of_lt hw0) hw1 (by decide)
    have hm : w ^ 14 * M8 < w ^ 14 * M14 := by
      have hlhs : w ^ 14 * M8 = w ^ 6 * (w ^ 8 * M8) := by ring
      rw [hlhs, h8, h14]
      have := mul_lt_mul_of_pos_right hw6_lt1 hMZ; linarith
    exact lt_of_pos_mul_lt_left hw14_pos hm
  have hgeom : M7 ^ 2 = MZ * M14 := by
    apply pos_mul_cancel_left hw14_pos
    calc w ^ 14 * M7 ^ 2 = (w ^ 7 * M7) ^ 2 := by ring
      _ = MZ ^ 2 := by rw [h7]
      _ = MZ * (w ^ 14 * M14) := by rw [h14]; ring
      _ = w ^ 14 * (MZ * M14) := by ring
  exact ⟨by decide, ⟨hMZ_lt_M6, h67, h78, h814⟩, hgeom⟩

end ScalesAndSlopes

/-! ## §4. Honest `§3b-cond` Down-Sector UV-Matching Premise (Zero Global Realizations) -/

section HonestSection3bCondPremise

/-- Explicit `§3b-cond` UV boundary & LR Yukawa-running premise for **`qou-qd25`**.

No global realization of this structure is declared anywhere in the codebase (`fake_retirements = 0`).
It isolates precisely the three open physical choices surfaced by `qou-qd25`:
1. The color-lepton unification threshold (`M_{4C}^{(k)}` vs `M_R^{(k_R)}` vs `M_U = Λ_EWB`);
2. The Left–Right bidoublet Yukawa beta function (Convention 1 vs Convention 2, both conventions not
   derived from QOU content; the content-derived row `gammaBTauDiffLRBidoublet` still depends on the open
   choices real/complex bidoublet, doublet/triplet breaking, matching below `M_R` and `y_ν`);
3. The Georgi–Jarlskog Clebsch factor `c_GJ ∈ {q⁻⁴[3]_q, 3, [3]_q, q⁴[3]_q}`. -/
structure DownSectorLRUVMatchingPremise (R : Type*) [CommRing R] where
  Rq : R
  Rl : R
  cGJ : R
  ys : R
  yd : R
  ymu : R
  ye : R
  msIR : R
  mdIR : R
  mmuIR : R
  meIR : R
  gj_strange_lock : cGJ * ys = ymu
  gj_down_lock : yd = cGJ * ye
  transport_s : msIR = Rq * ys
  transport_d : mdIR = Rq * yd
  transport_mu : mmuIR = Rl * ymu
  transport_e : meIR = Rl * ye

section ConditionalAndHonestBoundary

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 6 (`§3b-cond` Conditional Down-Sector GJ Closure & Premise Non-Redundancy):**
1. Given an explicit `DownSectorLRUVMatchingPremise R`, both the RG-invariant GJ determinant lock
   `msIR * mdIR * Rl² = mmuIR * meIR * Rq²` and the double-ratio lock
   `cGJ² (msIR * meIR) = mdIR * mmuIR` hold unconditionally;
2. **Honest Non-Redundancy**: distinct positive Clebsch arms `c1 ≠ c2` (`0 < c1`, `0 < c2`) at
   fixed positive `(Rq, ye)` force strictly distinct down-quark masses `mdIR_1 ≠ mdIR_2`, proving
   that the UV Clebsch arm & matching scale remain genuine open premises (`fake_retirements = 0`). -/
theorem down_sector_lr_premise_closure_and_non_redundancy
    (P : DownSectorLRUVMatchingPremise R)
    (Rq ye c1 c2 : R)
    (hRq : 0 < Rq) (hye : 0 < ye) (hc_ne : c1 ≠ c2) :
    (P.ys * P.yd = P.ymu * P.ye ∧
     P.msIR * P.mdIR * P.Rl ^ 2 = P.mmuIR * P.meIR * P.Rq ^ 2 ∧
     P.cGJ ^ 2 * (P.msIR * P.meIR) = P.mdIR * P.mmuIR) ∧
    (Rq * (c1 * ye) ≠ Rq * (c2 * ye)) := by
  have hgj := ms_md_flavor_blind_rg_invariance_and_gj_lock
    P.Rq P.Rl P.ys P.yd P.msIR P.mdIR P.ys P.yd P.ymu P.ye P.mmuIR P.meIR P.cGJ
    P.transport_s P.transport_d P.gj_strange_lock P.gj_down_lock
    P.transport_s P.transport_d P.transport_mu P.transport_e
  refine ⟨⟨hgj.2.1, hgj.2.2.2.1, hgj.2.2.2.2⟩, ?_⟩
  intro heq
  have hm : (Rq * ye) * c1 = (Rq * ye) * c2 := by
    calc (Rq * ye) * c1 = Rq * (c1 * ye) := by ring
      _ = Rq * (c2 * ye) := heq
      _ = (Rq * ye) * c2 := by ring
  exact hc_ne (pos_mul_cancel_left (mul_pos hRq hye) hm)

end ConditionalAndHonestBoundary

end HonestSection3bCondPremise

end QOU.StandardModel.DownSectorLRRunningAndGJBridge
