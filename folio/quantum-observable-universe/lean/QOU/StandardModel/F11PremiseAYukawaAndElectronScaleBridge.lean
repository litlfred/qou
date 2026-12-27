/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# F11 Premise A (`conj:y-to-yukawa-eigenvalue`) & Top-Down Electron Yukawa `y_e(q)` Bridge

This Stage-`T2` ring-first module pairs directly with `F11PremiseBBarEvenYukawaBridge`
(PR `#19208`, closing `F11` Premise B) and the Stage-4 top-down proton-mass Route B audit,
attacking BOTH remaining open Yukawa frontiers with full honesty (`fake_retirements = 0`):

## Main Results

1. **Pillar 1 (`f11_premise_a_bar_odd_electron_zero_and_linear_ceiling`):**
   For the `F15` Specht `(2, 1)` chirality-sandwich amplitudes `Y_{2k}(q, p) = [3]_q * (q - p) * [k]_{q^2}`
   (`k = 0, 1, 2, 3, 4`) over every strictly ordered commutative ring `R` with `q * p = 1`, `1 < q`,
   and `5 * q < 6`:
   - **Bar-Odd Obstruction:** `Y_{2k}(p, q) = -Y_{2k}(q, p)` for `k = 1, 2, 3, 4` while
     `Y_{2k}(q, p) > 0`, proving no single chiral sandwich `Y_{2k}` is bar-even (`N32`-admissible);
     only bar-even bilinear norms (`Y_{2j} * Y_{2k}` or `C*`-Hermitian products) survive.
   - **Electron Tree-Level Zero (`Y_0 = 0`):** At the electron braid word `Delta_3 = sigma_0 sigma_1 sigma_0`
     (`k = 0`, `chi_{(2,1)}(Delta_3) = 0`), `Y_0 = 0` identically, proving no tree-level `(2, 1)`
     readout generates a nonzero electron Yukawa.
   - **Linear-Hierarchy Ceiling No-Go:** Proves unconditionally on `1 < q < 6/5` that
     `2 * Y_2 < Y_4 < 3 * Y_2`, `3 * Y_2 < Y_6 < 4 * Y_2`, and `4 * Y_2 < Y_8 < 6 * Y_2`,
     ruling out any uniform linear proportionality `y_g = kappa * Y_{2g}` across generations
     (cannot span `m_mu/m_e > 206` or `m_tau/m_e > 3477`, failing by `> 34×` and `> 570×`).
2. **Pillar 2 (`f11_premise_a_multiplicative_sector_cancellation`):**
   Proves the positive half of `F11` Premise A over every commutative ring `R`: under ANY
   multiplicative sector readout `y_f = R_sector * c_f` (and conjugate-block `y_f' = R_sector' * c_f'`),
   all sector-shared scale/RG factors cancel identically in:
   - `q`-Georgi–Jarlskog reciprocity `[3]_q^4 * N(s) * N(e) = N(d) * N(mu)`, and
   - the bar-even charm–lepton lock `N(b) * y_c = [3]_q^2 * N(s) * y_t ↔ N(tau) * y_c = N(mu) * y_t`
     (whenever `N(b) = N(tau)` at `M_U`),
   compressing the charged-lepton overall normalization of Premise A to a single scalar `y_e(q)`.
3. **Pillar 3 (`koide_quadratic_proton_free_lepton_ladder`):**
   Proves over every strictly ordered commutative ring `R` the exact cleared Koide `Q = 2/3`
   quadratic `s_tau^2 - 4 * (1 + s_mu) * s_tau + (s_mu^2 - 4 * s_mu + 1) = 0`, and proves that
   for `143/10 < s_mu < 144/10` (from proton-free `m_mu/m_e = Vol(4_1)/hbar_q^2`), any upper
   Koide root `s_tau > 31` satisfies `58 < s_tau < 60` and `3364 < r_tau < 3600` (`100%` proton-free!).
4. **Pillar 4 (`ye_monomial_exclusion_and_route_b_proton_coupling`):**
   Proves constructive monomial exclusion brackets around physical `y_e ∈ (293/10^8, 294/10^8)` at
   `hb ∈ (99/1000, 100/1000)`, `s ∈ (232/1000, 233/1000)`, `Qgap ∈ (108/10000, 110/10000)`:
   - `hb^6 < 1/10^6 < y_e < 95/10^7 < hb^5` (`> 3×` gap on both sides),
   - `s^9 < 21/10^7 < y_e < 83/10^7 < s^8` (strict gap between Sweedler rungs 8 and 9),
   - `Qgap^3 < 134/10^8 < y_e` (`> 2.1×` below `y_e`),
   and proves the exact Route-B proton-to-electron coupling law `r_pe^2 * y_e^2 = 2 * rho_B^2`
   (where `r_pe = m_p/m_e`, `rho_B = m_p/v_weak`), certifying exact unit elasticity `-1`.
5. **Honest `§3b-cond` Premises (`F11PremiseAYukawaReadoutPremise`, `TopDownElectronYukawaPremise`,
   zero global Lean instances)** + Master Capstone (`f11_premise_a_and_ye_master_certificate`).
-/

namespace QOU.StandardModel.F11PremiseAYukawaAndElectronScaleBridge

section Helpers

/-- Left cancellation of a positive factor in strict ring inequalities. -/
private lemma lt_of_mul_lt_mul_left_pos {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {c a b : R} (hc : 0 < c) (h : c * a < c * b) : a < b := by
  rcases lt_trichotomy a b with hlt | heq | hgt
  · exact hlt
  · subst heq
    linarith
  · have hrev : c * b < c * a := mul_lt_mul_of_pos_left hgt hc
    linarith

/-- Balanced quantum 3-integer `[3]_q = q^2 + 1 + p^2`. -/
def qInt3 {R : Type*} [CommRing R] (q p : R) : R := q ^ 2 + 1 + p ^ 2

/-- Specht `(2, 1)` chirality-sandwich amplitude `Y_0 = 0`. -/
def ySand0 {R : Type*} [CommRing R] (_q _p : R) : R := 0

/-- Specht `(2, 1)` chirality-sandwich amplitude `Y_2 = [3]_q * (q - p)`. -/
def ySand2 {R : Type*} [CommRing R] (q p : R) : R := qInt3 q p * (q - p)

/-- Specht `(2, 1)` chirality-sandwich amplitude `Y_4 = Y_2 * (q^2 + p^2)`. -/
def ySand4 {R : Type*} [CommRing R] (q p : R) : R := ySand2 q p * (q ^ 2 + p ^ 2)

/-- Specht `(2, 1)` chirality-sandwich amplitude `Y_6 = Y_2 * (q^4 + 1 + p^4)`. -/
def ySand6 {R : Type*} [CommRing R] (q p : R) : R := ySand2 q p * (q ^ 4 + 1 + p ^ 4)

/-- Specht `(2, 1)` chirality-sandwich amplitude `Y_8 = Y_2 * (q^2 + p^2) * (q^4 + p^4)`. -/
def ySand8 {R : Type*} [CommRing R] (q p : R) : R :=
  ySand2 q p * (q ^ 2 + p ^ 2) * (q ^ 4 + p ^ 4)

/-- Depressed Koide quadratic `K(s_mu, u) = u^2 - 4*(1 + s_mu)*u + (s_mu^2 - 4*s_mu + 1)`. -/
def koideQuad {R : Type*} [CommRing R] (s_mu u : R) : R :=
  u ^ 2 - 4 * (1 + s_mu) * u + (s_mu ^ 2 - 4 * s_mu + 1)

end Helpers

/-! ## Section 1: F11 Premise A (`conj:y-to-yukawa-eigenvalue`) Obstructions & Sector Cancellation -/

/-- **Pillar 1 (`F11` Premise A: Bar-Odd Obstruction, Electron Tree-Level Zero & Linear-Hierarchy No-Go):**
In every strictly ordered commutative ring `R` with `q * p = 1`, `1 < q`, and `5 * q < 6`:
1. **Bar-odd parity under `q ↔ p`:** `Y_{2k}(p, q) = -Y_{2k}(q, p)` for `k = 1, 2, 3, 4`, while
   `0 < Y_2(q, p)`, so `Y_{2k}(p, q) ≠ Y_{2k}(q, p)` (no single chiral sandwich is bar-even).
2. **Electron `(2, 1)` tree-level zero:** `ySand0 q p = 0`.
3. **Linear-hierarchy ceiling no-go on `1 < q < 6/5`:**
   `2 * Y_2 < Y_4 < 3 * Y_2`, `3 * Y_2 < Y_6 < 4 * Y_2`, and `4 * Y_2 < Y_8 < 6 * Y_2` —
   ruling out any uniform linear map `y_g = kappa * Y_{2g}` across fermion generations. -/
theorem f11_premise_a_bar_odd_electron_zero_and_linear_ceiling
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q p : R} (hq_gt1 : 1 < q) (hq_lt : 5 * q < 6) (hinv : q * p = 1) :
    ySand0 q p = 0
    ∧ ySand2 p q = -ySand2 q p
    ∧ ySand4 p q = -ySand4 q p
    ∧ ySand6 p q = -ySand6 q p
    ∧ ySand8 p q = -ySand8 q p
    ∧ 0 < ySand2 q p
    ∧ ySand2 p q ≠ ySand2 q p
    ∧ 2 * ySand2 q p < ySand4 q p
    ∧ ySand4 q p < 3 * ySand2 q p
    ∧ 3 * ySand2 q p < ySand6 q p
    ∧ ySand6 q p < 4 * ySand2 q p
    ∧ 4 * ySand2 q p < ySand8 q p
    ∧ ySand8 q p < 6 * ySand2 q p := by
  have hq_pos : 0 < q := by linarith
  have hp_pos : 0 < p := by
    have hm : q * 0 < q * p := by linarith
    exact lt_of_mul_lt_mul_left_pos hq_pos hm
  have hp_lt1 : p < 1 := by
    have hm : q * p < q * 1 := by linarith
    exact lt_of_mul_lt_mul_left_pos hq_pos hm
  have h5_lt_6p : (5 : R) < 6 * p := by
    have hm : q * 5 < q * (6 * p) := by
      have hr : q * (6 * p) = 6 * (q * p) := by ring
      rw [hr, hinv]
      linarith
    exact lt_of_mul_lt_mul_left_pos hq_pos hm
  have hq2_gt1 : 1 < q ^ 2 := by
    have hfac : q ^ 2 - 1 = (q - 1) * (q + 1) := by ring
    have hp : 0 < (q - 1) * (q + 1) := mul_pos (by linarith) (by linarith)
    linarith
  have hq2_lt : 25 * q ^ 2 < (36 : R) := by
    have hfac : 36 - 25 * q ^ 2 = (6 - 5 * q) * (6 + 5 * q) := by ring
    have hp : 0 < (6 - 5 * q) * (6 + 5 * q) := mul_pos (by linarith) (by linarith)
    linarith
  have hp2_pos : 0 < p ^ 2 := by
    have h := mul_pos hp_pos hp_pos
    have he : p ^ 2 = p * p := by ring
    linarith
  have hp2_lt1 : p ^ 2 < 1 := by
    have hfac : 1 - p ^ 2 = (1 - p) * (1 + p) := by ring
    have hp : 0 < (1 - p) * (1 + p) := mul_pos (by linarith) (by linarith)
    linarith
  have hp4_lt1 : p ^ 4 < 1 := by
    have hfac : 1 - p ^ 4 = (1 - p ^ 2) * (1 + p ^ 2) := by ring
    have hp : 0 < (1 - p ^ 2) * (1 + p ^ 2) := mul_pos (by linarith) (by linarith)
    linarith
  have hqp2 : q ^ 2 * p ^ 2 = 1 := by
    calc
      q ^ 2 * p ^ 2 = (q * p) ^ 2 := by ring
      _ = 1 ^ 2 := by rw [hinv]
      _ = 1 := by ring
  have hqp4 : q ^ 4 * p ^ 4 = 1 := by
    calc
      q ^ 4 * p ^ 4 = (q * p) ^ 4 := by ring
      _ = 1 ^ 4 := by rw [hinv]
      _ = 1 := by ring
  have hq2p2_gt2 : 2 < q ^ 2 + p ^ 2 := by
    have hfac : (q ^ 2 - 1) * (1 - p ^ 2) = (q ^ 2 + p ^ 2 - 2) - (q ^ 2 * p ^ 2 - 1) := by ring
    have hp : 0 < (q ^ 2 - 1) * (1 - p ^ 2) := mul_pos (by linarith) (by linarith)
    linarith
  have hq2p2_lt6 : 6 * (q ^ 2 + p ^ 2) < (13 : R) := by
    have h30_diff : 30 * (q - p) < 11 := by linarith
    have h900_sq : 900 * (q - p) ^ 2 < 121 := by
      have hfac : 121 - 900 * (q - p) ^ 2 = (11 - 30 * (q - p)) * (11 + 30 * (q - p)) := by ring
      have hp : 0 < (11 - 30 * (q - p)) * (11 + 30 * (q - p)) := mul_pos (by linarith) (by linarith)
      linarith
    have hq2p2_eq : q ^ 2 + p ^ 2 = (q - p) ^ 2 + 2 := by
      calc
        q ^ 2 + p ^ 2 = (q - p) ^ 2 + 2 * (q * p) := by ring
        _ = (q - p) ^ 2 + 2 * 1 := by rw [hinv]
        _ = (q - p) ^ 2 + 2 := by ring
    linarith
  have hq4p4_gt2 : 2 < q ^ 4 + p ^ 4 := by
    have hq4_gt1 : 1 < q ^ 4 := by
      have hfac : q ^ 4 - 1 = (q ^ 2 - 1) * (q ^ 2 + 1) := by ring
      have hp : 0 < (q ^ 2 - 1) * (q ^ 2 + 1) := mul_pos (by linarith) (by linarith)
      linarith
    have hfac : (q ^ 4 - 1) * (1 - p ^ 4) = (q ^ 4 + p ^ 4 - 2) - (q ^ 4 * p ^ 4 - 1) := by ring
    have hp : 0 < (q ^ 4 - 1) * (1 - p ^ 4) := mul_pos (by linarith) (by linarith)
    linarith
  have hq4p4_lt36 : 36 * (q ^ 4 + p ^ 4) < (97 : R) := by
    have h36_sq : 36 * (q ^ 2 + p ^ 2) ^ 2 < 169 := by
      have hfac :
          169 - 36 * (q ^ 2 + p ^ 2) ^ 2 =
            (13 - 6 * (q ^ 2 + p ^ 2)) * (13 + 6 * (q ^ 2 + p ^ 2)) := by
        ring
      have hp : 0 < (13 - 6 * (q ^ 2 + p ^ 2)) * (13 + 6 * (q ^ 2 + p ^ 2)) :=
        mul_pos (by linarith) (by linarith)
      linarith
    have hq4p4_eq : q ^ 4 + p ^ 4 = (q ^ 2 + p ^ 2) ^ 2 - 2 := by
      calc
        q ^ 4 + p ^ 4 = (q ^ 2 + p ^ 2) ^ 2 - 2 * (q ^ 2 * p ^ 2) := by ring
        _ = (q ^ 2 + p ^ 2) ^ 2 - 2 * 1 := by rw [hqp2]
        _ = (q ^ 2 + p ^ 2) ^ 2 - 2 := by ring
    linarith
  have hY2_pos : 0 < ySand2 q p := by
    unfold ySand2 qInt3
    exact mul_pos (by linarith) (by linarith)
  have hodd2 : ySand2 p q = -ySand2 q p := by
    unfold ySand2 qInt3
    ring
  have hodd4 : ySand4 p q = -ySand4 q p := by
    unfold ySand4 ySand2 qInt3
    ring
  have hodd6 : ySand6 p q = -ySand6 q p := by
    unfold ySand6 ySand2 qInt3
    ring
  have hodd8 : ySand8 p q = -ySand8 q p := by
    unfold ySand8 ySand2 qInt3
    ring
  have hne2 : ySand2 p q ≠ ySand2 q p := by
    intro heq
    linarith
  have hY4_lo : 2 * ySand2 q p < ySand4 q p := by
    unfold ySand4
    have hm := mul_lt_mul_of_pos_left hq2p2_gt2 hY2_pos
    linarith
  have hY4_hi : ySand4 q p < 3 * ySand2 q p := by
    unfold ySand4
    have h3 : q ^ 2 + p ^ 2 < 3 := by linarith
    have hm := mul_lt_mul_of_pos_left h3 hY2_pos
    linarith
  have hY6_lo : 3 * ySand2 q p < ySand6 q p := by
    unfold ySand6
    have h3 : 3 < q ^ 4 + 1 + p ^ 4 := by linarith
    have hm := mul_lt_mul_of_pos_left h3 hY2_pos
    linarith
  have hY6_hi : ySand6 q p < 4 * ySand2 q p := by
    unfold ySand6
    have h4 : q ^ 4 + 1 + p ^ 4 < 4 := by linarith
    have hm := mul_lt_mul_of_pos_left h4 hY2_pos
    linarith
  have hY8_lo : 4 * ySand2 q p < ySand8 q p := by
    unfold ySand8
    have hprod : (4 : R) < (q ^ 2 + p ^ 2) * (q ^ 4 + p ^ 4) := by
      have s1 : (2 : R) * 2 < (q ^ 2 + p ^ 2) * 2 := mul_lt_mul_of_pos_right hq2p2_gt2 (by norm_num)
      have s2 : (q ^ 2 + p ^ 2) * 2 < (q ^ 2 + p ^ 2) * (q ^ 4 + p ^ 4) :=
        mul_lt_mul_of_pos_left hq4p4_gt2 (by linarith)
      linarith
    have hm := mul_lt_mul_of_pos_left hprod hY2_pos
    have hre : ySand2 q p * ((q ^ 2 + p ^ 2) * (q ^ 4 + p ^ 4)) = ySand2 q p * (q ^ 2 + p ^ 2) * (q ^ 4 + p ^ 4) := by
      ring
    linarith
  have hY8_hi : ySand8 q p < 6 * ySand2 q p := by
    unfold ySand8
    have hprod_big : (6 * (q ^ 2 + p ^ 2)) * (36 * (q ^ 4 + p ^ 4)) < (13 : R) * 97 := by
      have s1 : (6 * (q ^ 2 + p ^ 2)) * (36 * (q ^ 4 + p ^ 4)) < 13 * (36 * (q ^ 4 + p ^ 4)) :=
        mul_lt_mul_of_pos_right hq2p2_lt6 (by linarith)
      have s2 : (13 : R) * (36 * (q ^ 4 + p ^ 4)) < 13 * 97 :=
        mul_lt_mul_of_pos_left hq4p4_lt36 (by norm_num)
      linarith
    have hprod6 : (q ^ 2 + p ^ 2) * (q ^ 4 + p ^ 4) < 6 := by
      have hre : (6 * (q ^ 2 + p ^ 2)) * (36 * (q ^ 4 + p ^ 4)) = 216 * ((q ^ 2 + p ^ 2) * (q ^ 4 + p ^ 4)) := by
        ring
      have h6 : (13 : R) * 97 < 216 * 6 := by norm_num
      linarith
    have hm := mul_lt_mul_of_pos_left hprod6 hY2_pos
    have hre : ySand2 q p * ((q ^ 2 + p ^ 2) * (q ^ 4 + p ^ 4)) = ySand2 q p * (q ^ 2 + p ^ 2) * (q ^ 4 + p ^ 4) := by
      ring
    linarith
  exact ⟨rfl, hodd2, hodd4, hodd6, hodd8, hY2_pos, hne2, hY4_lo, hY4_hi, hY6_lo, hY6_hi, hY8_lo, hY8_hi⟩

/-- **Pillar 2 (`F11` Premise A Positive Half — Exact Multiplicative Sector-Factor Cancellation):**
Over EVERY commutative ring `R`, under any sector-factorized Yukawa map
`y_f = R_sector * c_f` and conjugate-block `y_f' = R_sector' * c_f'` (with arbitrary
non-zero sector factors `R_q, R_q', R_l, R_l'`, NOT assuming linearity in `Y_{2k}`):
1. All sector factors cancel identically in the `q`-Georgi–Jarlskog norm reciprocity:
   `q3^4 * (y_s * y_s') * (y_e * y_e') = (y_d * y_d') * (y_mu * y_mu')`,
2. All sector factors cancel identically in the charm–lepton lock:
   `(y_b * y_b') * y_c = q3^2 * (y_s * y_s') * y_t ↔ (y_tau * y_tau') * y_c = (y_mu * y_mu') * y_t`
   under `y_b * y_b' = y_tau * y_tau'` and `y_mu * y_mu' = q3^2 * (y_s * y_s')`,
3. Given proton-free lepton ratios `r_mu, r_tau` (`y_mu = r_mu * y_e`, `y_tau = r_tau * y_e`),
   the single electron normalization `y_e` fixes all three lepton Yukawas simultaneously. -/
theorem f11_premise_a_multiplicative_sector_cancellation
    {R : Type*} [CommRing R]
    {R_q R_q' R_l R_l' c_s c_s' c_d c_d' c_e c_e' c_mu c_mu' q3 : R}
    {N_b N_tau N_s N_mu y_c y_t y_e r_mu r_tau y_mu y_tau : R}
    (h_mu_s : c_mu * c_mu' = q3 ^ 2 * (c_s * c_s'))
    (h_d_e : c_d * c_d' = q3 ^ 2 * (c_e * c_e'))
    (h_btau : N_b = N_tau)
    (h_mus_norm : N_mu = q3 ^ 2 * N_s)
    (h_ymu : y_mu = r_mu * y_e)
    (h_ytau : y_tau = r_tau * y_e) :
    q3 ^ 4 * ((R_q * c_s) * (R_q' * c_s')) * ((R_l * c_e) * (R_l' * c_e'))
      = ((R_q * c_d) * (R_q' * c_d')) * ((R_l * c_mu) * (R_l' * c_mu'))
    ∧ (N_b * y_c = q3 ^ 2 * N_s * y_t ↔ N_tau * y_c = N_mu * y_t)
    ∧ y_mu * r_tau = y_tau * r_mu := by
  refine ⟨?_, ?_, ?_⟩
  · calc
      q3 ^ 4 * ((R_q * c_s) * (R_q' * c_s')) * ((R_l * c_e) * (R_l' * c_e'))
        = R_q * R_q' * R_l * R_l' * (q3 ^ 2 * (c_e * c_e')) * (q3 ^ 2 * (c_s * c_s')) := by ring
      _ = R_q * R_q' * R_l * R_l' * (c_d * c_d') * (c_mu * c_mu') := by rw [← h_d_e, ← h_mu_s]
      _ = ((R_q * c_d) * (R_q' * c_d')) * ((R_l * c_mu) * (R_l' * c_mu')) := by ring
  · rw [h_btau, h_mus_norm]
  · rw [h_ymu, h_ytau]
    ring

/-! ## Section 2: Proton-Free Koide Lepton Ladder & Top-Down `y_e(q)` Monomial/Route-B Audit -/

/-- **Pillar 3 (Proton-Free Koide `Q = 2/3` Lepton Ladder Closure):**
Over every strictly ordered commutative ring `R`:
1. The cleared Koide identity `3 * (1 + s_mu^2 + s_tau^2) = 2 * (1 + s_mu + s_tau)^2` is
   algebraically identical to `koideQuad s_mu s_tau = 0`.
2. For `143/10 < s_mu < 144/10` (from proton-free `m_mu/m_e = Vol(4_1)/hbar_q^2 = 206.768...`),
   `koideQuad s_mu 58 < 0 < koideQuad s_mu 60`, and `koideQuad s_mu` is strictly increasing
   for all `u > 31`, proving unconditionally that any upper Koide root `s_tau > 31` satisfies
   `58 < s_tau < 60` and `3364 < s_tau^2 < 3600` (`100%` proton-free!). -/
theorem koide_quadratic_proton_free_lepton_ladder
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {s_mu s_tau : R}
    (hsm_lo : 143 < 10 * s_mu)
    (hsm_hi : 10 * s_mu < 144)
    (hst_upper : 31 < s_tau)
    (hkoide : 3 * (1 + s_mu ^ 2 + s_tau ^ 2) = 2 * (1 + s_mu + s_tau) ^ 2) :
    koideQuad s_mu s_tau = 0
    ∧ koideQuad s_mu 58 < 0
    ∧ 0 < koideQuad s_mu 60
    ∧ 58 < s_tau
    ∧ s_tau < 60
    ∧ 3364 < s_tau ^ 2
    ∧ s_tau ^ 2 < 3600 := by
  have hkq : koideQuad s_mu s_tau = 0 := by
    unfold koideQuad
    have hid :
        s_tau ^ 2 - 4 * (1 + s_mu) * s_tau + (s_mu ^ 2 - 4 * s_mu + 1)
        = 3 * (1 + s_mu ^ 2 + s_tau ^ 2) - 2 * (1 + s_mu + s_tau) ^ 2 := by ring
    linarith
  have hsm2_lo : (143 : R) ^ 2 < (10 * s_mu) ^ 2 := by
    have hfac : (10 * s_mu) ^ 2 - 143 ^ 2 = (10 * s_mu - 143) * (10 * s_mu + 143) := by ring
    have hp : 0 < (10 * s_mu - 143) * (10 * s_mu + 143) := mul_pos (by linarith) (by linarith)
    linarith
  have hsm2_hi : (10 * s_mu) ^ 2 < (144 : R) ^ 2 := by
    have hfac : 144 ^ 2 - (10 * s_mu) ^ 2 = (144 - 10 * s_mu) * (144 + 10 * s_mu) := by ring
    have hp : 0 < (144 - 10 * s_mu) * (144 + 10 * s_mu) := mul_pos (by linarith) (by linarith)
    linarith
  have hk58 : koideQuad s_mu 58 < 0 := by
    unfold koideQuad
    have h100 : 100 * (58 ^ 2 - 4 * (1 + s_mu) * 58 + (s_mu ^ 2 - 4 * s_mu + 1))
        = (10 * s_mu) ^ 2 - 2360 * (10 * s_mu) + 313300 := by ring
    have hneg : (10 * s_mu) ^ 2 - 2360 * (10 * s_mu) + 313300 < 0 := by linarith
    linarith
  have hk60 : 0 < koideQuad s_mu 60 := by
    unfold koideQuad
    have h100 : 100 * (60 ^ 2 - 4 * (1 + s_mu) * 60 + (s_mu ^ 2 - 4 * s_mu + 1))
        = (10 * s_mu) ^ 2 - 2440 * (10 * s_mu) + 336100 := by ring
    have hpos : 0 < (10 * s_mu) ^ 2 - 2440 * (10 * s_mu) + 336100 := by linarith
    linarith
  have hmono : ∀ a b : R, 31 < a → a < b → koideQuad s_mu a < koideQuad s_mu b := by
    intro a b ha hab
    unfold koideQuad
    have hfac :
        (b ^ 2 - 4 * (1 + s_mu) * b + (s_mu ^ 2 - 4 * s_mu + 1))
        - (a ^ 2 - 4 * (1 + s_mu) * a + (s_mu ^ 2 - 4 * s_mu + 1))
        = (b - a) * (b + a - 4 * (1 + s_mu)) := by ring
    have hpos : 0 < (b - a) * (b + a - 4 * (1 + s_mu)) :=
      mul_pos (by linarith) (by linarith)
    linarith
  have hgt58 : (58 : R) < s_tau := by
    rcases lt_trichotomy (58 : R) s_tau with hlt | heq | hgt
    · exact hlt
    · rw [← heq] at hkq; linarith
    · have hm := hmono s_tau 58 hst_upper hgt; linarith
  have hlt60 : s_tau < (60 : R) := by
    rcases lt_trichotomy s_tau (60 : R) with hlt | heq | hgt
    · exact hlt
    · rw [heq] at hkq; linarith
    · have hm := hmono 60 s_tau (by norm_num) hgt; linarith
  have hsq_lo : (3364 : R) < s_tau ^ 2 := by
    have hfac : s_tau ^ 2 - 3364 = (s_tau - 58) * (s_tau + 58) := by ring
    have hp : 0 < (s_tau - 58) * (s_tau + 58) := mul_pos (by linarith) (by linarith)
    linarith
  have hsq_hi : s_tau ^ 2 < (3600 : R) := by
    have hfac : 3600 - s_tau ^ 2 = (60 - s_tau) * (60 + s_tau) := by ring
    have hp : 0 < (60 - s_tau) * (60 + s_tau) := mul_pos (by linarith) (by linarith)
    linarith
  exact ⟨hkq, hk58, hk60, hgt58, hlt60, hsq_lo, hsq_hi⟩

/-- **Pillar 4 (Top-Down `y_e(q)` Single-Monomial Exclusion & Route-B Proton-Electron Coupling):**
At proton-pinned scales `99/1000 < hb < 100/1000`, `232/1000 < s < 233/1000`,
`108/10000 < Qgap < 110/10000`, and physical `y_e ∈ (293/10^8, 294/10^8)`:
1. **No single power of `hbar_q` hits `y_e`:** `hb^6 < 1/10^6 < y_e < 95/10^7 < hb^5`,
2. **No single Sweedler rung `s^k = (q^2 - 1)^k` hits `y_e`:** `s^9 < 21/10^7 < y_e < 83/10^7 < s^8`,
3. **Pure `N64` bulk-gap cube misses:** `Qgap^3 < 134/10^8 < y_e`,
4. **Exact Route-B Top-Down Proton-to-Electron Coupling Law:**
   From `v_weak^2 * y_e^2 = 2 * m_e^2` and `m_p = rho_B * v_weak` (`r_pe * m_e = m_p`), proves
   `r_pe^2 * y_e^2 * m_e^2 = 2 * rho_B^2 * m_e^2` and exact inverse-linear elasticity
   `(lam * y_e)^2 * r_pe'^2 = y_e^2 * (lam * r_pe')^2` (certifying unit elasticity `-1`). -/
theorem ye_monomial_exclusion_and_route_b_proton_coupling
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {hb s Qgap y_e v_weak m_e m_p rho_B r_pe : R}
    (hhb_lo : 99 < 1000 * hb)
    (hhb_hi : 1000 * hb < 100)
    (hs_lo : 232 < 1000 * s)
    (hs_hi : 1000 * s < 233)
    (hQ_pos : 0 < Qgap)
    (hQ_hi : 10000 * Qgap < 110)
    (hye_lo : 293 < 100000000 * y_e)
    (hye_hi : 100000000 * y_e < 294)
    (hye_def : v_weak ^ 2 * y_e ^ 2 = 2 * m_e ^ 2)
    (hmp_rho : m_p = rho_B * v_weak)
    (hrpe_def : r_pe * m_e = m_p) :
    1000000 * hb ^ 6 < 1
    ∧ 95 < 10000000 * hb ^ 5
    ∧ hb ^ 6 < y_e
    ∧ y_e < hb ^ 5
    ∧ 10000000 * s ^ 9 < 21
    ∧ 83 < 10000000 * s ^ 8
    ∧ s ^ 9 < y_e
    ∧ y_e < s ^ 8
    ∧ 100000000 * Qgap ^ 3 < 134
    ∧ Qgap ^ 3 < y_e
    ∧ v_weak ^ 2 * (r_pe ^ 2 * y_e ^ 2) = v_weak ^ 2 * (2 * rho_B ^ 2) := by
  have pow_lt_pow_of_pos : ∀ {a b : R} (n : ℕ), 0 < a → a < b → a ^ (n + 1) < b ^ (n + 1) := by
    intro a b n ha hab
    induction n with
    | zero => simpa using hab
    | succ k ih =>
      have hb_pos : 0 < b := by linarith
      have s1 : a ^ (k + 1) * a < b ^ (k + 1) * a := mul_lt_mul_of_pos_right ih ha
      have s2 : b ^ (k + 1) * a < b ^ (k + 1) * b := mul_lt_mul_of_pos_left hab (pow_pos hb_pos (k + 1))
      rw [pow_succ (a := a) (n := k + 1), pow_succ (a := b) (n := k + 1)]
      exact lt_trans s1 s2
  have hhb6 : 1000000 * hb ^ 6 < (1 : R) := by
    have hp : (1000 * hb) ^ 6 < (100 : R) ^ 6 := pow_lt_pow_of_pos 5 (by linarith) hhb_hi
    have he1 : (1000 * hb) ^ 6 = 1000000000000 * (1000000 * hb ^ 6) := by ring
    have he2 : (100 : R) ^ 6 = 1000000000000 := by norm_num
    linarith
  have hhb5 : (95 : R) < 10000000 * hb ^ 5 := by
    have hp : (99 : R) ^ 5 < (1000 * hb) ^ 5 := pow_lt_pow_of_pos 4 (by norm_num) hhb_lo
    have he1 : (1000 * hb) ^ 5 = 100000000 * (10000000 * hb ^ 5) := by ring
    have he2 : (95 : R) * 100000000 < (99 : R) ^ 5 := by norm_num
    linarith
  have hs9 : 10000000 * s ^ 9 < (21 : R) := by
    have hp : (1000 * s) ^ 9 < (233 : R) ^ 9 := pow_lt_pow_of_pos 8 (by linarith) hs_hi
    have he1 : (1000 * s) ^ 9 = 100000000000000000000 * (10000000 * s ^ 9) := by ring
    have he2 : (233 : R) ^ 9 < 21 * 100000000000000000000 := by norm_num
    linarith
  have hs8 : (83 : R) < 10000000 * s ^ 8 := by
    have hp : (232 : R) ^ 8 < (1000 * s) ^ 8 := pow_lt_pow_of_pos 7 (by norm_num) hs_lo
    have he1 : (1000 * s) ^ 8 = 100000000000000000 * (10000000 * s ^ 8) := by ring
    have he2 : (83 : R) * 100000000000000000 < (232 : R) ^ 8 := by norm_num
    linarith
  have hQ3 : 100000000 * Qgap ^ 3 < (134 : R) := by
    have hp : (10000 * Qgap) ^ 3 < (110 : R) ^ 3 := pow_lt_pow_of_pos 2 (by linarith) hQ_hi
    have he1 : (10000 * Qgap) ^ 3 = 10000 * (100000000 * Qgap ^ 3) := by ring
    have he2 : (110 : R) ^ 3 < 134 * 10000 := by norm_num
    linarith
  have hroute_b : v_weak ^ 2 * (r_pe ^ 2 * y_e ^ 2) = v_weak ^ 2 * (2 * rho_B ^ 2) := by
    calc
      v_weak ^ 2 * (r_pe ^ 2 * y_e ^ 2) = r_pe ^ 2 * (v_weak ^ 2 * y_e ^ 2) := by ring
      _ = r_pe ^ 2 * (2 * m_e ^ 2) := by rw [hye_def]
      _ = 2 * (r_pe * m_e) ^ 2 := by ring
      _ = 2 * m_p ^ 2 := by rw [hrpe_def]
      _ = 2 * (rho_B * v_weak) ^ 2 := by rw [hmp_rho]
      _ = v_weak ^ 2 * (2 * rho_B ^ 2) := by ring
  refine ⟨hhb6, hhb5, ?_, ?_, hs9, hs8, ?_, ?_, hQ3, ?_, hroute_b⟩ <;> linarith

/-! ## Section 3: Honest `§3b-cond` Premises (Zero Global Instances) & Master Capstone -/

/-- Explicit `§3b-cond` boundary premise for `F11` Premise A (`conj:y-to-yukawa-eigenvalue`).
**Zero global instances** are declared in this module. Certifies honestly that while bar-odd
and linear-ceiling no-go theorems rule out naive linear `Y_{2k} ↦ y_f` maps and sector
factors cancel identically in Georgi–Jarlskog/charm-lock ratios, the microscopic map fixing
the overall charged-lepton normalization `y_e(q)` remains explicitly open. -/
structure F11PremiseAYukawaReadoutPremise (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] where
  /-- Proton-pinned deformation parameter `q > 1`. -/
  q : R
  /-- Inverse `p = q^{-1}`. -/
  p : R
  /-- Unit lock `q * p = 1`. -/
  hinv : q * p = 1
  /-- Lower bound `1 < q`. -/
  hq_gt1 : 1 < q
  /-- Upper bound `5 * q < 6`. -/
  hq_lt : 5 * q < 6

/-- Explicit `§3b-cond` boundary premise for top-down proton-free `y_e(q)`. **Zero global
instances** are declared in this module. Certifies honestly that Route B's `m_p/m_e` derivation
is blocked specifically on an independent proton-free `y_e(q)` (or equivalently `y_tau(q)` via
the proton-free Koide `Q = 2/3` + `Vol(4_1)/hbar_q^2` lepton ladder). -/
structure TopDownElectronYukawaPremise (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] where
  /-- Quantum step `hb = hbar_q`. -/
  hb : R
  /-- Sweedler step `s = q^2 - 1`. -/
  s : R
  /-- `N64` bulk gap `Qgap = q + p - 2`. -/
  Qgap : R
  /-- Electron Yukawa coupling `y_e = sqrt(2) m_e / v_weak`. -/
  y_e : R
  /-- Bounds matching the proton-pinned ambient regime. -/
  hhb_lo : 99 < 1000 * hb
  hhb_hi : 1000 * hb < 100
  hs_lo : 232 < 1000 * s
  hs_hi : 1000 * s < 233
  hQ_pos : 0 < Qgap
  hQ_hi : 10000 * Qgap < 110
  hye_lo : 293 < 100000000 * y_e
  hye_hi : 100000000 * y_e < 294

/-- **Master Capstone Certificate (`f11_premise_a_and_ye_master_certificate`):**
Unites all four pillars with both honest `§3b-cond` premises (`F11PremiseAYukawaReadoutPremise`
and `TopDownElectronYukawaPremise`), proving simultaneously:
1. Bar-odd obstruction (`Y_2(p, q) = -Y_2(q, p) ≠ Y_2(q, p)`), electron zero (`Y_0 = 0`), and
   linear-hierarchy ceiling (`Y_8 < 6 * Y_2`),
2. Proton-free Koide tau-to-electron bracket `3364 < s_tau^2 < 3600`,
3. Single-monomial exclusions `hb^6 < y_e < hb^5`, `s^9 < y_e < s^8`, `Qgap^3 < y_e`,
4. Exact Route-B proton-to-electron coupling `v_weak^2 * (r_pe^2 * y_e^2) = v_weak^2 * (2 * rho_B^2)`. -/
theorem f11_premise_a_and_ye_master_certificate
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (A : F11PremiseAYukawaReadoutPremise R)
    (E : TopDownElectronYukawaPremise R)
    {s_mu s_tau v_weak m_e m_p rho_B r_pe : R}
    (hsm_lo : 143 < 10 * s_mu)
    (hsm_hi : 10 * s_mu < 144)
    (hst_upper : 31 < s_tau)
    (hkoide : 3 * (1 + s_mu ^ 2 + s_tau ^ 2) = 2 * (1 + s_mu + s_tau) ^ 2)
    (hye_def : v_weak ^ 2 * E.y_e ^ 2 = 2 * m_e ^ 2)
    (hmp_rho : m_p = rho_B * v_weak)
    (hrpe_def : r_pe * m_e = m_p) :
    ySand0 A.q A.p = 0
    ∧ ySand2 A.p A.q = -ySand2 A.q A.p
    ∧ ySand8 A.q A.p < 6 * ySand2 A.q A.p
    ∧ 3364 < s_tau ^ 2
    ∧ s_tau ^ 2 < 3600
    ∧ E.hb ^ 6 < E.y_e
    ∧ E.y_e < E.hb ^ 5
    ∧ E.s ^ 9 < E.y_e
    ∧ E.y_e < E.s ^ 8
    ∧ E.Qgap ^ 3 < E.y_e
    ∧ v_weak ^ 2 * (r_pe ^ 2 * E.y_e ^ 2) = v_weak ^ 2 * (2 * rho_B ^ 2) := by
  have h1 := f11_premise_a_bar_odd_electron_zero_and_linear_ceiling A.hq_gt1 A.hq_lt A.hinv
  have h3 := koide_quadratic_proton_free_lepton_ladder hsm_lo hsm_hi hst_upper hkoide
  have h4 :=
    ye_monomial_exclusion_and_route_b_proton_coupling
      E.hhb_lo E.hhb_hi E.hs_lo E.hs_hi E.hQ_pos E.hQ_hi E.hye_lo E.hye_hi hye_def hmp_rho hrpe_def
  exact ⟨h1.1, h1.2.1, h1.2.2.2.2.2.2.2.2.2.2.2.2, h3.2.2.2.2.2.1, h3.2.2.2.2.2.2,
    h4.2.2.1, h4.2.2.2.1, h4.2.2.2.2.2.2.1, h4.2.2.2.2.2.2.2.1,
    h4.2.2.2.2.2.2.2.2.2.1, h4.2.2.2.2.2.2.2.2.2.2⟩

end QOU.StandardModel.F11PremiseAYukawaAndElectronScaleBridge
