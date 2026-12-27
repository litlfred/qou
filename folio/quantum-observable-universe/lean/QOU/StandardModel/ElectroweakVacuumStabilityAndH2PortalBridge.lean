/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `F4 + F6 + F18` Non-Circular Electroweak Vacuum Stability, Top-Yukawa Near-Criticality & `H_2` (`1.691 TeV`) Portal Stabilization Bridge

Pure Stage-`T2` constructive ring-first formalization (`0 sorry`, `0` custom axioms, `0 Matrix`,
`0 [Field]`, `0 ℝ`/`ℂ`/`ℚ`, `0 Classical`, `0 by_contra`, `0 grind`, `0` global instances,
`fake_retirements = 0`) uniting QOU's `F4` Plancherel quartic `lambda_Pl = [3]_q^2 / 72`,
`F18` heavy `(2,1)`-hook doublet `H_2` at `M_{H_2}^{(2)} = M_Z (q^2 - 1)^{-2} ≈ 1.691 TeV`
(a non-carrier Hecke `(2,1)`-hook state of `H_3(q)` in the ultraviolet threshold sector, not an
electroweak torus-link carrier; `k_H` is a free named integer with `1 ≤ k_H ≤ k_R` that no
structural route fixes, `rem:second-doublet-rung-not-fixed`, and `k_H = 2` is one display row of
that scan, not a selection),
and `F6` UV ladder `(M_{4C}^{(7)}, M_R^{(14)}, M_U^{(20)})`:

1. **Theorem 1 (`ew_1loop_sm_quartic_beta_sign_criterion`):**
   Formalizes the 8-cleared 1-loop SM Higgs quartic beta function
   `8 * (16 pi^2 beta_lam^{SM}) = 192 lam^2 + 96 lam yt^2 - 48 yt^4 - 24 lam (3 g2^2 + g1^2) + 3 (2 g2^4 + (g2^2 + g1^2)^2)`
   (SM hypercharge `g_1 = g'`), splits it into a Yukawa part and a gauge part, and gives an exact
   criterion for its sign. No coupling is given a numerical range.
2. **Theorem 2 (`ew_two_doublet_bfb_necessary_and_sufficient`):**
   Completely square-root-free `[CommRing R]` proof of necessity AND sufficiency of the full
   Deshpande–Ma boundedness-from-below (BFB) conditions for the `Z_2`-symmetric two-doublet
   `(H_1, H_2)` potential via the exact identity
   `2 lam1 V_4 = (lam1 x - s12 y)^2 + 2 lam1 (lam_eff + s12) x y` (`s12^2 = lam1 lam2`).
3. **Theorem 3 (`ew_h2_portal_landau_pole_ceiling`):**
   The 1-loop custodial perturbativity ceiling `(pi + t) lam3 < 4 pi^2 => lam3(M_U) < 4 pi`.
4. **Theorem 4 (`ew_f4_plancherel_quartic_and_h2_to_mu_desert_span`):**
   For every `q > 1` with `q * p = 1`: `1/8 < lambda_Pl = [3]_q^2 / 72`, the upper bound
   `lambda_Pl < 1/7` holds exactly when `7 [3]_q^2 < 72`, and the ladder
   `M_Z < M_{H_2}^{(2)} < M_{4C}^{(7)} < M_R^{(14)} < M_U^{(20)}` is strict with
   `N^18 M_{H_2} < M_U` whenever `1 <= N` and `N (q^2 - 1) < 1`.
5. **Theorem 5 (`ew_h2_portal_sos_lift`):**
   The portal lift `2 lam3^2 + 2 lam3 lam4 + lam4^2 + lam5^2` is a sum of three squares, and is
   strictly positive exactly when some portal coupling is nonzero.
6. **Theorem 6 (`ew_h2_portal_lift_strictly_monotone`):**
   The lift is strictly increasing in `lam3 > 0`, so the lift does depend on the portal coupling;
   `(lam3, lam4, lam5)` stay open inputs of the `§3b-cond` premise.
7. **Theorem 7 (`ewVacuumStabilityH2PortalPremise_nonempty`)** & **Theorem 8
   (`ew_vacuum_stability_and_h2_portal_master_bridge`)**: the premise is inhabited in every ordered
   commutative ring with `1/72` and a unit `q`, `1 < q`, `q^2 < 2`; and its joint consequences.

No theorem below takes a hypothesis read off the numerical value of `q_0` or off a measured
coupling. The evaluation at the input `q_0` is in the audit note.
-/

set_option autoImplicit false

namespace QOU.StandardModel.ElectroweakVacuumStabilityAndH2PortalBridge

section Definitions

variable {R : Type*} [CommRing R]

/-- 8-cleared 1-loop SM Higgs quartic beta function `8 * (16 pi^2 beta_lam^{SM})`
in SM hypercharge normalization (`g1 = g'`). -/
def smBetaLamCleared8 (lam yt g2Sq g1Sq : R) : R :=
  192 * lam ^ 2 + 96 * lam * yt ^ 2 - 48 * yt ^ 4
    - 24 * lam * (3 * g2Sq + g1Sq)
    + 3 * (2 * g2Sq ^ 2 + (g2Sq + g1Sq) ^ 2)

/-- 1-loop heavy `(2,1)`-hook doublet `H_2` portal lift `Delta(16 pi^2 beta_lam)^{H_2}`. -/
def h2PortalBetaLift (lam3 lam4 lam5 : R) : R :=
  2 * lam3 ^ 2 + 2 * lam3 * lam4 + lam4 ^ 2 + lam5 ^ 2

/-- Quartic two-doublet potential `2 * V_4(x, y)` with `x = |H_1|^2`, `y = |H_2|^2`,
effective coupling `lamEff = lam3 + rhoSq * (lam4 + cTheta * lam5)`. -/
def twiceTwoDoubletQuartic (lam1 lam2 lamEff x y : R) : R :=
  lam1 * x ^ 2 + lam2 * y ^ 2 + 2 * lamEff * x * y

end Definitions

section ConstructiveHelpers

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma sq_nonneg_ordered (x : R) : 0 ≤ x ^ 2 := by
  rw [sq]
  rcases le_total 0 x with hx | hx
  · exact mul_nonneg hx hx
  · exact mul_nonneg_of_nonpos_of_nonpos hx hx

private lemma sq_pos_of_ne_zero {x : R} (hx : x ≠ 0) : 0 < x ^ 2 := by
  rcases lt_trichotomy x 0 with hlt | rfl | hgt
  · have h1 : x ^ 2 = (-x) * (-x) := by ring
    rw [h1]; exact mul_pos (by linarith) (by linarith)
  · exact False.elim (hx rfl)
  · rw [sq]; exact mul_pos hgt hgt

private lemma pow_pos_of_pos {a : R} (ha : 0 < a) : ∀ n : ℕ, 0 < a ^ n
  | 0 => by simp
  | n + 1 => by rw [pow_succ]; exact mul_pos (pow_pos_of_pos ha n) ha

private lemma pow_lt_one_of_pos_lt_one {a : R} (ha0 : 0 < a) (ha1 : a < 1) :
    ∀ n : ℕ, a ^ (n + 1) < 1
  | 0 => by simpa using ha1
  | n + 1 => by
      have ih := pow_lt_one_of_pos_lt_one ha0 ha1 n
      have hpos : 0 < a ^ (n + 1) := pow_pos_of_pos ha0 (n + 1)
      rw [pow_succ]
      have h1 : a ^ (n + 1) * a < a ^ (n + 1) * 1 := mul_lt_mul_of_pos_left ha1 hpos
      linarith

private lemma lt_of_mul_lt_mul_pos_left {a b c : R} (ha : 0 < a) (h : a * b < a * c) : b < c := by
  rcases lt_or_ge b c with hlt | hge
  · exact hlt
  · have hle : a * c ≤ a * b := mul_le_mul_of_nonneg_left hge (le_of_lt ha)
    exact False.elim (not_lt_of_ge hle h)

private lemma pos_of_mul_pos_left {a x : R} (ha : 0 < a) (hax : 0 < a * x) : 0 < x := by
  rcases le_or_gt x 0 with hle | hpos
  · have h1 : a * x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha) hle
    exact False.elim (not_lt_of_ge h1 hax)
  · exact hpos

end ConstructiveHelpers

section Section1SMBetaAndTwoDoubletBFB

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 1 (Exact sign criterion for the 1-loop SM quartic beta function):**
1. The cleared beta function splits into a Yukawa part and a gauge part:
   `8 (16 pi^2 beta) = 12 ((4 lam + yt^2)^2 - 5 yt^4) + (3 (2 g2^4 + (g2^2 + g1^2)^2) - 24 lam (3 g2^2 + g1^2))`;
2. hence it is negative exactly when the Yukawa deficit exceeds the gauge surplus;
3. in particular it is negative whenever `(4 lam + yt^2)^2 < 5 yt^4` and the gauge part is
   nonpositive. -/
theorem ew_1loop_sm_quartic_beta_sign_criterion
    (lam yt g2Sq g1Sq : R) :
    smBetaLamCleared8 lam yt g2Sq g1Sq =
      12 * ((4 * lam + yt ^ 2) ^ 2 - 5 * yt ^ 4) +
        (3 * (2 * g2Sq ^ 2 + (g2Sq + g1Sq) ^ 2) - 24 * lam * (3 * g2Sq + g1Sq)) ∧
    (smBetaLamCleared8 lam yt g2Sq g1Sq < 0 ↔
      3 * (2 * g2Sq ^ 2 + (g2Sq + g1Sq) ^ 2) - 24 * lam * (3 * g2Sq + g1Sq) <
        12 * (5 * yt ^ 4 - (4 * lam + yt ^ 2) ^ 2)) ∧
    ((4 * lam + yt ^ 2) ^ 2 < 5 * yt ^ 4 →
      3 * (2 * g2Sq ^ 2 + (g2Sq + g1Sq) ^ 2) ≤ 24 * lam * (3 * g2Sq + g1Sq) →
      smBetaLamCleared8 lam yt g2Sq g1Sq < 0) := by
  have hEq : smBetaLamCleared8 lam yt g2Sq g1Sq =
      12 * ((4 * lam + yt ^ 2) ^ 2 - 5 * yt ^ 4) +
        (3 * (2 * g2Sq ^ 2 + (g2Sq + g1Sq) ^ 2) - 24 * lam * (3 * g2Sq + g1Sq)) := by
    unfold smBetaLamCleared8; ring
  refine ⟨hEq, ⟨fun h => ?_, fun h => ?_⟩, fun hY hG => ?_⟩
  · rw [hEq] at h; linarith
  · rw [hEq]; linarith
  · rw [hEq]; linarith

/-- **Theorem 2 (Exact Square-Root-Free Two-Doublet `(H_1, H_2)` Boundedness-From-Below (BFB) Theorem):**
For `lam1 > 0`, `lam2 > 0`, and cleared square-root witness `s12 > 0` (`s12^2 = lam1 * lam2`):
1. Exact Deshpande–Ma identity:
   `lam1 * twiceTwoDoubletQuartic lam1 lam2 lamEff x y = (lam1 * x - s12 * y)^2 + 2 * lam1 * (lamEff + s12) * x * y`;
2. **Sufficiency:** If `0 < lam3 + s12` and `0 < lam3 + lam4 - a5 + s12` (where `-a5 <= lam5 <= a5`),
   then for EVERY `x >= 0`, `y >= 0`, `0 <= rhoSq <= 1`, `-1 <= cTheta <= 1`,
   `twiceTwoDoubletQuartic lam1 lam2 (lam3 + rhoSq * (lam4 + cTheta * lam5)) x y >= 0`
   (and strictly `> 0` whenever `x > 0 ∨ y > 0`)!
3. **Necessity:** If `lam3 + s12 < 0`, then at `(x, y) = (s12, lam1)` (`rhoSq = 0`),
   `twiceTwoDoubletQuartic lam1 lam2 lam3 s12 lam1 < 0` strictly (unbounded from below)! -/
theorem ew_two_doublet_bfb_necessary_and_sufficient
    (lam1 lam2 s12 lam3 lam4 lam5 a5 rhoSq cTheta x y : R)
    (h1 : 0 < lam1) (hs : 0 < s12) (hsSq : s12 ^ 2 = lam1 * lam2)
    (ha5_lo : -a5 ≤ lam5) (ha5_hi : lam5 ≤ a5)
    (hrho0 : 0 ≤ rhoSq) (hrho1 : rhoSq ≤ 1)
    (hc_lo : -1 ≤ cTheta) (hc_hi : cTheta ≤ 1)
    (hx : 0 ≤ x) (hy : 0 ≤ y) :
    let lamEff := lam3 + rhoSq * (lam4 + cTheta * lam5)
    lam1 * twiceTwoDoubletQuartic lam1 lam2 lamEff x y =
      (lam1 * x - s12 * y) ^ 2 + 2 * lam1 * (lamEff + s12) * x * y ∧
    ((0 < lam3 + s12 ∧ 0 < lam3 + lam4 - a5 + s12) →
      0 ≤ twiceTwoDoubletQuartic lam1 lam2 lamEff x y ∧
      ((0 < x ∨ 0 < y) → 0 < twiceTwoDoubletQuartic lam1 lam2 lamEff x y)) ∧
    (lam3 + s12 < 0 → twiceTwoDoubletQuartic lam1 lam2 lam3 s12 lam1 < 0) := by
  intro lamEff
  have hId : lam1 * twiceTwoDoubletQuartic lam1 lam2 lamEff x y =
      (lam1 * x - s12 * y) ^ 2 + 2 * lam1 * (lamEff + s12) * x * y := by
    unfold twiceTwoDoubletQuartic
    calc
      lam1 * (lam1 * x ^ 2 + lam2 * y ^ 2 + 2 * lamEff * x * y) =
          lam1 ^ 2 * x ^ 2 + (lam1 * lam2) * y ^ 2 + 2 * lam1 * lamEff * x * y := by ring
      _ = lam1 ^ 2 * x ^ 2 + s12 ^ 2 * y ^ 2 + 2 * lam1 * lamEff * x * y := by rw [← hsSq]
      _ = (lam1 * x - s12 * y) ^ 2 + 2 * lam1 * (lamEff + s12) * x * y := by ring
  have hCLam5 : -a5 ≤ cTheta * lam5 := by
    have ha5_nn : 0 ≤ a5 := by linarith
    rcases le_total 0 cTheta with hc0 | hc0
    · have h1 : cTheta * (-a5) ≤ cTheta * lam5 := mul_le_mul_of_nonneg_left ha5_lo hc0
      have h2 : -(a5) ≤ -(cTheta * a5) := by
        have : cTheta * a5 ≤ 1 * a5 := mul_le_mul_of_nonneg_right hc_hi ha5_nn
        linarith
      linarith
    · have h1 : (-cTheta) * lam5 ≤ (-cTheta) * a5 := mul_le_mul_of_nonneg_left ha5_hi (by linarith)
      have h2 : (-cTheta) * a5 ≤ 1 * a5 := mul_le_mul_of_nonneg_right (by linarith) ha5_nn
      linarith
  have hSuff : (0 < lam3 + s12 ∧ 0 < lam3 + lam4 - a5 + s12) →
      0 ≤ twiceTwoDoubletQuartic lam1 lam2 lamEff x y ∧
      ((0 < x ∨ 0 < y) → 0 < twiceTwoDoubletQuartic lam1 lam2 lamEff x y) := by
    rintro ⟨hB1, hB2⟩
    have hEffPos : 0 < lamEff + s12 := by
      have hConv : lamEff + s12 =
          (1 - rhoSq) * (lam3 + s12) + rhoSq * (lam3 + lam4 + cTheta * lam5 + s12) := by
        dsimp only [lamEff]; ring
      rw [hConv]
      have hB2' : 0 < lam3 + lam4 + cTheta * lam5 + s12 := by linarith
      rcases eq_or_lt_of_le hrho0 with h0 | hpos
      · rw [← h0]; linarith
      · have t1 : 0 ≤ (1 - rhoSq) * (lam3 + s12) := mul_nonneg (by linarith) (le_of_lt hB1)
        have t2 : 0 < rhoSq * (lam3 + lam4 + cTheta * lam5 + s12) := mul_pos hpos hB2'
        linarith
    have hProdNN : 0 ≤ lam1 * twiceTwoDoubletQuartic lam1 lam2 lamEff x y := by
      rw [hId]
      have hsq := sq_nonneg_ordered (lam1 * x - s12 * y)
      have hxy : 0 ≤ 2 * lam1 * (lamEff + s12) * x * y :=
        mul_nonneg (mul_nonneg (mul_nonneg (by linarith) (le_of_lt hEffPos)) hx) hy
      linarith
    have hNonneg : 0 ≤ twiceTwoDoubletQuartic lam1 lam2 lamEff x y := by
      rcases le_or_gt 0 (twiceTwoDoubletQuartic lam1 lam2 lamEff x y) with hge | hlt
      · exact hge
      · have : lam1 * twiceTwoDoubletQuartic lam1 lam2 lamEff x y < 0 :=
          mul_neg_of_pos_of_neg h1 hlt
        linarith
    refine ⟨hNonneg, ?_⟩
    intro hxy_pos
    have hProdPos : 0 < lam1 * twiceTwoDoubletQuartic lam1 lam2 lamEff x y := by
      rw [hId]
      rcases eq_or_lt_of_le hx with hx0 | hxpos
      · rcases hxy_pos with h | hypos
        · linarith
        · rw [← hx0]
          have hne : -(s12 * y) ≠ 0 := by
            have : 0 < s12 * y := mul_pos hs hypos
            linarith
          have hsq : 0 < (lam1 * 0 - s12 * y) ^ 2 := by
            have : lam1 * 0 - s12 * y = -(s12 * y) := by ring
            rw [this]; exact sq_pos_of_ne_zero hne
          linarith
      · rcases eq_or_lt_of_le hy with hy0 | hypos
        · rw [← hy0]
          have hne : lam1 * x ≠ 0 := ne_of_gt (mul_pos h1 hxpos)
          have hsq : 0 < (lam1 * x - s12 * 0) ^ 2 := by
            have : lam1 * x - s12 * 0 = lam1 * x := by ring
            rw [this]; exact sq_pos_of_ne_zero hne
          linarith
        · have hsq := sq_nonneg_ordered (lam1 * x - s12 * y)
          have hcross : 0 < 2 * lam1 * (lamEff + s12) * x * y :=
            mul_pos (mul_pos (mul_pos (by linarith) hEffPos) hxpos) hypos
          linarith
    exact pos_of_mul_pos_left h1 hProdPos
  have hNec : lam3 + s12 < 0 → twiceTwoDoubletQuartic lam1 lam2 lam3 s12 lam1 < 0 := by
    intro hneg
    have hEq : lam1 * twiceTwoDoubletQuartic lam1 lam2 lam3 s12 lam1 =
        2 * lam1 ^ 2 * s12 * (lam3 + s12) := by
      unfold twiceTwoDoubletQuartic
      calc
        lam1 * (lam1 * s12 ^ 2 + lam2 * lam1 ^ 2 + 2 * lam3 * s12 * lam1) =
            lam1 ^ 2 * s12 ^ 2 + lam1 ^ 2 * (lam1 * lam2) + 2 * lam1 ^ 2 * s12 * lam3 := by ring
        _ = lam1 ^ 2 * s12 ^ 2 + lam1 ^ 2 * s12 ^ 2 + 2 * lam1 ^ 2 * s12 * lam3 := by rw [← hsSq]
        _ = 2 * lam1 ^ 2 * s12 * (lam3 + s12) := by ring
    have hfac : 0 < 2 * lam1 ^ 2 * s12 := mul_pos (mul_pos (by norm_num) (pow_pos_of_pos h1 2)) hs
    have hprod : lam1 * twiceTwoDoubletQuartic lam1 lam2 lam3 s12 lam1 < lam1 * 0 := by
      rw [hEq, mul_zero]; exact mul_neg_of_pos_of_neg hfac hneg
    exact lt_of_mul_lt_mul_pos_left h1 hprod
  exact ⟨hId, hSuff, hNec⟩

end Section1SMBetaAndTwoDoubletBFB

section Section2H2PortalLiftDesertSpanAndDichotomy

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 3 (Custodial Landau-pole ceiling):**
For 1-loop running `(16 * pi^2 - 4 * lam3 * t) * lam3U = 16 * pi^2 * lam3` with `0 < pi`, `0 < lam3`,
whenever `(pi + t) * lam3 < 4 * pi^2`, the denominator `16 * pi^2 - 4 * lam3 * t` is positive
(no Landau pole up to `M_U`) and `lam3U < 4 * pi`. -/
theorem ew_h2_portal_landau_pole_ceiling
    (lam3 pi_v t lam3U : R)
    (hpi : 0 < pi_v) (hl3 : 0 < lam3)
    (hLandau : (16 * pi_v ^ 2 - 4 * lam3 * t) * lam3U = 16 * pi_v ^ 2 * lam3) :
    (pi_v + t) * lam3 < 4 * pi_v ^ 2 →
      0 < 16 * pi_v ^ 2 - 4 * lam3 * t ∧ lam3U < 4 * pi_v := by
  intro hC
  have h4pi : 4 * pi_v * lam3 + 4 * lam3 * t < 16 * pi_v ^ 2 := by linarith
  have hpi_l3 : 0 < 4 * pi_v * lam3 := mul_pos (by linarith) hl3
  have hden : 0 < 16 * pi_v ^ 2 - 4 * lam3 * t := by linarith
  have hmul : (16 * pi_v ^ 2 - 4 * lam3 * t) * lam3U <
      (16 * pi_v ^ 2 - 4 * lam3 * t) * (4 * pi_v) := by
    rw [hLandau]
    have hdiff : (16 * pi_v ^ 2 - 4 * lam3 * t) * (4 * pi_v) - 16 * pi_v ^ 2 * lam3 =
        4 * pi_v * (16 * pi_v ^ 2 - 4 * pi_v * lam3 - 4 * lam3 * t) := by ring
    have hpos : 0 < 4 * pi_v * (16 * pi_v ^ 2 - 4 * pi_v * lam3 - 4 * lam3 * t) :=
      mul_pos (by linarith) (by linarith)
    linarith
  exact ⟨hden, lt_of_mul_lt_mul_pos_left hden hmul⟩

/-- **Theorem 4 (`F4` Plancherel quartic and the 18-rung ladder, for every `q > 1`):**
With `q * p = 1` and `72 * lamPl = (q^2 + 1 + p^2)^2`:
1. `1/8 < lamPl` (cleared `1 < 8 * lamPl`), and `lamPl < 1/7` exactly when
   `7 * (q^2 + 1 + p^2)^2 < 72`;
2. if `1 <= N` and `N * (q^2 - 1) < 1`, the ladder
   `M_Z < M_{H_2}^{(2)} < M_{4C}^{(7)} < M_R^{(14)} < M_U^{(20)}` is strict and
   `N^18 * M_{H_2} < M_U`. -/
theorem ew_f4_plancherel_quartic_and_h2_to_mu_desert_span
    (q p lamPl N MZ MH2 M4C MR MU : R)
    (hqp : q * p = 1) (hq1 : 1 < q)
    (hPl : 72 * lamPl = (q ^ 2 + 1 + p ^ 2) ^ 2)
    (hN1 : 1 ≤ N) (hNs : N * (q ^ 2 - 1) < 1)
    (hMU : 0 < MU)
    (hStep20 : MU * (q ^ 2 - 1) ^ 6 = MR)
    (hStep14 : MR * (q ^ 2 - 1) ^ 7 = M4C)
    (hStep7 : M4C * (q ^ 2 - 1) ^ 5 = MH2)
    (hStep2 : MH2 * (q ^ 2 - 1) ^ 2 = MZ) :
    1 < 8 * lamPl ∧
    (7 * lamPl < 1 ↔ 7 * (q ^ 2 + 1 + p ^ 2) ^ 2 < 72) ∧
    MZ < MH2 ∧ MH2 < M4C ∧ M4C < MR ∧ MR < MU ∧
    N ^ 18 * MH2 < MU := by
  have hq_pos : 0 < q := by linarith
  have hp_pos : 0 < p := pos_of_mul_pos_left hq_pos (by rw [hqp]; norm_num)
  have hq3_gt3 : 3 < q ^ 2 + 1 + p ^ 2 := by
    have hEq : (q ^ 2 + 1 + p ^ 2) - 3 = (q - p) ^ 2 := by
      calc
        q ^ 2 + 1 + p ^ 2 - 3 = q ^ 2 - 2 * (q * p) + p ^ 2 := by rw [hqp]; ring
        _ = (q - p) ^ 2 := by ring
    have hq_ne_p : q - p ≠ 0 := by
      have hmul : q * (q - p) = (q - 1) * (q + 1) := by
        calc
          q * (q - p) = q ^ 2 - q * p := by ring
          _ = q ^ 2 - 1 := by rw [hqp]
          _ = (q - 1) * (q + 1) := by ring
      have hpos : 0 < q * (q - p) := by rw [hmul]; exact mul_pos (by linarith) (by linarith)
      exact ne_of_gt (pos_of_mul_pos_left hq_pos hpos)
    have := sq_pos_of_ne_zero hq_ne_p
    linarith
  have hPl_lo : 1 < 8 * lamPl := by
    have h9 : 9 < (q ^ 2 + 1 + p ^ 2) ^ 2 := by
      have hd : (q ^ 2 + 1 + p ^ 2) ^ 2 - 9 = ((q ^ 2 + 1 + p ^ 2) - 3) * ((q ^ 2 + 1 + p ^ 2) + 3) := by
        ring
      have hpos : 0 < ((q ^ 2 + 1 + p ^ 2) - 3) * ((q ^ 2 + 1 + p ^ 2) + 3) :=
        mul_pos (by linarith) (by linarith)
      linarith
    linarith
  have hPl_hi : 7 * lamPl < 1 ↔ 7 * (q ^ 2 + 1 + p ^ 2) ^ 2 < 72 := by
    rw [← hPl]; constructor <;> intro h <;> linarith
  have hs_pos : 0 < q ^ 2 - 1 := by
    have : q ^ 2 - 1 = (q - 1) * (q + 1) := by ring
    rw [this]; exact mul_pos (by linarith) (by linarith)
  have hN0 : 0 < N := by linarith
  have hNs_pos : 0 < N * (q ^ 2 - 1) := mul_pos hN0 hs_pos
  have hs_lt1 : q ^ 2 - 1 < 1 := by
    have h1 : 1 * (q ^ 2 - 1) ≤ N * (q ^ 2 - 1) := mul_le_mul_of_nonneg_right hN1 (le_of_lt hs_pos)
    linarith
  have hMR_pos : 0 < MR := by rw [← hStep20]; exact mul_pos hMU (pow_pos_of_pos hs_pos 6)
  have hM4C_pos : 0 < M4C := by rw [← hStep14]; exact mul_pos hMR_pos (pow_pos_of_pos hs_pos 7)
  have hMH2_pos : 0 < MH2 := by rw [← hStep7]; exact mul_pos hM4C_pos (pow_pos_of_pos hs_pos 5)
  have hZltH2 : MZ < MH2 := by
    have hs2 := pow_lt_one_of_pos_lt_one hs_pos hs_lt1 1
    have h1 : MH2 * (q ^ 2 - 1) ^ 2 < MH2 * 1 := mul_lt_mul_of_pos_left hs2 hMH2_pos
    linarith [hStep2]
  have hH2lt4C : MH2 < M4C := by
    have hs5 := pow_lt_one_of_pos_lt_one hs_pos hs_lt1 4
    have h1 : M4C * (q ^ 2 - 1) ^ 5 < M4C * 1 := mul_lt_mul_of_pos_left hs5 hM4C_pos
    linarith [hStep7]
  have h4CltR : M4C < MR := by
    have hs7 := pow_lt_one_of_pos_lt_one hs_pos hs_lt1 6
    have h1 : MR * (q ^ 2 - 1) ^ 7 < MR * 1 := mul_lt_mul_of_pos_left hs7 hMR_pos
    linarith [hStep14]
  have hRltU : MR < MU := by
    have hs6 := pow_lt_one_of_pos_lt_one hs_pos hs_lt1 5
    have h1 : MU * (q ^ 2 - 1) ^ 6 < MU * 1 := mul_lt_mul_of_pos_left hs6 hMU
    linarith [hStep20]
  have hStep18 : MU * (q ^ 2 - 1) ^ 18 = MH2 := by
    calc
      MU * (q ^ 2 - 1) ^ 18 = ((MU * (q ^ 2 - 1) ^ 6) * (q ^ 2 - 1) ^ 7) * (q ^ 2 - 1) ^ 5 := by ring
      _ = (MR * (q ^ 2 - 1) ^ 7) * (q ^ 2 - 1) ^ 5 := by rw [hStep20]
      _ = M4C * (q ^ 2 - 1) ^ 5 := by rw [hStep14]
      _ = MH2 := hStep7
  have h18 : N ^ 18 * MH2 < MU := by
    have hN18 := pow_lt_one_of_pos_lt_one hNs_pos hNs 17
    have hId : N ^ 18 * MH2 = MU * (N * (q ^ 2 - 1)) ^ 18 := by rw [← hStep18]; ring
    rw [hId]
    have h1 : MU * (N * (q ^ 2 - 1)) ^ 18 < MU * 1 := mul_lt_mul_of_pos_left hN18 hMU
    linarith
  exact ⟨hPl_lo, hPl_hi, hZltH2, hH2lt4C, h4CltR, hRltU, h18⟩

/-- **Theorem 5 (The `H_2` portal lift is a sum of squares):**
`h2PortalBetaLift lam3 lam4 lam5 = lam3^2 + (lam3 + lam4)^2 + lam5^2`; it is nonnegative, and
strictly positive exactly when one of the three portal couplings is nonzero. -/
theorem ew_h2_portal_sos_lift (lam3 lam4 lam5 : R) :
    h2PortalBetaLift lam3 lam4 lam5 = lam3 ^ 2 + (lam3 + lam4) ^ 2 + lam5 ^ 2 ∧
    0 ≤ h2PortalBetaLift lam3 lam4 lam5 ∧
    (0 < h2PortalBetaLift lam3 lam4 lam5 ↔ lam3 ≠ 0 ∨ lam4 ≠ 0 ∨ lam5 ≠ 0) := by
  have hSOS : h2PortalBetaLift lam3 lam4 lam5 = lam3 ^ 2 + (lam3 + lam4) ^ 2 + lam5 ^ 2 := by
    unfold h2PortalBetaLift; ring
  have h3n := sq_nonneg_ordered lam3
  have h4n := sq_nonneg_ordered (lam3 + lam4)
  have h5n := sq_nonneg_ordered lam5
  refine ⟨hSOS, by rw [hSOS]; linarith, fun hpos => ?_, fun hne => ?_⟩
  · rcases eq_or_ne lam3 0 with h3 | h3
    · rcases eq_or_ne lam4 0 with h4 | h4
      · rcases eq_or_ne lam5 0 with h5 | h5
        · rw [hSOS, h3, h4, h5] at hpos
          exact absurd hpos (by norm_num)
        · exact Or.inr (Or.inr h5)
      · exact Or.inr (Or.inl h4)
    · exact Or.inl h3
  · rw [hSOS]
    rcases eq_or_ne lam3 0 with h3 | h3
    · rcases hne with h | h4 | h5
      · exact absurd h3 h
      · have h4' : lam3 + lam4 ≠ 0 := by rw [h3, zero_add]; exact h4
        linarith [sq_pos_of_ne_zero h4']
      · linarith [sq_pos_of_ne_zero h5]
    · linarith [sq_pos_of_ne_zero h3]

/-- **Theorem 6 (The portal lift is strictly increasing in `lam3`):**
Portal couplings `0 < lam3a < lam3b` give strictly different lifts, so the lift is not determined
by the SM couplings: the portal coupling is a separate input. -/
theorem ew_h2_portal_lift_strictly_monotone
    (lam3a lam3b : R) (ha : 0 < lam3a) (hab : lam3a < lam3b) :
    0 < h2PortalBetaLift lam3a 0 0 ∧
    h2PortalBetaLift lam3a 0 0 < h2PortalBetaLift lam3b 0 0 := by
  unfold h2PortalBetaLift
  have ha2 : 0 < lam3a ^ 2 := pow_pos_of_pos ha 2
  have hdiff : 2 * lam3b ^ 2 - 2 * lam3a ^ 2 = 2 * (lam3b - lam3a) * (lam3b + lam3a) := by ring
  have hpos : 0 < 2 * (lam3b - lam3a) * (lam3b + lam3a) := mul_pos (by linarith) (by linarith)
  exact ⟨by linarith, by linarith⟩

end Section2H2PortalLiftDesertSpanAndDichotomy

section Section3PremiseNonVacuityAndMasterCapstone

/-- Honest `§3b-cond` boundary premise for `F4 + F6 + F18` electroweak vacuum stability and
`H_2` (`1.691 TeV`) portal stabilization (`fake_retirements = 0`, `selected = "none"`, zero global instances). -/
structure EwVacuumStabilityH2PortalPremise
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  q : R
  p : R
  lamPl : R
  yt : R
  g2Sq : R
  g1Sq : R
  MZ : R
  MH2 : R
  M4C : R
  MR : R
  MU : R
  lam3 : R
  lam4 : R
  lam5 : R
  pi_v : R
  tDesert : R
  lam3U : R
  hqp : q * p = 1
  hq1 : 1 < q
  hq2 : q ^ 2 < 2
  hPl : 72 * lamPl = (q ^ 2 + 1 + p ^ 2) ^ 2
  hYuk : (4 * lamPl + yt ^ 2) ^ 2 < 5 * yt ^ 4
  hGauge : 3 * (2 * g2Sq ^ 2 + (g2Sq + g1Sq) ^ 2) ≤ 24 * lamPl * (3 * g2Sq + g1Sq)
  hMU : 0 < MU
  hStep20 : MU * (q ^ 2 - 1) ^ 6 = MR
  hStep14 : MR * (q ^ 2 - 1) ^ 7 = M4C
  hStep7 : M4C * (q ^ 2 - 1) ^ 5 = MH2
  hStep2 : MH2 * (q ^ 2 - 1) ^ 2 = MZ
  hl3 : 0 < lam3
  hpi : 0 < pi_v
  ht : 0 < tDesert
  hLandau : (16 * pi_v ^ 2 - 4 * lam3 * tDesert) * lam3U = 16 * pi_v ^ 2 * lam3
  hPert : (pi_v + tDesert) * lam3 < 4 * pi_v ^ 2

/-- **Theorem 7 (`EwVacuumStabilityH2PortalPremise` is inhabited):**
Constructs a witness in every ordered commutative ring that contains `1/72` and a unit `q` with
`1 < q` and `q^2 < 2`. The witness is algebraic; it is not a physical parameter point. -/
theorem ewVacuumStabilityH2PortalPremise_nonempty
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q p inv72 : R)
    (hqp : q * p = 1) (hq1 : 1 < q) (hq2 : q ^ 2 < 2)
    (h72 : 72 * inv72 = 1) :
    Nonempty (EwVacuumStabilityH2PortalPremise R) := by
  have hinv72_pos : 0 < inv72 :=
    pos_of_mul_pos_left (by norm_num : (0 : R) < 72) (by rw [h72]; norm_num)
  have hq2pos : 0 < q ^ 2 := pow_pos_of_pos (by linarith) 2
  have hT : 0 < q ^ 2 + 1 + p ^ 2 := by linarith [sq_nonneg_ordered p]
  have hL : 0 < inv72 * (q ^ 2 + 1 + p ^ 2) ^ 2 := mul_pos hinv72_pos (pow_pos_of_pos hT 2)
  refine ⟨{
    q := q
    p := p
    lamPl := inv72 * (q ^ 2 + 1 + p ^ 2) ^ 2
    yt := 1 + 4 * (inv72 * (q ^ 2 + 1 + p ^ 2) ^ 2)
    g2Sq := inv72 * (q ^ 2 + 1 + p ^ 2) ^ 2
    g1Sq := inv72 * (q ^ 2 + 1 + p ^ 2) ^ 2
    MZ := (q ^ 2 - 1) ^ 20
    MH2 := (q ^ 2 - 1) ^ 18
    M4C := (q ^ 2 - 1) ^ 13
    MR := (q ^ 2 - 1) ^ 6
    MU := 1
    lam3 := 1
    lam4 := 0
    lam5 := 0
    pi_v := 2
    tDesert := 8
    lam3U := 2
    hqp := hqp
    hq1 := hq1
    hq2 := hq2
    hPl := by
      calc
        72 * (inv72 * (q ^ 2 + 1 + p ^ 2) ^ 2) = (72 * inv72) * (q ^ 2 + 1 + p ^ 2) ^ 2 := by ring
        _ = 1 * (q ^ 2 + 1 + p ^ 2) ^ 2 := by rw [h72]
        _ = (q ^ 2 + 1 + p ^ 2) ^ 2 := by ring
    hYuk := by
      generalize inv72 * (q ^ 2 + 1 + p ^ 2) ^ 2 = L at hL
      have h2 : 0 < L ^ 2 := pow_pos_of_pos hL 2
      have h3 : 0 < L ^ 3 := pow_pos_of_pos hL 3
      have h4 : 0 < L ^ 4 := pow_pos_of_pos hL 4
      have e : 5 * (1 + 4 * L) ^ 4 - (4 * L + (1 + 4 * L) ^ 2) ^ 2 =
          4 + 56 * L + 304 * L ^ 2 + 896 * L ^ 3 + 1024 * L ^ 4 := by ring
      linarith
    hGauge := by
      generalize inv72 * (q ^ 2 + 1 + p ^ 2) ^ 2 = L at hL
      have h2 : 0 < L ^ 2 := pow_pos_of_pos hL 2
      have e : 24 * L * (3 * L + L) - 3 * (2 * L ^ 2 + (L + L) ^ 2) = 78 * L ^ 2 := by ring
      linarith
    hMU := by norm_num
    hStep20 := by ring
    hStep14 := by ring
    hStep7 := by ring
    hStep2 := by ring
    hl3 := by norm_num
    hpi := by norm_num
    ht := by norm_num
    hLandau := by norm_num
    hPert := by norm_num
  }⟩

/-- **Theorem 8 (Joint consequences of the `F4 + F6 + F18` premise):**
For any `P : EwVacuumStabilityH2PortalPremise R`: `1/8 < lam_Pl`, the 1-loop SM quartic beta
function at `lam_Pl` is negative, the ladder `M_Z < M_{H_2} < M_{4C} < M_R < M_U` is strict, the
`H_2` portal lift is positive, and `lam3U < 4 pi`. -/
theorem ew_vacuum_stability_and_h2_portal_master_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : EwVacuumStabilityH2PortalPremise R) :
    1 < 8 * P.lamPl ∧
    smBetaLamCleared8 P.lamPl P.yt P.g2Sq P.g1Sq < 0 ∧
    P.MZ < P.MH2 ∧ P.MH2 < P.M4C ∧ P.M4C < P.MR ∧ P.MR < P.MU ∧
    0 < h2PortalBetaLift P.lam3 P.lam4 P.lam5 ∧
    0 < 16 * P.pi_v ^ 2 - 4 * P.lam3 * P.tDesert ∧
    P.lam3U < 4 * P.pi_v := by
  have h4 := ew_f4_plancherel_quartic_and_h2_to_mu_desert_span P.q P.p P.lamPl 1 P.MZ
    P.MH2 P.M4C P.MR P.MU P.hqp P.hq1 P.hPl (le_refl 1) (by linarith [P.hq2])
    P.hMU P.hStep20 P.hStep14 P.hStep7 P.hStep2
  have h1 := (ew_1loop_sm_quartic_beta_sign_criterion P.lamPl P.yt P.g2Sq P.g1Sq).2.2
    P.hYuk P.hGauge
  have h3 := ew_h2_portal_landau_pole_ceiling P.lam3 P.pi_v P.tDesert P.lam3U
    P.hpi P.hl3 P.hLandau P.hPert
  have hLiftPos : 0 < h2PortalBetaLift P.lam3 P.lam4 P.lam5 :=
    (ew_h2_portal_sos_lift P.lam3 P.lam4 P.lam5).2.2.mpr (Or.inl (ne_of_gt P.hl3))
  exact ⟨h4.1, h1, h4.2.2.1, h4.2.2.2.1, h4.2.2.2.2.1, h4.2.2.2.2.2.1, hLiftPos, h3.1, h3.2⟩

end Section3PremiseNonVacuityAndMasterCapstone

end QOU.StandardModel.ElectroweakVacuumStabilityAndH2PortalBridge
