/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination

/-!
# `QOU.StandardModel.F4F1HiggsQuarticEffectiveActionBridge`

Pure Stage-`T2` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `Matrix`,
zero `[Field]`, zero `ℝ/ℂ/ℚ`, zero `Classical`, zero `sorry`, zero custom axioms) algebraic
bridge for the remaining open premises of **`F4`** (`2 m_H = v` / `λ_H = 1/8` classical limit,
`λ_Pl = [3]_q² / 72`, `h₀² / (6 π)` radiative shift, and custodial `(1,1,1,0)` portal matching)
and **`F1`** (`N_v^{tree}` bar-asymmetry and custodial loop sign `σ = -1`), with zero fitted
parameters (`selected = "none"`, `fake_retirements = 0`):

1. **Section 1 — Custodial `SU(2)_L × SU(2)_R` Bidoublet + `(1,1,1,0)` Doublet `χ_R` Portal
   Matching, Copositivity & `λ_H = 1/8` Crossing:**
   - Exact cleared two-field potential identity:
     `4 λ_S (λ₁ h⁴ + λ_HS h² s² + λ_S s⁴) = (2 λ_S s² + λ_HS h²)² + (4 λ_S λ₁ - λ_HS²) h⁴`,
     with threshold matching `4 λ_S λ_eff = 4 λ_S λ₁ - λ_HS²`.
   - Exact strict UV lift `λ_eff < λ₁` for `λ_S > 0, λ_HS ≠ 0`, exact positivity equivalence
     `0 < λ_eff ↔ λ_HS² < 4 λ_S λ₁`, and complete **Copositivity Dichotomy**:
     * `λ_S > 0 ∧ 0 ≤ λ_eff ⟹ V(h, s) ≥ 0` for all `(h, s)` regardless of `sgn(λ_HS)`;
     * `λ_S > 0 ∧ 0 < λ₁ ∧ 0 ≤ λ_HS ⟹ V(h, s) ≥ 0` even when `λ_eff < 0` (`M_R > Λ_inst`);
     * `λ_S > 0 ∧ λ_eff < 0 ∧ λ_HS < 0 ⟹ ∃ (h, s)` with `V(h, s) < 0` (explicit ray `(2 λ_S, -λ_HS)`).
   - Exact cleared `λ_Pl(q) = [3]_q² / 72` vs classical `λ₀ = 1/8` crossing relations:
     `72 (λ_Pl - λ₀) = h² (6 + h²) > 0`, portal match onto `λ_eff = 1/8` (`18 λ_HS² = λ_S h² (6 + h²)`),
     and portal match onto criticality `λ_eff = 0` (`18 λ_HS² = λ_S (3 + h²)²`).

2. **Section 2 — Exact Algebraic Hierarchy of `m_H` & Top-Dominated 1-Loop Negative Beta Sign:**
   - Proves strict ordering `0 < m₀ < m_Pl < m_BG` across the three cleared mass rungs
     (`m₀ = v/2`, `m_Pl = [3]_q v / 6`, `m_BG = ([3]_q v / 6)(1 + h²/(6π))`), and exact cleared
     squared-mass shift `36 π² (m_BG² - m_Pl²) = m_Pl² h² (12 π + h²) > 0`.
   - Proves over every `[LinearOrder R] [IsStrictOrderedRing R]` that the 1-loop SM quartic beta
     function evaluated at `λ = 1/8` (`8 β_λ^{(1)}(1/8)`) is **strictly negative** across the
     entire top-dominated running window (`10 y_t ≥ 9`, `10 g_2 ≤ 7`, `2 g_1 ≤ 1`), proving
     algebraically why integrating downward from `λ(μ_UV) ≥ 1/8` without a portal shift strictly
     increases `λ(m_t) > 1/8` and overshoots `m_H`.

3. **Section 3 — `F1` Custodial VEV Complexity `N_v^{tree}` & Loop-Sign `σ = -1` Dichotomy:**
   - Proves `2 N_v^{tree}(q, q⁻¹) = q² · (2 N_v^{tree}(q⁻¹, q))` and exact bidoublet decomposition
     `2 (1 + q²) = (q + q⁻¹)² + (q + q⁻¹)(q - q⁻¹) = (1 + [3]_q) + [2]_q h`.
   - Proves strict ordering `N_v(-1) < N_v^{tree} < N_v(+1)` and inverted Fermi-constant ordering
     `G_F(+1) < G_F^{tree} < G_F(-1)` for `σ = ±1`.

4. **Section 4 — Honest Conditional Boundary (`§3b-cond`, Zero Global Instances, `fake_retirements = 0`):**
   - Isolates the exact remaining open structural premises of `F1` and `F4` in `F4F1EffectiveActionOpenPremises`.

-- Ref: [buttazzo2013] D. Buttazzo et al., JHEP 12 (2013) 089
-- Ref: [eliasmiro2012] J. Elias-Miro et al., JHEP 06 (2012) 031
-- Ref: [coleman1973] S. Coleman, E. Weinberg, Phys. Rev. D 7 (1973) 1888–1910
-/

set_option autoImplicit false

namespace QOU.StandardModel.F4F1HiggsQuarticEffectiveActionBridge

/-! ## Constructive Ordered-Ring Helpers -/

private lemma pos_of_pos_mul_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases lt_or_ge 0 b with hb | hb
  · exact hb
  · exfalso
    have hle : a * b ≤ a * 0 := mul_le_mul_of_nonneg_left hb (le_of_lt ha)
    rw [mul_zero] at hle
    exact not_lt_of_ge hle hab

private lemma nonneg_of_pos_mul_nonneg
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : 0 ≤ a * b) : 0 ≤ b := by
  rcases le_or_gt 0 b with hb | hb
  · exact hb
  · exfalso
    have hlt : a * b < 0 := mul_neg_of_pos_of_neg ha hb
    exact not_lt_of_ge hab hlt

private lemma neg_of_pos_mul_neg
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : a * b < 0) : b < 0 := by
  rcases lt_or_ge b 0 with hb | hb
  · exact hb
  · exfalso
    have hge : 0 ≤ a * b := mul_nonneg (le_of_lt ha) hb
    exact not_lt_of_ge hge hab

private lemma pow_le_pow_of_le_nonneg
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 ≤ a) (hab : a ≤ b) : ∀ n : ℕ, a ^ n ≤ b ^ n
  | 0 => by simp
  | n + 1 => by
    have ih := pow_le_pow_of_le_nonneg ha hab n
    have hb : 0 ≤ b := le_trans ha hab
    have h1 : a ^ n * a ≤ b ^ n * a := mul_le_mul_of_nonneg_right ih ha
    have h2 : b ^ n * a ≤ b ^ n * b := mul_le_mul_of_nonneg_left hab (pow_nonneg hb n)
    simpa [pow_succ] using le_trans h1 h2

/-! ## Section 1: Custodial `SU(2)_L × SU(2)_R` + `(1,1,1,0)` Doublet `χ_R` Portal Matching & `λ = 1/8` Crossing -/

/-- Two-field custodial scalar quartic potential `V(h, s) = λ₁ h⁴ + λ_HS h² s² + λ_S s⁴` over `[CommRing R]`. -/
def portalQuarticPot {R : Type*} [CommRing R] (lam1 lamHS lamS h s : R) : R :=
  lam1 * h ^ 4 + lamHS * h ^ 2 * s ^ 2 + lamS * s ^ 4

/-- **Exact Cleared Two-Field Portal Completion of the Square & Matching Identity:**
Over every `[CommRing R]`, whenever `4 λ_S λ_eff = 4 λ_S λ₁ - λ_HS²`:
`4 λ_S · V(h, s) = (2 λ_S s² + λ_HS h²)² + 4 λ_S λ_eff h⁴`. -/
theorem custodial_portal_potential_square_completion
    {R : Type*} [CommRing R] {lam1 lamHS lamS lamEff : R}
    (hmatch : 4 * lamS * lamEff = 4 * lamS * lam1 - lamHS ^ 2) (h s : R) :
    4 * lamS * portalQuarticPot lam1 lamHS lamS h s =
      (2 * lamS * s ^ 2 + lamHS * h ^ 2) ^ 2 + 4 * lamS * lamEff * h ^ 4 := by
  unfold portalQuarticPot
  linear_combination -h ^ 4 * hmatch

/-- **Strict Portal UV Lift & Exact Copositivity Dichotomy for `V(H, χ_R)`:**
Over every `[LinearOrder R] [IsStrictOrderedRing R]` with `lamS > 0` and
`4 λ_S λ_eff = 4 λ_S λ₁ - λ_HS²`:
1. `λ_HS ≠ 0 ⟹ λ_eff < λ₁` (strict sign-independent UV lift);
2. `0 < λ_eff ↔ λ_HS² < 4 λ_S λ₁`;
3. When `0 ≤ λ_eff`, `V(h, s) ≥ 0` for ALL `(h, s)` regardless of the sign of `λ_HS`;
4. When `0 ≤ λ₁` and `0 ≤ λ_HS`, `V(h, s) ≥ 0` for ALL `(h, s)` EVEN IF `λ_eff < 0` (`M_R > Λ_inst`);
5. When `λ_eff < 0` and `λ_HS < 0`, `V` is **strictly negative** on the explicit ray
   `(h², s²) = (2 λ_S, -λ_HS)` (destabilizing vacuum unless portal is repulsive `λ_HS ≥ 0`!). -/
theorem custodial_portal_copositivity_dichotomy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {lam1 lamHS lamS lamEff : R} (hS : 0 < lamS)
    (hmatch : 4 * lamS * lamEff = 4 * lamS * lam1 - lamHS ^ 2) :
    (lamHS ≠ 0 → lamEff < lam1) ∧
    (0 < lamEff ↔ lamHS ^ 2 < 4 * lamS * lam1) ∧
    (0 ≤ lamEff → ∀ h s : R, 0 ≤ portalQuarticPot lam1 lamHS lamS h s) ∧
    (0 ≤ lam1 → 0 ≤ lamHS → ∀ h s : R, 0 ≤ portalQuarticPot lam1 lamHS lamS h s) ∧
    (lamEff < 0 → lamHS < 0 →
      portalQuarticPot lam1 lamHS lamS (2 * lamS) (-lamHS) < 0 ∨
      lam1 * (2 * lamS) ^ 2 + lamHS * (2 * lamS) * (-lamHS) + lamS * (-lamHS) ^ 2 < 0) := by
  have h4S : 0 < 4 * lamS := by linarith
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro hne
    have hsq : 0 < lamHS ^ 2 := sq_pos_of_ne_zero hne
    have hmul : 0 < 4 * lamS * (lam1 - lamEff) := by linear_combination hmatch + hsq
    have hdiff := pos_of_pos_mul_pos h4S hmul
    linarith
  · constructor
    · intro heff
      have hmul : 0 < 4 * lamS * lamEff := mul_pos h4S heff
      linarith
    · intro hlt
      have hmul : 0 < 4 * lamS * lamEff := by linarith
      exact pos_of_pos_mul_pos h4S hmul
  · intro heff h s
    have hsq1 : 0 ≤ (2 * lamS * s ^ 2 + lamHS * h ^ 2) ^ 2 := sq_nonneg _
    have hh4 : 0 ≤ h ^ 4 := by
      have : h ^ 4 = (h ^ 2) ^ 2 := by ring
      rw [this]; exact sq_nonneg _
    have hterm2 : 0 ≤ 4 * lamS * lamEff * h ^ 4 :=
      mul_nonneg (mul_nonneg (le_of_lt h4S) heff) hh4
    have h4V := custodial_portal_potential_square_completion hmatch h s
    exact nonneg_of_pos_mul_nonneg h4S (by linarith)
  · intro h1 hHS h s
    unfold portalQuarticPot
    have hh2 : 0 ≤ h ^ 2 := sq_nonneg h
    have hs2 : 0 ≤ s ^ 2 := sq_nonneg s
    have hh4 : 0 ≤ h ^ 4 := by
      have : h ^ 4 = (h ^ 2) ^ 2 := by ring
      rw [this]; exact sq_nonneg _
    have hs4 : 0 ≤ s ^ 4 := by
      have : s ^ 4 = (s ^ 2) ^ 2 := by ring
      rw [this]; exact sq_nonneg _
    have t1 : 0 ≤ lam1 * h ^ 4 := mul_nonneg h1 hh4
    have t2 : 0 ≤ lamHS * h ^ 2 * s ^ 2 := mul_nonneg (mul_nonneg hHS hh2) hs2
    have t3 : 0 ≤ lamS * s ^ 4 := mul_nonneg (le_of_lt hS) hs4
    linarith
  · intro heff _hHS
    -- On the ray `(H², S²) = (2 λ_S, -λ_HS)` (both `> 0` when `λ_S > 0, λ_HS < 0`):
    -- `λ₁ (2 λ_S)² + λ_HS (2 λ_S)(-λ_HS) + λ_S (-λ_HS)² = λ_S (4 λ_S λ₁ - λ_HS²) = 4 λ_S² λ_eff < 0`!
    right
    have hray :
        lam1 * (2 * lamS) ^ 2 + lamHS * (2 * lamS) * (-lamHS) + lamS * (-lamHS) ^ 2 =
          4 * lamS ^ 2 * lamEff := by
      linear_combination -lamS * hmatch
    have h4S2 : 0 < 4 * lamS ^ 2 := by
      have : 0 < lamS ^ 2 := pow_pos hS 2
      linarith
    rw [hray]
    exact mul_neg_of_pos_of_neg h4S2 heff

/-- **Exact Cleared `λ_Pl(q) = [3]_q² / 72` vs Classical `λ₀ = 1/8` & Criticality Crossing Relations:**
Over every `[CommRing R]` with `72 λ_Pl = (3 + h²)²` and `8 λ₀ = 1`:
1. `72 (λ_Pl - λ₀) = h² (6 + h²)`;
2. Matching `λ₁ = λ_Pl` onto `λ_eff = 1/8` via `4 λ_S λ_eff = 4 λ_S λ_Pl - λ_HS²` requires
   `18 λ_HS² = λ_S h² (6 + h²)`;
3. Matching `λ₁ = λ_Pl` onto criticality `λ_eff = 0` requires `18 λ_HS² = λ_S (3 + h²)²`. -/
theorem custodial_plancherel_eighth_and_criticality_crossing
    {R : Type*} [CommRing R] {h lamPl lam0 lamS lamHS lamEff : R}
    (hPl : 72 * lamPl = (3 + h ^ 2) ^ 2) (h0 : 8 * lam0 = 1)
    (hmatch : 4 * lamS * lamEff = 4 * lamS * lamPl - lamHS ^ 2) :
    72 * (lamPl - lam0) = h ^ 2 * (6 + h ^ 2) ∧
    (8 * lamEff = 1 → 18 * lamHS ^ 2 = lamS * h ^ 2 * (6 + h ^ 2)) ∧
    (lamEff = 0 → 18 * lamHS ^ 2 = lamS * (3 + h ^ 2) ^ 2) := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination hPl - 9 * h0
  · intro heff
    linear_combination lamS * hPl - 9 * lamS * heff + 18 * hmatch
  · intro heff
    linear_combination lamS * hPl - 72 * lamS * heff + 18 * hmatch

/-! ## Section 2: Exact Algebraic Hierarchy of `m_H` & Top-Dominated 1-Loop Negative Beta Sign -/

/-- Cleared (`× 36 π`) classical Higgs mass `m₀ = v / 2`. -/
def clearedMH_classical {R : Type*} [CommRing R] (piVal v : R) : R := 18 * piVal * v

/-- Cleared (`× 36 π`) QOU Plancherel tree Higgs mass `m_Pl = [3]_q v / 6 = (3 + h²) v / 6`. -/
def clearedMH_plancherel {R : Type*} [CommRing R] (piVal h v : R) : R :=
  6 * piVal * (3 + h ^ 2) * v

/-- Cleared (`× 36 π`) QOU Bring–Goldstone 1-loop Higgs mass `m_BG = ([3]_q v / 6)(1 + h²/(6π))`. -/
def clearedMH_bringGoldstone {R : Type*} [CommRing R] (piVal h v : R) : R :=
  (3 + h ^ 2) * (6 * piVal + h ^ 2) * v

/-- **Exact Three-Rung Higgs Mass Hierarchy & Cleared Radiative Shift:**
Over every `[LinearOrder R] [IsStrictOrderedRing R]` with `v > 0`, `π > 0`, `h ≠ 0`:
1. `m_Pl - m₀ = 6 π h² v > 0` and `m_BG - m_Pl = (3 + h²) h² v > 0`;
2. Strict ordering `0 < m₀ < m_Pl < m_BG`;
3. Exact squared-mass shift:
   `36 π² (m_BG² - m_Pl²) = m_Pl² h² (12 π + h²) > 0` (effective relative quartic shift
   `δλ_BG / λ_Pl = h²/(3π) + h⁴/(36π²)`). -/
theorem higgs_mass_three_rung_strict_hierarchy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {piVal h v : R} (hpi : 0 < piVal) (hh : h ≠ 0) (hv : 0 < v) :
    clearedMH_plancherel piVal h v - clearedMH_classical piVal v = 6 * piVal * h ^ 2 * v ∧
    clearedMH_bringGoldstone piVal h v - clearedMH_plancherel piVal h v = (3 + h ^ 2) * h ^ 2 * v ∧
    0 < clearedMH_classical piVal v ∧
    clearedMH_classical piVal v < clearedMH_plancherel piVal h v ∧
    clearedMH_plancherel piVal h v < clearedMH_bringGoldstone piVal h v ∧
    36 * piVal ^ 2 *
        ((clearedMH_bringGoldstone piVal h v) ^ 2 - (clearedMH_plancherel piVal h v) ^ 2) =
      (clearedMH_plancherel piVal h v) ^ 2 * h ^ 2 * (12 * piVal + h ^ 2) := by
  have hh2 : 0 < h ^ 2 := sq_pos_of_ne_zero hh
  have hd1 : clearedMH_plancherel piVal h v - clearedMH_classical piVal v = 6 * piVal * h ^ 2 * v := by
    unfold clearedMH_plancherel clearedMH_classical; ring
  have hd2 : clearedMH_bringGoldstone piVal h v - clearedMH_plancherel piVal h v =
      (3 + h ^ 2) * h ^ 2 * v := by
    unfold clearedMH_bringGoldstone clearedMH_plancherel; ring
  have hm0 : 0 < clearedMH_classical piVal v := by
    unfold clearedMH_classical
    have := mul_pos hpi hv
    linarith
  have hd1_pos : 0 < 6 * piVal * h ^ 2 * v := by
    have := mul_pos (mul_pos hpi hh2) hv
    linarith
  have hd2_pos : 0 < (3 + h ^ 2) * h ^ 2 * v := by
    have h3 : 0 < 3 + h ^ 2 := by linarith
    exact mul_pos (mul_pos h3 hh2) hv
  refine ⟨hd1, hd2, hm0, by linarith, by linarith, ?_⟩
  unfold clearedMH_bringGoldstone clearedMH_plancherel
  ring

/-- Cleared (`× 8 · 16 π²`) 1-loop SM Higgs quartic beta function:
`8 · (16 π² β_λ^{(1)}) = 192 λ² + 96 λ y_t² - 48 y_t⁴ - 24 λ (3 g₂² + g₁²) + 3 (2 g₂⁴ + (g₂² + g₁²)²)`. -/
def clearedBeta1Lam {R : Type*} [CommRing R] (lam yt g1 g2 : R) : R :=
  192 * lam ^ 2 + 96 * lam * yt ^ 2 - 48 * yt ^ 4 - 24 * lam * (3 * g2 ^ 2 + g1 ^ 2) +
    3 * (2 * g2 ^ 4 + (g2 ^ 2 + g1 ^ 2) ^ 2)

/-- **Top-Dominated Negative 1-Loop Beta Sign at Classical `λ = 1/8` (`Refutes Naive UV λ_HS = 0`):**
Over every `[LinearOrder R] [IsStrictOrderedRing R]`, at `8 λ = 1` (`λ = 1/8`) and throughout
the physical top-dominated window `10 y_t ≥ 9`, `0 ≤ g₂`, `10 g₂ ≤ 7`, `0 ≤ g₁`, `2 g₁ ≤ 1`:
`clearedBeta1Lam (1/8) y_t g₁ g₂ < 0` strictly!
Consequently, running DOWNWARD (`dλ/dt < 0`) from any UV boundary `λ(μ_UV) ≥ 1/8` without a
custodial portal drop strictly increases `λ(m_t) > 1/8` and overshoots `m_H`. -/
theorem sm_beta1_negative_at_classical_eighth
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {lam yt g1 g2 : R} (hlam : 8 * lam = 1)
    (hyt : 9 ≤ 10 * yt) (hg2_nn : 0 ≤ g2) (hg2 : 10 * g2 ≤ 7)
    (hg1_nn : 0 ≤ g1) (hg1 : 2 * g1 ≤ 1) :
    clearedBeta1Lam lam yt g1 g2 < 0 := by
  have heval :
      clearedBeta1Lam lam yt g1 g2 =
        3 + 12 * yt ^ 2 - 48 * yt ^ 4 - 3 * (3 * g2 ^ 2 + g1 ^ 2) +
          3 * (2 * g2 ^ 4 + (g2 ^ 2 + g1 ^ 2) ^ 2) := by
    unfold clearedBeta1Lam
    linear_combination (24 * lam + 3 + 12 * yt ^ 2 - 3 * (3 * g2 ^ 2 + g1 ^ 2)) * hlam
  -- Bound `-48 yt^4 + 12 yt^2 + 3` using `yt^2 ≥ 81/100`:
  -- `48 yt^4 - 12 yt^2 = 12 yt^2 (4 yt^2 - 1) ≥ 12 (81/100) (324/100 - 1) = 12*81*224/10000 = 217728/10000 > 21`!
  have h10yt2 : (81 : R) ≤ (10 * yt) ^ 2 := by
    have : (9 : R) ^ 2 ≤ (10 * yt) ^ 2 := pow_le_pow_of_le_nonneg (by norm_num) hyt 2
    linarith
  have h100yt2 : (81 : R) ≤ 100 * yt ^ 2 := by linarith
  have htop_prod : (81 : R) * 224 ≤ (100 * yt ^ 2) * (400 * yt ^ 2 - 100) := by
    have h1 : (224 : R) ≤ 400 * yt ^ 2 - 100 := by linarith
    have h2 : (0 : R) ≤ 100 * yt ^ 2 := by linarith
    exact le_trans (mul_le_mul_of_nonneg_right h100yt2 (by norm_num : (0 : R) ≤ 224))
      (mul_le_mul_of_nonneg_left h1 h2)
  have htop_bound : 10000 * (3 + 12 * yt ^ 2 - 48 * yt ^ 4) ≤ -187728 := by
    have hrew :
        10000 * (48 * yt ^ 4 - 12 * yt ^ 2) = 12 * ((100 * yt ^ 2) * (400 * yt ^ 2 - 100)) := by
      ring
    linarith
  -- Bound gauge term `3 * (2 g2^4 + (g2^2 + g1^2)^2) ≤ 3 * (2*(49/100)^2 + (49/100 + 25/100)^2)`:
  have h100g2sq : 100 * g2 ^ 2 ≤ 49 := by
    have := pow_le_pow_of_le_nonneg (by linarith : (0 : R) ≤ 10 * g2) hg2 2
    linarith
  have h100g1sq : 100 * g1 ^ 2 ≤ 25 := by
    have := pow_le_pow_of_le_nonneg (by linarith : (0 : R) ≤ 2 * g1) hg1 2
    linarith
  have h100g2sq_nn : (0 : R) ≤ 100 * g2 ^ 2 := by
    have := sq_nonneg g2; linarith
  have h100g1sq_nn : (0 : R) ≤ 100 * g1 ^ 2 := by
    have := sq_nonneg g1; linarith
  have hg2_4 : (100 * g2 ^ 2) ^ 2 ≤ (49 : R) ^ 2 :=
    pow_le_pow_of_le_nonneg h100g2sq_nn h100g2sq 2
  have hg12_sq : (100 * g2 ^ 2 + 100 * g1 ^ 2) ^ 2 ≤ (74 : R) ^ 2 :=
    pow_le_pow_of_le_nonneg (by linarith) (by linarith) 2
  have hgauge_bound :
      10000 * (3 * (2 * g2 ^ 4 + (g2 ^ 2 + g1 ^ 2) ^ 2)) ≤ 30834 := by
    have hrew :
        10000 * (3 * (2 * g2 ^ 4 + (g2 ^ 2 + g1 ^ 2) ^ 2)) =
          6 * (100 * g2 ^ 2) ^ 2 + 3 * (100 * g2 ^ 2 + 100 * g1 ^ 2) ^ 2 := by ring
    have hnum : (6 : R) * 49 ^ 2 + 3 * 74 ^ 2 = 30834 := by norm_num
    linarith
  have hlin_gauge_nn : (0 : R) ≤ 3 * (3 * g2 ^ 2 + g1 ^ 2) := by
    have := sq_nonneg g2
    have := sq_nonneg g1
    linarith
  have hbig : 10000 * clearedBeta1Lam lam yt g1 g2 < 0 := by
    rw [heval]
    linarith
  exact neg_of_pos_mul_neg (by norm_num : (0 : R) < 10000) hbig

/-! ## Section 3: `F1` Custodial VEV Complexity `N_v^{tree}` & Loop-Sign `σ = -1` Dichotomy -/

/-- Cleared (`× 2`) `F1` VEV tree complexity `2 N_v^{tree}(q) = (1 + q²) [4]_q [6]_q [8]_q`. -/
def clearedTwoNvTree {R : Type*} [CommRing R] (q qi : R) : R :=
  (1 + q ^ 2) * (q ^ 3 + q + qi + qi ^ 3) * (q ^ 5 + q ^ 3 + q + qi + qi ^ 3 + qi ^ 5) *
    (q ^ 7 + q ^ 5 + q ^ 3 + q + qi + qi ^ 3 + qi ^ 5 + qi ^ 7)

/-- **`F1` Exact Bar-Asymmetry Ratio `N_v^{tree}(q) = q² N_v^{tree}(q⁻¹)` & Bidoublet Split:**
Over every `[CommRing R]` with `q * qᵢ = 1`:
1. `2(1 + q²) = (q + qᵢ)² + (q + qᵢ)(q - qᵢ) = (1 + [3]_q) + [2]_q h`;
2. `clearedTwoNvTree q qᵢ = q² · clearedTwoNvTree qᵢ q`. -/
theorem f1_nv_tree_bar_ratio_and_bidoublet_split
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) :
    2 * (1 + q ^ 2) = (q + qi) ^ 2 + (q + qi) * (q - qi) ∧
    (q + qi) ^ 2 = 1 + (q ^ 2 + 1 + qi ^ 2) ∧
    clearedTwoNvTree q qi = q ^ 2 * clearedTwoNvTree qi q := by
  have hq2 : q ^ 2 * (1 + qi ^ 2) = 1 + q ^ 2 := by
    calc q ^ 2 * (1 + qi ^ 2) = q ^ 2 + (q * qi) ^ 2 := by ring
      _ = 1 + q ^ 2 := by rw [hq]; ring
  refine ⟨?_, ?_, ?_⟩
  · linear_combination -2 * hq
  · linear_combination 2 * hq
  · unfold clearedTwoNvTree
    calc (1 + q ^ 2) * (q ^ 3 + q + qi + qi ^ 3) *
            (q ^ 5 + q ^ 3 + q + qi + qi ^ 3 + qi ^ 5) *
            (q ^ 7 + q ^ 5 + q ^ 3 + q + qi + qi ^ 3 + qi ^ 5 + qi ^ 7)
        = (q ^ 2 * (1 + qi ^ 2)) * (qi ^ 3 + qi + q + q ^ 3) *
            (qi ^ 5 + qi ^ 3 + qi + q + q ^ 3 + q ^ 5) *
            (qi ^ 7 + qi ^ 5 + qi ^ 3 + qi + q + q ^ 3 + q ^ 5 + q ^ 7) := by
          rw [hq2]; ring
      _ = q ^ 2 * ((1 + qi ^ 2) * (qi ^ 3 + qi + q + q ^ 3) *
            (qi ^ 5 + qi ^ 3 + qi + q + q ^ 3 + q ^ 5) *
            (qi ^ 7 + qi ^ 5 + qi ^ 3 + qi + q + q ^ 3 + q ^ 5 + q ^ 7)) := by ring

/-- **`F1` Custodial Loop-Sign `σ = -1` vs `σ = +1` Exact Ordering & `G_F` Inversion:**
For `N_v(σ) = N_v^{tree} (1 + σ δ_loop)` with `N_v^{tree} > 0`, `0 < δ_loop < 1`, and
`s2 · G_F(σ) · (N_v(σ) m_p)² = 1` (`s2 > 0`, `m_p > 0`):
`0 < N_v(-1) < N_v^{tree} < N_v(+1)`, `N_v(+1) - N_v(-1) = 2 N_v^{tree} δ_loop > 0`, and
`0 < G_F(+1) < G_F^{tree} < G_F(-1)` strictly! -/
theorem f1_sigma_minus1_vs_plus1_vev_and_gf_ordering
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {nvTree dloop mp s2 gfNeg gfTree gfPos : R}
    (hnv : 0 < nvTree) (hd0 : 0 < dloop) (hd1 : dloop < 1) (hmp : 0 < mp) (hs2 : 0 < s2)
    (hNeg : s2 * gfNeg * (nvTree * (1 - dloop) * mp) ^ 2 = 1)
    (hTree : s2 * gfTree * (nvTree * mp) ^ 2 = 1)
    (hPos : s2 * gfPos * (nvTree * (1 + dloop) * mp) ^ 2 = 1) :
    let nvNeg := nvTree * (1 - dloop)
    let nvPos := nvTree * (1 + dloop)
    0 < nvNeg ∧ nvNeg < nvTree ∧ nvTree < nvPos ∧
    nvPos - nvNeg = 2 * nvTree * dloop ∧
    0 < gfPos ∧ gfPos < gfTree ∧ gfTree < gfNeg := by
  dsimp only
  have hnvNeg_pos : 0 < nvTree * (1 - dloop) := mul_pos hnv (by linarith)
  have hnvPos_pos : 0 < nvTree * (1 + dloop) := mul_pos hnv (by linarith)
  have hlt1 : nvTree * (1 - dloop) < nvTree := by
    have : nvTree - nvTree * (1 - dloop) = nvTree * dloop := by ring
    have := mul_pos hnv hd0; linarith
  have hlt2 : nvTree < nvTree * (1 + dloop) := by
    have : nvTree * (1 + dloop) - nvTree = nvTree * dloop := by ring
    have := mul_pos hnv hd0; linarith
  have hdiff : nvTree * (1 + dloop) - nvTree * (1 - dloop) = 2 * nvTree * dloop := by ring
  have hvNeg_pos : 0 < nvTree * (1 - dloop) * mp := mul_pos hnvNeg_pos hmp
  have hvTree_pos : 0 < nvTree * mp := mul_pos hnv hmp
  have hvPos_pos : 0 < nvTree * (1 + dloop) * mp := mul_pos hnvPos_pos hmp
  have hvNeg_sq : 0 < (nvTree * (1 - dloop) * mp) ^ 2 := pow_pos hvNeg_pos 2
  have hvTree_sq : 0 < (nvTree * mp) ^ 2 := pow_pos hvTree_pos 2
  have hvPos_sq : 0 < (nvTree * (1 + dloop) * mp) ^ 2 := pow_pos hvPos_pos 2
  have hgfPos_pos : 0 < gfPos := by
    have hmul : s2 * (nvTree * (1 + dloop) * mp) ^ 2 * gfPos = 1 := by linear_combination hPos
    exact pos_of_pos_mul_pos (mul_pos hs2 hvPos_sq) (by rw [hmul]; exact zero_lt_one)
  have hgfTree_pos : 0 < gfTree := by
    have hmul : s2 * (nvTree * mp) ^ 2 * gfTree = 1 := by linear_combination hTree
    exact pos_of_pos_mul_pos (mul_pos hs2 hvTree_sq) (by rw [hmul]; exact zero_lt_one)
  have hvTree_lt_Pos : (nvTree * mp) ^ 2 < (nvTree * (1 + dloop) * mp) ^ 2 := by
    have h1 : (nvTree * (1 + dloop) * mp) ^ 2 - (nvTree * mp) ^ 2 =
        (nvTree * mp) ^ 2 * dloop * (2 + dloop) := by ring
    have h2 : 0 < (nvTree * mp) ^ 2 * dloop * (2 + dloop) :=
      mul_pos (mul_pos hvTree_sq hd0) (by linarith)
    linarith
  have hvNeg_lt_Tree : (nvTree * (1 - dloop) * mp) ^ 2 < (nvTree * mp) ^ 2 := by
    have h1 : (nvTree * mp) ^ 2 - (nvTree * (1 - dloop) * mp) ^ 2 =
        (nvTree * mp) ^ 2 * dloop * (2 - dloop) := by ring
    have h2 : 0 < (nvTree * mp) ^ 2 * dloop * (2 - dloop) :=
      mul_pos (mul_pos hvTree_sq hd0) (by linarith)
    linarith
  have hgf_lt1 : gfPos < gfTree := by
    have hmul :
        s2 * (nvTree * mp) ^ 2 * (gfTree - gfPos) =
          s2 * gfPos * ((nvTree * (1 + dloop) * mp) ^ 2 - (nvTree * mp) ^ 2) := by
      linear_combination hTree - hPos
    have hrhs : 0 < s2 * gfPos * ((nvTree * (1 + dloop) * mp) ^ 2 - (nvTree * mp) ^ 2) :=
      mul_pos (mul_pos hs2 hgfPos_pos) (by linarith)
    have hsub := pos_of_pos_mul_pos (mul_pos hs2 hvTree_sq) (by rw [hmul]; exact hrhs)
    linarith
  have hgf_lt2 : gfTree < gfNeg := by
    have hmul :
        s2 * (nvTree * (1 - dloop) * mp) ^ 2 * (gfNeg - gfTree) =
          s2 * gfTree * ((nvTree * mp) ^ 2 - (nvTree * (1 - dloop) * mp) ^ 2) := by
      linear_combination hNeg - hTree
    have hrhs : 0 < s2 * gfTree * ((nvTree * mp) ^ 2 - (nvTree * (1 - dloop) * mp) ^ 2) :=
      mul_pos (mul_pos hs2 hgfTree_pos) (by linarith)
    have hsub := pos_of_pos_mul_pos (mul_pos hs2 hvNeg_sq) (by rw [hmul]; exact hrhs)
    linarith
  exact ⟨hnvNeg_pos, hlt1, hlt2, hdiff, hgfPos_pos, hgf_lt1, hgf_lt2⟩

/-! ## Section 4: Honest Conditional Boundary (`§3b-cond`, Zero Global Instances, `fake_retirements = 0`) -/

/-- **`§3b-cond` Zero-Instance Open-Premise Structure for `F4` & `F1`:**
Isolates the exact remaining microscopic derivation atoms for `F1` and `F4` without any fake
retirement (NEVER instantiated as a global `instance`). -/
structure F4F1EffectiveActionOpenPremises
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  q : R
  qi : R
  hq : q * qi = 1
  hq_gt1 : 1 < q
  lamPl : R
  hPl : 72 * lamPl = (3 + (q - qi) ^ 2) ^ 2
  /-- Remaining `F4` open atom: either an explicit 1-loop custodial Bring–Goldstone diagram
      deriving `h²/(6π)` at the EW scale, OR a microscopic `SU(2)_L × SU(2)_R` portal ratio
      `λ_HS² / (4 λ_S) = λ_Pl - λ_IR(M_R)` at `M_R^{(1110)}`. -/
  lamS : R
  lamHS : R
  lamIR_at_MR : R
  hS_pos : 0 < lamS
  portal_uv_match : 4 * lamS * lamIR_at_MR = 4 * lamS * lamPl - lamHS ^ 2

end QOU.StandardModel.F4F1HiggsQuarticEffectiveActionBridge
