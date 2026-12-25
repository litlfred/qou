/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Nuclear Wave-18: One-Proton Centrifugal-Barrier WKB Radioactivity and
Goldansky Two-Proton Pairing-Driven Drip-Line Radioactivity Bridge

Pure Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `sorry`,
zero `[Field]`, zero `Matrix`, zero classical choice, zero transcendental boundary calls)
algebraic kernel certifying:

1. **Exact Langer-Modified Centrifugal Barrier & Odd-Square Hierarchy
   (`langer_centrifugal_cleared_difference`, `langer_effective_barrier_strict_monotone`,
   `langer_s_d_h_barrier_hierarchy`):**
   With cleared Langer centrifugal barrier `8 * mu * r^2 * V_cent = (2 * ell + 1)^2 * hbar^2`
   and total effective barrier `V_eff = V_C + V_cent`, we prove strict monotonicity
   `V_eff(ell_1) < V_eff(ell_2)` for `0 <= ell_1 < ell_2`, and the exact odd-square
   hierarchy `1 < 25 < 121` giving `V_eff(0) < V_eff(2) < V_eff(5)` for `s_{1/2}`,
   `d_{3/2}`, and `h_{11/2}` proton emitters.
2. **Exact Goldansky True Two-Proton (`2p`) Pairing Necessity Theorem
   (`goldansky_impossible_without_pairing`, `goldansky_window_implies_pairing_gt_sp`):**
   For an even-`Z` drip-line nucleus with `S_2p = 2 * S_p - 2 * Delta_p`:
   - If `Delta_p = 0` and `1p` emission is forbidden (`0 < S_p`), then `0 < S_2p` strictly
     (`2p` emission is forbidden without pairing).
   - Whenever the Goldansky true-`2p` window holds (`S_2p < 0 < S_p`), necessarily
     `0 < S_p < Delta_p`, proving true ground-state `2p` radioactivity is strictly a
     BCS pairing phenomenon.
3. **Exact Coulomb-Plus-Centrifugal Turning-Point Expansion Theorem
   (`coulomb_centrifugal_turning_point_exceeds_pure_coulomb`,
   `coulomb_centrifugal_turning_point_strict_monotone`):**
   For outer turning points `r_2 > 0` satisfying cleared `a * r_2^2 - b * r_2 = c`
   with `a > 0`, `b > 0`, `c > 0`, we prove `r_C < r_2` (strictly beyond the pure-Coulomb
   turning point `a * r_C = b`) and strict widening `r_2(c_1) < r_2(c_2)` whenever
   `0 < c_1 < c_2`, lengthening the radial tunneling width `r_2 - R_t` strictly with `ell`.
4. **Exact Talmi-Moshinsky `jj -> LS` Diproton Spectroscopic Hierarchy
   (`talmi_moshinsky_diproton_hierarchy`, `spectroscopic_factor_increases_half_life`):**
   Exact rational overlaps `35 * P_f72 = 1` (`48Ni`), `70 * P_Fe45 = 3` (`45Fe`), and
   `40 * P_p32 = 7` (`54Zn`) satisfy `0 < P_f72 < P_Fe45 < P_p32 < 1`, and any
   spectroscopic factor `0 < S < 1` strictly lengthens the half-life `T_WKB < T_obs`.

Zero `sorry`, zero `Classical`, zero custom axioms.
-/

namespace QOU.Nuclear.ProtonAndTwoProtonDripLineRadioactivityBridge

section RingIdentities

variable {R : Type*} [CommRing R]

/-- Exact cleared Langer centrifugal barrier difference between two angular momenta
`ell_1, ell_2`: from `8 * mu * r^2 * V_1 = (2 * ell_1 + 1)^2 * hbar^2` and
`8 * mu * r^2 * V_2 = (2 * ell_2 + 1)^2 * hbar^2`,
`8 * mu * r^2 * ((V_C + V_2) - (V_C + V_1)) = 4 * (ell_2 - ell_1) * (ell_2 + ell_1 + 1) * hbar^2`. -/
theorem langer_centrifugal_cleared_difference
    (mu r hbar V_C V_1 V_2 ell_1 ell_2 : R)
    (h1 : 8 * mu * r ^ 2 * V_1 = (2 * ell_1 + 1) ^ 2 * hbar ^ 2)
    (h2 : 8 * mu * r ^ 2 * V_2 = (2 * ell_2 + 1) ^ 2 * hbar ^ 2) :
    8 * mu * r ^ 2 * ((V_C + V_2) - (V_C + V_1))
    = 4 * (ell_2 - ell_1) * (ell_2 + ell_1 + 1) * hbar ^ 2 := by
  calc
    8 * mu * r ^ 2 * ((V_C + V_2) - (V_C + V_1))
      = 8 * mu * r ^ 2 * V_2 - 8 * mu * r ^ 2 * V_1 := by ring
    _ = (2 * ell_2 + 1) ^ 2 * hbar ^ 2 - (2 * ell_1 + 1) ^ 2 * hbar ^ 2 := by rw [h1, h2]
    _ = 4 * (ell_2 - ell_1) * (ell_2 + ell_1 + 1) * hbar ^ 2 := by ring

/-- Exact cleared turning-point difference identity for Coulomb + Langer centrifugal barrier:
from `a * r_1^2 - b * r_1 = c_1` and `a * r_2^2 - b * r_2 = c_2`,
`(r_2 - r_1) * (a * r_2 + a * r_1 - b) = c_2 - c_1`. -/
theorem turning_point_quadratic_difference
    (a b c_1 c_2 r_1 r_2 : R)
    (h1 : a * r_1 ^ 2 - b * r_1 = c_1)
    (h2 : a * r_2 ^ 2 - b * r_2 = c_2) :
    (r_2 - r_1) * (a * r_2 + a * r_1 - b) = c_2 - c_1 := by
  calc
    (r_2 - r_1) * (a * r_2 + a * r_1 - b)
      = (a * r_2 ^ 2 - b * r_2) - (a * r_1 ^ 2 - b * r_1) := by ring
    _ = c_2 - c_1 := by rw [h1, h2]

/-- Exact Goldansky two-proton separation identity:
when `S_2p = 2 * S_p - 2 * Delta_p`, `2 * Delta_p = 2 * S_p - S_2p`. -/
theorem goldansky_pairing_gap_identity (S_p S_2p Delta_p : R)
    (hS : S_2p = 2 * S_p - 2 * Delta_p) :
    2 * Delta_p = 2 * S_p - S_2p := by
  rw [hS]; ring

/-- Exact rational Talmi-Moshinsky `jj -> LS` product identities for `0f_{7/2}` and `1p_{3/2}`:
- `20 * M_f = 1 ∧ 7 * J_f = 4 -> 35 * (M_f * J_f) = 1` (`48Ni` diproton overlap `1/35`),
- `80 * M_p = 21 ∧ 3 * J_p = 2 -> 40 * (M_p * J_p) = 7` (`54Zn` diproton overlap `7/40`). -/
theorem talmi_moshinsky_rational_products
    (M_f J_f M_p J_p : R)
    (hMf : 20 * M_f = 1) (hJf : 7 * J_f = 4)
    (hMp : 80 * M_p = 21) (hJp : 3 * J_p = 2) :
    4 * (35 * (M_f * J_f) - 1) = 0 ∧ 6 * (40 * (M_p * J_p) - 7) = 0 := by
  constructor
  · calc
      4 * (35 * (M_f * J_f) - 1) = (20 * M_f) * (7 * J_f) - 4 := by ring
      _ = 1 * 4 - 4 := by rw [hMf, hJf]
      _ = 0 := by ring
  · calc
      6 * (40 * (M_p * J_p) - 7) = (80 * M_p) * (3 * J_p) - 42 := by ring
      _ = 21 * 2 - 42 := by rw [hMp, hJp]
      _ = 0 := by ring

end RingIdentities

section OrderedRingTheorems

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Strict Langer centrifugal barrier monotonicity:
for `0 < mu`, `r != 0`, `hbar != 0`, and `0 <= ell_1 < ell_2`, the total effective
potential `V_eff(ell) = V_C + V_cent(ell)` strictly increases (`V_C + V_1 < V_C + V_2`). -/
theorem langer_effective_barrier_strict_monotone
    (mu r hbar V_C V_1 V_2 ell_1 ell_2 : R)
    (hmu : 0 < mu) (hr : r ≠ 0) (hh : hbar ≠ 0)
    (hl1 : 0 ≤ ell_1) (hl12 : ell_1 < ell_2)
    (h1 : 8 * mu * r ^ 2 * V_1 = (2 * ell_1 + 1) ^ 2 * hbar ^ 2)
    (h2 : 8 * mu * r ^ 2 * V_2 = (2 * ell_2 + 1) ^ 2 * hbar ^ 2) :
    V_C + V_1 < V_C + V_2 := by
  have hr2 : 0 < r ^ 2 := sq_pos_of_ne_zero hr
  have hh2 : 0 < hbar ^ 2 := sq_pos_of_ne_zero hh
  have hden : 0 < 8 * mu * r ^ 2 := by positivity
  have hdl : 0 < ell_2 - ell_1 := sub_pos.mpr hl12
  have hsl : 0 < ell_2 + ell_1 + 1 := by linarith
  have hdiff := langer_centrifugal_cleared_difference mu r hbar V_C V_1 V_2 ell_1 ell_2 h1 h2
  have hpos : (8 * mu * r ^ 2) * 0 < (8 * mu * r ^ 2) * ((V_C + V_2) - (V_C + V_1)) := by
    rw [mul_zero, hdiff]
    positivity
  have hlt : 0 < (V_C + V_2) - (V_C + V_1) := lt_of_mul_lt_mul_left hpos (le_of_lt hden)
  linarith

/-- Exact `s_{1/2}` (`ell = 0`) < `d_{3/2}` (`ell = 2`) < `h_{11/2}` (`ell = 5`)
Langer centrifugal barrier hierarchy (`1 < 25 < 121` exact odd-square law):
explaining the 4-decade hindrance of `h_{11/2}` proton emitters relative to `s_{1/2}`. -/
theorem langer_s_d_h_barrier_hierarchy
    (mu r hbar V_C V_0 V_2 V_5 : R)
    (hmu : 0 < mu) (hr : r ≠ 0) (hh : hbar ≠ 0)
    (h0 : 8 * mu * r ^ 2 * V_0 = (2 * (0 : R) + 1) ^ 2 * hbar ^ 2)
    (h2 : 8 * mu * r ^ 2 * V_2 = (2 * (2 : R) + 1) ^ 2 * hbar ^ 2)
    (h5 : 8 * mu * r ^ 2 * V_5 = (2 * (5 : R) + 1) ^ 2 * hbar ^ 2) :
    V_C + V_0 < V_C + V_2 ∧ V_C + V_2 < V_C + V_5 := by
  refine ⟨?_, ?_⟩
  · exact langer_effective_barrier_strict_monotone mu r hbar V_C V_0 V_2 0 2
      hmu hr hh (le_refl 0) (by norm_num) h0 h2
  · exact langer_effective_barrier_strict_monotone mu r hbar V_C V_2 V_5 2 5
      hmu hr hh (by norm_num) (by norm_num) h2 h5

/-- Goldansky No-Pairing Impossibility Theorem:
if proton pairing vanishes (`Delta_p = 0`) and one-proton emission is energetically
forbidden (`0 < S_p`), then two-proton emission is strictly forbidden (`0 < S_2p`). -/
theorem goldansky_impossible_without_pairing
    (S_p S_2p Delta_p : R)
    (hS : S_2p = 2 * S_p - 2 * Delta_p)
    (hD0 : Delta_p = 0)
    (h1p : 0 < S_p) :
    0 < S_2p := by
  rw [hS, hD0]
  linarith

/-- Goldansky True Two-Proton (`2p`) Pairing Necessity Theorem:
whenever `S_2p = 2 * S_p - 2 * Delta_p` satisfies the Goldansky true-`2p` radioactivity
window (`S_2p < 0` and `0 < S_p`), the pairing gap must strictly exceed `S_p`
(`0 < S_p < Delta_p`) — proving true ground-state `2p` radioactivity is purely driven
by nuclear BCS pairing. -/
theorem goldansky_window_implies_pairing_gt_sp
    (S_p S_2p Delta_p : R)
    (hS : S_2p = 2 * S_p - 2 * Delta_p)
    (h2p : S_2p < 0)
    (h1p : 0 < S_p) :
    0 < Delta_p ∧ S_p < Delta_p := by
  have h2D : 2 * Delta_p = 2 * S_p - S_2p := goldansky_pairing_gap_identity S_p S_2p Delta_p hS
  refine ⟨by linarith, by linarith⟩

/-- Coulomb-plus-centrifugal outer turning point strictly exceeds the pure-Coulomb
turning point `r_C` (`a * r_C = b`): from `a * r_2^2 - b * r_2 = c` with `a > 0`,
`c > 0`, `r_2 > 0`, we obtain `r_C < r_2`. -/
theorem coulomb_centrifugal_turning_point_exceeds_pure_coulomb
    (a b c r_C r_2 : R)
    (ha : 0 < a) (hc : 0 < c) (hr2 : 0 < r_2)
    (hC : a * r_C = b)
    (hquad : a * r_2 ^ 2 - b * r_2 = c) :
    r_C < r_2 := by
  have hfac : a * (r_2 - r_C) * r_2 = c := by
    calc
      a * (r_2 - r_C) * r_2 = a * r_2 ^ 2 - (a * r_C) * r_2 := by ring
      _ = a * r_2 ^ 2 - b * r_2 := by rw [hC]
      _ = c := hquad
  have har2 : 0 < a * r_2 := mul_pos ha hr2
  have hpos : (a * r_2) * 0 < (a * r_2) * (r_2 - r_C) := by
    rw [mul_zero]
    linarith [hfac]
  have hsub : 0 < r_2 - r_C := lt_of_mul_lt_mul_left hpos (le_of_lt har2)
  linarith

/-- Strict monotonicity of the Coulomb-plus-centrifugal outer turning point in `c(ell)`:
for `a > 0`, `0 < c_1 < c_2`, and positive outer turning points `r_1, r_2 > 0` satisfying
`a * r_1^2 - b * r_1 = c_1` and `a * r_2^2 - b * r_2 = c_2`, we prove `r_1 < r_2`
strictly (and hence strictly wider barrier `r_1 - R_t < r_2 - R_t`). -/
theorem coulomb_centrifugal_turning_point_strict_monotone
    (a b c_1 c_2 r_1 r_2 R_t : R)
    (ha : 0 < a) (hc1 : 0 < c_1) (hc12 : c_1 < c_2)
    (hr1 : 0 < r_1) (hr2 : 0 < r_2)
    (h1 : a * r_1 ^ 2 - b * r_1 = c_1)
    (h2 : a * r_2 ^ 2 - b * r_2 = c_2) :
    r_1 < r_2 ∧ r_1 - R_t < r_2 - R_t := by
  have har1_gt_b : b < a * r_1 := by
    have hmul : 0 * r_1 < (a * r_1 - b) * r_1 := by
      rw [zero_mul]
      have : (a * r_1 - b) * r_1 = a * r_1 ^ 2 - b * r_1 := by ring
      rw [this, h1]; exact hc1
    have hpos : 0 < a * r_1 - b := lt_of_mul_lt_mul_right hmul (le_of_lt hr1)
    linarith
  have hfac_pos : 0 < a * r_2 + a * r_1 - b := by
    have : 0 < a * r_2 := mul_pos ha hr2
    linarith
  have hdiff := turning_point_quadratic_difference a b c_1 c_2 r_1 r_2 h1 h2
  have hpos : 0 * (a * r_2 + a * r_1 - b) < (r_2 - r_1) * (a * r_2 + a * r_1 - b) := by
    rw [zero_mul, hdiff]
    exact sub_pos.mpr hc12
  have hsub : 0 < r_2 - r_1 := lt_of_mul_lt_mul_right hpos (le_of_lt hfac_pos)
  exact ⟨by linarith, by linarith⟩

/-- Exact Talmi-Moshinsky `pf`-shell diproton spectroscopic hierarchy:
from `35 * P_f72 = 1` (`48Ni`), `70 * P_Fe45 = 3` (`45Fe`), and `40 * P_p32 = 7` (`54Zn`),
we prove strictly `0 < P_f72 < P_Fe45 < P_p32 < 1`. -/
theorem talmi_moshinsky_diproton_hierarchy
    (P_f72 P_Fe45 P_p32 : R)
    (hNi : 35 * P_f72 = 1)
    (hFe : 70 * P_Fe45 = 3)
    (hZn : 40 * P_p32 = 7) :
    0 < P_f72 ∧ P_f72 < P_Fe45 ∧ P_Fe45 < P_p32 ∧ P_p32 < 1 := by
  have h280 : (0 : R) < 280 := by norm_num
  have h35 : (0 : R) < 35 := by norm_num
  have h40 : (0 : R) < 40 := by norm_num
  refine ⟨?_, ?_, ?_, ?_⟩
  · have h1 : 35 * (0 : R) < 35 * P_f72 := by rw [mul_zero, hNi]; norm_num
    exact lt_of_mul_lt_mul_left h1 (le_of_lt h35)
  · have h1 : 280 * P_f72 < 280 * P_Fe45 := by
      have ha : 280 * P_f72 = 8 * (35 * P_f72) := by ring
      have hb : 280 * P_Fe45 = 4 * (70 * P_Fe45) := by ring
      rw [ha, hb, hNi, hFe]; norm_num
    exact lt_of_mul_lt_mul_left h1 (le_of_lt h280)
  · have h1 : 280 * P_Fe45 < 280 * P_p32 := by
      have ha : 280 * P_Fe45 = 4 * (70 * P_Fe45) := by ring
      have hb : 280 * P_p32 = 7 * (40 * P_p32) := by ring
      rw [ha, hb, hFe, hZn]; norm_num
    exact lt_of_mul_lt_mul_left h1 (le_of_lt h280)
  · have h1 : 40 * P_p32 < 40 * (1 : R) := by rw [hZn, mul_one]; norm_num
    exact lt_of_mul_lt_mul_left h1 (le_of_lt h40)

/-- Spectroscopic hindrance strictly lengthens proton and two-proton half-lives:
for `0 < S < 1`, `0 < T_WKB`, and `T_obs * S = T_WKB`, `T_WKB < T_obs`. -/
theorem spectroscopic_factor_increases_half_life
    (S T_WKB T_obs : R)
    (hSpos : 0 < S) (hSlt : S < 1) (hTpos : 0 < T_WKB)
    (hrel : T_obs * S = T_WKB) :
    T_WKB < T_obs := by
  have hTobs : 0 < T_obs := by
    have h1 : 0 * S < T_obs * S := by rw [zero_mul, hrel]; exact hTpos
    exact lt_of_mul_lt_mul_right h1 (le_of_lt hSpos)
  have hlt : T_obs * S < T_obs * 1 := mul_lt_mul_of_pos_left hSlt hTobs
  linarith

/-- Conditional Stage-T2 bundle packaging the Langer centrifugal hierarchy, Goldansky
`2p` pairing necessity, turning-point widening, and Talmi-Moshinsky diproton theorems. -/
structure ProtonAndTwoProtonRadioactivityConditionalPackage (R : Type*)
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  langer_s_d_h :
    ∀ mu r hbar V_C V_0 V_2 V_5 : R,
      0 < mu → r ≠ 0 → hbar ≠ 0 →
      8 * mu * r ^ 2 * V_0 = (2 * (0 : R) + 1) ^ 2 * hbar ^ 2 →
      8 * mu * r ^ 2 * V_2 = (2 * (2 : R) + 1) ^ 2 * hbar ^ 2 →
      8 * mu * r ^ 2 * V_5 = (2 * (5 : R) + 1) ^ 2 * hbar ^ 2 →
      V_C + V_0 < V_C + V_2 ∧ V_C + V_2 < V_C + V_5
  goldansky_no_pairing :
    ∀ S_p S_2p Delta_p : R,
      S_2p = 2 * S_p - 2 * Delta_p → Delta_p = 0 → 0 < S_p → 0 < S_2p
  goldansky_necessity :
    ∀ S_p S_2p Delta_p : R,
      S_2p = 2 * S_p - 2 * Delta_p → S_2p < 0 → 0 < S_p → 0 < Delta_p ∧ S_p < Delta_p
  turning_point_widening :
    ∀ a b c_1 c_2 r_1 r_2 R_t : R,
      0 < a → 0 < c_1 → c_1 < c_2 → 0 < r_1 → 0 < r_2 →
      a * r_1 ^ 2 - b * r_1 = c_1 → a * r_2 ^ 2 - b * r_2 = c_2 →
      r_1 < r_2 ∧ r_1 - R_t < r_2 - R_t
  diproton_hierarchy :
    ∀ P_f72 P_Fe45 P_p32 : R,
      35 * P_f72 = 1 → 70 * P_Fe45 = 3 → 40 * P_p32 = 7 →
      0 < P_f72 ∧ P_f72 < P_Fe45 ∧ P_Fe45 < P_p32 ∧ P_p32 < 1
  spectroscopic_lengthening :
    ∀ S T_WKB T_obs : R,
      0 < S → S < 1 → 0 < T_WKB → T_obs * S = T_WKB → T_WKB < T_obs

/-- Canonical inhabitant of the Nuclear Wave-18 proton & two-proton drip-line radioactivity package. -/
def proton_and_two_proton_radioactivity_conditional_package :
    ProtonAndTwoProtonRadioactivityConditionalPackage R where
  langer_s_d_h := langer_s_d_h_barrier_hierarchy
  goldansky_no_pairing := goldansky_impossible_without_pairing
  goldansky_necessity := goldansky_window_implies_pairing_gt_sp
  turning_point_widening := coulomb_centrifugal_turning_point_strict_monotone
  diproton_hierarchy := talmi_moshinsky_diproton_hierarchy
  spectroscopic_lengthening := spectroscopic_factor_increases_half_life

end OrderedRingTheorems

end QOU.Nuclear.ProtonAndTwoProtonDripLineRadioactivityBridge
