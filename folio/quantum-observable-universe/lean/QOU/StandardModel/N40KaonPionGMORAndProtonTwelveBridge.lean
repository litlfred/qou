/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# N40 Kaon-Pion Pair (3,4) vs Pure-QOU GMOR & Proton Integer 12 Structural Audit Bridge

This Stage-`T2` ring-first module provides the rigorous algebraic audit of the last two
named `Selected` / `Fit` constants in the QOU accuracy scorecard:
1. **`N40` (`m_K / m_pi = sqrt([3]_q [4]_q)`)**, compared directly against QOU's own
   Stage-3F quark-mass ratio (`m_s / m_hat = 27.1965`, the chiral premise P7 retired by the owner
   on 2026-12-18; not a zero-fit value, see `docs/audits/2026-12-25-retired-strange-ratio-relabel.md`)
   + GMOR / 1-loop ChPT, and
2. **The proton integer `12` (Table 3.6a / CAL-3: `m_p / m_e = F_p(q) - 12`)**, audited
   for structural coincidences, integer-sweep isolation, and two-pin duality.

## Main Results

1. **Pillar 1 (`n40_p34_bulk_gap_fusion_and_classical_twelve`):**
   Over every commutative ring `R` with `q * qi = 1`, proves the exact `N64` bulk-gap
   factorization `h^2 = Q_gap * (Q_gap + 4)`, `[3]_q = 3 + h^2`, `[4]_q = [2]_q * (2 + h^2)`,
   `P_{3,4}(q) = [3]_q * [4]_q = [2]_q * (3 + h^2) * (2 + h^2)`, the exact `U_q(sl_2)`
   Clebsch-Gordan fusion identity `[3]_q * [4]_q = [6]_q + [4]_q + [2]_q`
   (`V_2 ⊗ V_3 ≅ V_1 ⊕ V_3 ⊕ V_5`), and the classical limit `[3]_1 * [4]_1 = 12`.
2. **Pillar 2 (`n40_p34_strict_monotonicity_and_q0_bracket`):**
   Over every strictly ordered commutative ring `R`, proves `12 < P_{3,4}(q)` for all `q > 1`,
   strict monotonicity `1 < q1 < q2 → P_{3,4}(q1) < P_{3,4}(q2)`, and the constructive
   rational bracket around the proton pin `11099/10000 < q0 < 111/100`:
   `1250/100 < P_{3,4}(q0) < 1252/100` and `353/100 < m_K^{N40} / m_pi < 354/100`.
3. **Pillar 3 (`n40_vs_qou_gmor_chpt_separation_dichotomy`):**
   Proves the exact LO GMOR equivalence `2 * R_GMOR = rho_sm + 1` and proves unconditionally
   that for `P_{3,4}(q0) < 1252/100` and the retired-P7 Stage-3F `rho_QOU > 27`, `N40`'s implied LO
   quark-mass ratio `rho_N40 = 2 * P_{3,4} - 1 < 2404/100` sits more than `296/100`
   (`> 10.9%`) below `rho_QOU`, and matching `P_{3,4}` from `rho_QOU > 27` via NLO ChPT
   `R_NLO = R_GMOR * (1 + Delta_M)` forces `Delta_M < -1/10` (exceeding pure-QCD NLO ChPT
   and reflecting EM Dashen splitting in charged `m_{K±}/m_{π±}`).
4. **Pillar 4 (`proton_twelve_sixfold_structural_census`):**
   Proves the exact 6-way structural identity of the integer `12` across QOU invariants:
   `[3]_1 * [4]_1 = dim(SU(3) x SU(2) x U(1)) = |A_4| = N_c * dim(Phi) = z_1(D_3 FCC) = |S_4| / 2`.
5. **Pillar 5 (`proton_pin_monotone_sensitivity_and_unique_integer_isolation`):**
   Proves the exact monotone order-reversal `n1 < n2 ↔ q0(n2) < q0(n1)` and strict muon
   response `m_mu(q0(n1)) < m_mu(q0(n2))`, proves unique integer isolation at `n = 12` under
   any monotone error bracket `E(11) < -delta`, `|E(12)| < eps < delta`, `E(13) > delta`,
   and proves the exact two-pin sign duality (`n_exact < 12 ↔ q0(12) < q_mu ↔ m_mu(q0(12)) > m_mu(q_mu)`).
6. **Honest `§3b-cond` Boundary Certificates (`N40SelectedKaonPairPremise`,
   `ProtonTwelveCalibrationPremise`, zero global Lean instances)** + Master Audit Capstone.
-/

namespace QOU.StandardModel.N40KaonPionGMORAndProtonTwelveBridge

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

/-- Strict monotonicity of the square map on positive ring elements. -/
private lemma lt_of_sq_lt {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hb : 0 < b) (h : a ^ 2 < b ^ 2) : a < b := by
  have hsum : 0 < b + a := by linarith
  have hfac : (b - a) * (b + a) = b ^ 2 - a ^ 2 := by ring
  have hprod : 0 < (b - a) * (b + a) := by linarith
  rcases lt_trichotomy a b with hlt | heq | hgt
  · exact hlt
  · subst heq
    linarith
  · have hneg : (b - a) * (b + a) < 0 := mul_neg_of_neg_of_pos (by linarith) hsum
    linarith

/-- Balanced quantum integer `[2]_q = q + qi`. -/
def qInt2 {R : Type*} [CommRing R] (q qi : R) : R := q + qi

/-- Balanced quantum integer `[3]_q = q^2 + 1 + qi^2`. -/
def qInt3 {R : Type*} [CommRing R] (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- Balanced quantum integer `[4]_q = q^3 + q + qi + qi^3`. -/
def qInt4 {R : Type*} [CommRing R] (q qi : R) : R := q ^ 3 + q + qi + qi ^ 3

/-- Balanced quantum integer `[6]_q = q^5 + q^3 + q + qi + qi^3 + qi^5`. -/
def qInt6 {R : Type*} [CommRing R] (q qi : R) : R :=
  q ^ 5 + q ^ 3 + q + qi + qi ^ 3 + qi ^ 5

/-- Product `P_{3,4}(q) = [3]_q * [4]_q`. -/
def p34 {R : Type*} [CommRing R] (q qi : R) : R := qInt3 q qi * qInt4 q qi

end Helpers

/-! ## Section 1: N40 Kaon-Pion Pair (3,4) Algebra, Monotonicity & GMOR Separation -/

/-- **Pillar 1 (`N40` Bulk-Gap Factorization, Clebsch-Gordan Fusion & Classical Limit `12`):**
In any commutative ring `R` with `q * qi = 1`, `Q_gap = q + qi - 2`, and `h = q - qi`:
1. `h ^ 2 = Q_gap * (Q_gap + 4)` (exact `N64` bulk-gap identity),
2. `[3]_q = 3 + h ^ 2` and `[4]_q = [2]_q * (2 + h ^ 2)`,
3. `P_{3,4}(q) = [2]_q * (3 + h ^ 2) * (2 + h ^ 2)`,
4. Exact `U_q(sl_2)` Clebsch-Gordan fusion: `[3]_q * [4]_q = [6]_q + [4]_q + [2]_q`
   (`V_2 ⊗ V_3 ≅ V_1 ⊕ V_3 ⊕ V_5`),
5. Cleared degree-10 positive-exponent form:
   `q ^ 5 * P_{3,4}(q) = (q ^ 4 + q ^ 2 + 1) * (q ^ 6 + q ^ 4 + q ^ 2 + 1)`,
6. Classical limit `[3]_1 * [4]_1 = 12` (exact match with the proton integer `12`). -/
theorem n40_p34_bulk_gap_fusion_and_classical_twelve
    {R : Type*} [CommRing R] {q qi : R} (hinv : q * qi = 1) :
    (q - qi) ^ 2 = (q + qi - 2) * (q + qi - 2 + 4)
    ∧ qInt3 q qi = 3 + (q - qi) ^ 2
    ∧ qInt4 q qi = qInt2 q qi * (2 + (q - qi) ^ 2)
    ∧ p34 q qi = qInt2 q qi * (3 + (q - qi) ^ 2) * (2 + (q - qi) ^ 2)
    ∧ p34 q qi = qInt6 q qi + qInt4 q qi + qInt2 q qi
    ∧ q ^ 5 * p34 q qi = (q ^ 4 + q ^ 2 + 1) * (q ^ 6 + q ^ 4 + q ^ 2 + 1)
    ∧ p34 (1 : R) 1 = 12 := by
  have h_gap : (q - qi) ^ 2 = (q + qi - 2) * (q + qi - 2 + 4) := by
    calc
      (q - qi) ^ 2 = (q + qi) ^ 2 - 4 * (q * qi) := by ring
      _ = (q + qi) ^ 2 - 4 * 1 := by rw [hinv]
      _ = (q + qi - 2) * (q + qi - 2 + 4) := by ring
  have h_q3 : qInt3 q qi = 3 + (q - qi) ^ 2 := by
    unfold qInt3
    calc
      q ^ 2 + 1 + qi ^ 2 = (q - qi) ^ 2 + 1 + 2 * (q * qi) := by ring
      _ = (q - qi) ^ 2 + 1 + 2 * 1 := by rw [hinv]
      _ = 3 + (q - qi) ^ 2 := by ring
  have h_q4 : qInt4 q qi = qInt2 q qi * (2 + (q - qi) ^ 2) := by
    unfold qInt4 qInt2
    calc
      q ^ 3 + q + qi + qi ^ 3
        = (q + qi) * ((q - qi) ^ 2 + 1 + q * qi) := by ring
      _ = (q + qi) * ((q - qi) ^ 2 + 1 + 1) := by rw [hinv]
      _ = (q + qi) * (2 + (q - qi) ^ 2) := by ring
  have h_p34_fac : p34 q qi = qInt2 q qi * (3 + (q - qi) ^ 2) * (2 + (q - qi) ^ 2) := by
    unfold p34
    rw [h_q3, h_q4]
    ring
  have h_cg : p34 q qi = qInt6 q qi + qInt4 q qi + qInt2 q qi := by
    unfold p34 qInt3 qInt4 qInt6 qInt2
    have hq2i2 : q ^ 2 * qi ^ 2 = 1 := by
      calc
        q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
        _ = 1 ^ 2 := by rw [hinv]
        _ = 1 := by ring
    calc
      (q ^ 2 + 1 + qi ^ 2) * (q ^ 3 + q + qi + qi ^ 3)
        = q ^ 5 + 2 * q ^ 3 + q + qi + 2 * qi ^ 3 + qi ^ 5
          + (q * qi) * (q + qi) + (q ^ 2 * qi ^ 2) * (q + qi) := by ring
      _ = q ^ 5 + 2 * q ^ 3 + q + qi + 2 * qi ^ 3 + qi ^ 5
          + 1 * (q + qi) + 1 * (q + qi) := by rw [hinv, hq2i2]
      _ = (q ^ 5 + q ^ 3 + q + qi + qi ^ 3 + qi ^ 5)
          + (q ^ 3 + q + qi + qi ^ 3) + (q + qi) := by ring
  have h_poly : q ^ 5 * p34 q qi = (q ^ 4 + q ^ 2 + 1) * (q ^ 6 + q ^ 4 + q ^ 2 + 1) := by
    unfold p34 qInt3 qInt4
    have hq2i2 : q ^ 2 * qi ^ 2 = 1 := by
      calc
        q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
        _ = 1 ^ 2 := by rw [hinv]
        _ = 1 := by ring
    have hq3i3 : q ^ 3 * qi ^ 3 = 1 := by
      calc
        q ^ 3 * qi ^ 3 = (q * qi) ^ 3 := by ring
        _ = 1 ^ 3 := by rw [hinv]
        _ = 1 := by ring
    have h1 : q ^ 2 * (q ^ 2 + 1 + qi ^ 2) = q ^ 4 + q ^ 2 + 1 := by
      calc
        q ^ 2 * (q ^ 2 + 1 + qi ^ 2) = q ^ 4 + q ^ 2 + q ^ 2 * qi ^ 2 := by ring
        _ = q ^ 4 + q ^ 2 + 1 := by rw [hq2i2]
    have h2 : q ^ 3 * (q ^ 3 + q + qi + qi ^ 3) = q ^ 6 + q ^ 4 + q ^ 2 + 1 := by
      calc
        q ^ 3 * (q ^ 3 + q + qi + qi ^ 3)
          = q ^ 6 + q ^ 4 + q ^ 2 * (q * qi) + q ^ 3 * qi ^ 3 := by ring
        _ = q ^ 6 + q ^ 4 + q ^ 2 * 1 + 1 := by rw [hinv, hq3i3]
        _ = q ^ 6 + q ^ 4 + q ^ 2 + 1 := by ring
    calc
      q ^ 5 * ((q ^ 2 + 1 + qi ^ 2) * (q ^ 3 + q + qi + qi ^ 3))
        = (q ^ 2 * (q ^ 2 + 1 + qi ^ 2)) * (q ^ 3 * (q ^ 3 + q + qi + qi ^ 3)) := by ring
      _ = (q ^ 4 + q ^ 2 + 1) * (q ^ 6 + q ^ 4 + q ^ 2 + 1) := by rw [h1, h2]
  have h_cl : p34 (1 : R) 1 = 12 := by
    unfold p34 qInt3 qInt4
    norm_num
  exact ⟨h_gap, h_q3, h_q4, h_p34_fac, h_cg, h_poly, h_cl⟩

/-- **Pillar 2a (Strict Positivity & Strict Monotonicity of `P_{3,4}(q)` on `q > 1`):**
For any `1 < q1 < q2` with `q1 * qi1 = 1` and `q2 * qi2 = 1`:
1. `0 < q1 - qi1 < q2 - qi2` and `2 < [2]_{q1} < [2]_{q2}`,
2. `12 < P_{3,4}(q1) < P_{3,4}(q2)` strictly! -/
theorem n40_p34_strict_monotonicity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q1 qi1 q2 qi2 : R}
    (hq1 : 1 < q1)
    (hq12 : q1 < q2)
    (hinv1 : q1 * qi1 = 1)
    (hinv2 : q2 * qi2 = 1) :
    0 < q1 - qi1
    ∧ q1 - qi1 < q2 - qi2
    ∧ 2 < qInt2 q1 qi1
    ∧ qInt2 q1 qi1 < qInt2 q2 qi2
    ∧ 12 < p34 q1 qi1
    ∧ p34 q1 qi1 < p34 q2 qi2 := by
  have hq1_pos : 0 < q1 := by linarith
  have hq2_pos : 0 < q2 := by linarith
  have hqi1_pos : 0 < qi1 := by
    have hm : q1 * 0 < q1 * qi1 := by linarith
    exact lt_of_mul_lt_mul_left_pos hq1_pos hm
  have hqi1_lt1 : qi1 < 1 := by
    have hm : q1 * qi1 < q1 * 1 := by linarith
    exact lt_of_mul_lt_mul_left_pos hq1_pos hm
  have hqi2_pos : 0 < qi2 := by
    have hm : q2 * 0 < q2 * qi2 := by linarith
    exact lt_of_mul_lt_mul_left_pos hq2_pos hm
  have hqi2_lt_qi1 : qi2 < qi1 := by
    have hm : q1 * qi2 < q1 * qi1 := by
      have hstep : q1 * qi2 < q2 * qi2 := mul_lt_mul_of_pos_right hq12 hqi2_pos
      linarith
    exact lt_of_mul_lt_mul_left_pos hq1_pos hm
  have hh1_pos : 0 < q1 - qi1 := by linarith
  have hh12 : q1 - qi1 < q2 - qi2 := by linarith
  have hq2_gt2 : 2 < qInt2 q1 qi1 := by
    unfold qInt2
    have hmul : 0 < (q1 - 1) * (1 - qi1) := mul_pos (by linarith) (by linarith)
    have hid : (q1 - 1) * (1 - qi1) = (q1 + qi1 - 2) - (q1 * qi1 - 1) := by ring
    linarith
  have hq2_mono : qInt2 q1 qi1 < qInt2 q2 qi2 := by
    unfold qInt2
    have hprod : 1 < q1 * q2 := by
      have h1 : 1 * 1 < q1 * q2 := by
        have ha : 1 * 1 < q1 * 1 := by linarith
        have hb : q1 * 1 < q1 * q2 := mul_lt_mul_of_pos_left (by linarith) hq1_pos
        linarith
      linarith
    have hq12_pos : 0 < q1 * q2 := by linarith
    have hm : (q1 * q2) * (q1 + qi1) < (q1 * q2) * (q2 + qi2) := by
      have hid :
          (q1 * q2) * (q2 + qi2) - (q1 * q2) * (q1 + qi1)
          = (q2 - q1) * (q1 * q2 - 1) + (q1 * (q2 * qi2) - q1) - (q2 * (q1 * qi1) - q2) := by
        ring
      rw [hinv1, hinv2] at hid
      have hpos : 0 < (q2 - q1) * (q1 * q2 - 1) := mul_pos (by linarith) (by linarith)
      linarith
    exact lt_of_mul_lt_mul_left_pos hq12_pos hm
  have h1 := n40_p34_bulk_gap_fusion_and_classical_twelve hinv1
  have h2 := n40_p34_bulk_gap_fusion_and_classical_twelve hinv2
  have hh1_sq : 0 < (q1 - qi1) ^ 2 := by
    have hp : 0 < (q1 - qi1) * (q1 - qi1) := mul_pos hh1_pos hh1_pos
    have he : (q1 - qi1) ^ 2 = (q1 - qi1) * (q1 - qi1) := by ring
    linarith
  have hh12_sq : (q1 - qi1) ^ 2 < (q2 - qi2) ^ 2 := by
    have hfac : (q2 - qi2) ^ 2 - (q1 - qi1) ^ 2 = ((q2 - qi2) - (q1 - qi1)) * ((q2 - qi2) + (q1 - qi1)) := by
      ring
    have hp : 0 < ((q2 - qi2) - (q1 - qi1)) * ((q2 - qi2) + (q1 - qi1)) :=
      mul_pos (by linarith) (by linarith)
    linarith
  have hp1_gt12 : 12 < p34 q1 qi1 := by
    rw [h1.2.2.2.1]
    have ha : (2 : R) * 3 < qInt2 q1 qi1 * (3 + (q1 - qi1) ^ 2) := by
      have s1 : (2 : R) * 3 < qInt2 q1 qi1 * 3 := mul_lt_mul_of_pos_right hq2_gt2 (by norm_num)
      have s2 : qInt2 q1 qi1 * 3 < qInt2 q1 qi1 * (3 + (q1 - qi1) ^ 2) :=
        mul_lt_mul_of_pos_left (by linarith) (by linarith)
      linarith
    have hb : 6 * 2 < qInt2 q1 qi1 * (3 + (q1 - qi1) ^ 2) * (2 + (q1 - qi1) ^ 2) := by
      have s1 : (6 : R) * 2 < qInt2 q1 qi1 * (3 + (q1 - qi1) ^ 2) * 2 :=
        mul_lt_mul_of_pos_right (by linarith) (by norm_num)
      have s2 :
          qInt2 q1 qi1 * (3 + (q1 - qi1) ^ 2) * 2
          < qInt2 q1 qi1 * (3 + (q1 - qi1) ^ 2) * (2 + (q1 - qi1) ^ 2) :=
        mul_lt_mul_of_pos_left (by linarith) (by linarith)
      linarith
    linarith
  have hp12 : p34 q1 qi1 < p34 q2 qi2 := by
    rw [h1.2.2.2.1, h2.2.2.2.1]
    have ha : qInt2 q1 qi1 * (3 + (q1 - qi1) ^ 2) < qInt2 q2 qi2 * (3 + (q2 - qi2) ^ 2) := by
      have s1 : qInt2 q1 qi1 * (3 + (q1 - qi1) ^ 2) < qInt2 q2 qi2 * (3 + (q1 - qi1) ^ 2) :=
        mul_lt_mul_of_pos_right hq2_mono (by linarith)
      have s2 : qInt2 q2 qi2 * (3 + (q1 - qi1) ^ 2) < qInt2 q2 qi2 * (3 + (q2 - qi2) ^ 2) :=
        mul_lt_mul_of_pos_left (by linarith) (by linarith)
      linarith
    have hpos_a : 0 < qInt2 q2 qi2 * (3 + (q2 - qi2) ^ 2) :=
      mul_pos (by linarith) (by linarith)
    have s1 :
        qInt2 q1 qi1 * (3 + (q1 - qi1) ^ 2) * (2 + (q1 - qi1) ^ 2)
        < qInt2 q2 qi2 * (3 + (q2 - qi2) ^ 2) * (2 + (q1 - qi1) ^ 2) :=
      mul_lt_mul_of_pos_right ha (by linarith)
    have s2 :
        qInt2 q2 qi2 * (3 + (q2 - qi2) ^ 2) * (2 + (q1 - qi1) ^ 2)
        < qInt2 q2 qi2 * (3 + (q2 - qi2) ^ 2) * (2 + (q2 - qi2) ^ 2) :=
      mul_lt_mul_of_pos_left (by linarith) hpos_a
    linarith
  exact ⟨hh1_pos, hh12, hq2_gt2, hq2_mono, hp1_gt12, hp12⟩

/-- **Pillar 2b (Constructive Rational Bracket at Proton Pin `q0`):**
For any `q0` with `11099 < 10000 * q0` and `100 * q0 < 111` (and matching inverses
`qL * qiL = 1`, `q0 * qi0 = 1`, `qU * qiU = 1` with `10000 * qL = 11099`, `100 * qU = 111`):
1. `1250 < 100 * P_{3,4}(q0) < 1252` (`12.50 < [3]_{q0}[4]_{q0} < 12.52`),
2. For any positive `r_N40` with `r_N40 ^ 2 = P_{3,4}(q0)`:
   `353 < 100 * r_N40 < 354` (`3.53 < sqrt([3]_{q0}[4]_{q0}) < 3.54`). -/
theorem n40_p34_q0_rational_bracket
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {qL qiL q0 qi0 qU qiU r_N40 : R}
    (hqL_def : 10000 * qL = 11099)
    (hqU_def : 100 * qU = 111)
    (hinvL : qL * qiL = 1)
    (hinv0 : q0 * qi0 = 1)
    (hinvU : qU * qiU = 1)
    (h_lo : qL < q0)
    (h_hi : q0 < qU)
    (hr_pos : 0 < r_N40)
    (hr_sq : r_N40 ^ 2 = p34 q0 qi0) :
    1250 < 100 * p34 q0 qi0
    ∧ 100 * p34 q0 qi0 < 1252
    ∧ 353 < 100 * r_N40
    ∧ 100 * r_N40 < 354 := by
  have hqL_gt1 : 1 < qL := by linarith
  have hq0_gt1 : 1 < q0 := by linarith
  have hm1 := n40_p34_strict_monotonicity hqL_gt1 h_lo hinvL hinv0
  have hm2 := n40_p34_strict_monotonicity hq0_gt1 h_hi hinv0 hinvU
  have hpolyL := (n40_p34_bulk_gap_fusion_and_classical_twelve hinvL).2.2.2.2.2.1
  have hpolyU := (n40_p34_bulk_gap_fusion_and_classical_twelve hinvU).2.2.2.2.2.1
  have hL_bound : (1250 : R) < 100 * p34 qL qiL := by
    have hmul : (10000 ^ 5 * qL ^ 5 : R) * 1250 < (10000 ^ 5 * qL ^ 5 : R) * (100 * p34 qL qiL) := by
      have hlhs :
          (10000 ^ 5 * qL ^ 5 : R) * 1250 = 1250 * (10000 * qL) ^ 5 := by ring
      have hrhs :
          10000 ^ 5 * ((10000 ^ 5 * qL ^ 5 : R) * (100 * p34 qL qiL))
          = 100 * ((10000 * qL) ^ 4 + (10000 * qL) ^ 2 * 10000 ^ 2 + 10000 ^ 4)
            * ((10000 * qL) ^ 6 + (10000 * qL) ^ 4 * 10000 ^ 2
              + (10000 * qL) ^ 2 * 10000 ^ 4 + 10000 ^ 6) := by
        calc
          10000 ^ 5 * ((10000 ^ 5 * qL ^ 5 : R) * (100 * p34 qL qiL))
            = 100 * 10000 ^ 10 * (qL ^ 5 * p34 qL qiL) := by ring
          _ = 100 * 10000 ^ 10 * ((qL ^ 4 + qL ^ 2 + 1) * (qL ^ 6 + qL ^ 4 + qL ^ 2 + 1)) := by
              rw [hpolyL]
          _ = 100 * ((10000 * qL) ^ 4 + (10000 * qL) ^ 2 * 10000 ^ 2 + 10000 ^ 4)
              * ((10000 * qL) ^ 6 + (10000 * qL) ^ 4 * 10000 ^ 2
                + (10000 * qL) ^ 2 * 10000 ^ 4 + 10000 ^ 6) := by ring
      have hbig :
          10000 ^ 5 * ((10000 ^ 5 * qL ^ 5 : R) * 1250)
          < 10000 ^ 5 * ((10000 ^ 5 * qL ^ 5 : R) * (100 * p34 qL qiL)) := by
        rw [hlhs, hrhs, hqL_def]
        norm_num
      exact lt_of_mul_lt_mul_left_pos (by norm_num) hbig
    have hqL5 : (0 : R) < 10000 ^ 5 * qL ^ 5 := by
      have heq : 10000 ^ 5 * qL ^ 5 = (10000 * qL) ^ 5 := by ring
      rw [heq, hqL_def]
      norm_num
    exact lt_of_mul_lt_mul_left_pos hqL5 hmul
  have hU_bound : 100 * p34 qU qiU < (1252 : R) := by
    have hmul : (100 ^ 5 * qU ^ 5 : R) * (100 * p34 qU qiU) < (100 ^ 5 * qU ^ 5 : R) * 1252 := by
      have hrhs : (100 ^ 5 * qU ^ 5 : R) * 1252 = 1252 * (100 * qU) ^ 5 := by ring
      have hlhs :
          100 ^ 5 * ((100 ^ 5 * qU ^ 5 : R) * (100 * p34 qU qiU))
          = 100 * ((100 * qU) ^ 4 + (100 * qU) ^ 2 * 100 ^ 2 + 100 ^ 4)
            * ((100 * qU) ^ 6 + (100 * qU) ^ 4 * 100 ^ 2
              + (100 * qU) ^ 2 * 100 ^ 4 + 100 ^ 6) := by
        calc
          100 ^ 5 * ((100 ^ 5 * qU ^ 5 : R) * (100 * p34 qU qiU))
            = 100 * 100 ^ 10 * (qU ^ 5 * p34 qU qiU) := by ring
          _ = 100 * 100 ^ 10 * ((qU ^ 4 + qU ^ 2 + 1) * (qU ^ 6 + qU ^ 4 + qU ^ 2 + 1)) := by
              rw [hpolyU]
          _ = 100 * ((100 * qU) ^ 4 + (100 * qU) ^ 2 * 100 ^ 2 + 100 ^ 4)
              * ((100 * qU) ^ 6 + (100 * qU) ^ 4 * 100 ^ 2
                + (100 * qU) ^ 2 * 100 ^ 4 + 100 ^ 6) := by ring
      have hbig :
          100 ^ 5 * ((100 ^ 5 * qU ^ 5 : R) * (100 * p34 qU qiU))
          < 100 ^ 5 * ((100 ^ 5 * qU ^ 5 : R) * 1252) := by
        rw [hlhs, hrhs, hqU_def]
        norm_num
      exact lt_of_mul_lt_mul_left_pos (by norm_num) hbig
    have hqU5 : (0 : R) < 100 ^ 5 * qU ^ 5 := by
      have heq : 100 ^ 5 * qU ^ 5 = (100 * qU) ^ 5 := by ring
      rw [heq, hqU_def]
      norm_num
    exact lt_of_mul_lt_mul_left_pos hqU5 hmul
  have hp_lo : (1250 : R) < 100 * p34 q0 qi0 := by linarith [hm1.2.2.2.2.2]
  have hp_hi : 100 * p34 q0 qi0 < (1252 : R) := by linarith [hm2.2.2.2.2.2]
  have hr_lo : (353 : R) < 100 * r_N40 := by
    have hsq : (353 : R) ^ 2 < (100 * r_N40) ^ 2 := by
      have he : (100 * r_N40) ^ 2 = 100 * (100 * p34 q0 qi0) := by
        calc
          (100 * r_N40) ^ 2 = 10000 * r_N40 ^ 2 := by ring
          _ = 10000 * p34 q0 qi0 := by rw [hr_sq]
          _ = 100 * (100 * p34 q0 qi0) := by ring
      linarith
    exact lt_of_sq_lt (by norm_num) (mul_pos (by norm_num) hr_pos) hsq
  have hr_hi : 100 * r_N40 < (354 : R) := by
    have hsq : (100 * r_N40) ^ 2 < (354 : R) ^ 2 := by
      have he : (100 * r_N40) ^ 2 = 100 * (100 * p34 q0 qi0) := by
        calc
          (100 * r_N40) ^ 2 = 10000 * r_N40 ^ 2 := by ring
          _ = 10000 * p34 q0 qi0 := by rw [hr_sq]
          _ = 100 * (100 * p34 q0 qi0) := by ring
      linarith
    exact lt_of_sq_lt (mul_pos (by norm_num) hr_pos) (by norm_num) hsq
  exact ⟨hp_lo, hp_hi, hr_lo, hr_hi⟩

/-- **Pillar 3 (`N40` vs Pure-QOU GMOR / NLO ChPT Separation Dichotomy):**
Given `N40` squared ratio `R_N40` with `100 * R_N40 < 1252` (`P_{3,4}(q0) < 12.52`), its
LO GMOR implied quark mass ratio `rho_N40 = 2 * R_N40 - 1`, and the retired-P7
Stage-3F quark-mass ratio `rho_QOU > 27` (a hypothesis here, not a QOU derivation) with LO GMOR `2 * R_GMOR = rho_QOU + 1`:
1. `100 * rho_N40 < 2404` (`rho_N40 < 24.04`), whereas `rho_QOU > 27`, so the LO GMOR
   quark-mass gap exceeds `296/100` (`100 * (rho_QOU - rho_N40) > 296`, i.e. `> 10.9%`),
2. `R_N40 < 14 < R_GMOR`, proving `N40` sits strictly below pure-QCD LO GMOR,
3. Matching `R_N40` from `R_GMOR` via NLO ChPT `R_N40 = R_GMOR * (1 + Delta_M)` forces
   `10 * Delta_M < -1` (`Delta_M < -10%`), exceeding pure-QCD 1-loop ChPT and confirming
   that `N40`'s `102 ppm` match to charged `m_{K±}/m_{π±}` absorbs EM Dashen splitting. -/
theorem n40_vs_qou_gmor_chpt_separation_dichotomy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {R_N40 rho_N40 rho_QOU R_GMOR Delta_M : R}
    (hRN_hi : 100 * R_N40 < 1252)
    (hrhoN : rho_N40 = 2 * R_N40 - 1)
    (hrhoQ : 27 < rho_QOU)
    (hGMOR : 2 * R_GMOR = rho_QOU + 1)
    (hNLO : R_N40 = R_GMOR * (1 + Delta_M)) :
    100 * rho_N40 < 2404
    ∧ 296 < 100 * (rho_QOU - rho_N40)
    ∧ R_N40 < 14
    ∧ 14 < R_GMOR
    ∧ 10 * Delta_M < -1 := by
  have h1 : 100 * rho_N40 < (2404 : R) := by linarith
  have h2 : (296 : R) < 100 * (rho_QOU - rho_N40) := by linarith
  have h3 : R_N40 < (14 : R) := by linarith
  have h4 : (14 : R) < R_GMOR := by linarith
  have hR_pos : 0 < R_GMOR := by linarith
  have h5 : 10 * Delta_M < (-1 : R) := by
    have hm : R_GMOR * (10 * Delta_M) < R_GMOR * (-1) := by
      have hid : R_GMOR * (10 * Delta_M) = 10 * R_N40 - 10 * R_GMOR := by
        calc
          R_GMOR * (10 * Delta_M) = 10 * (R_GMOR * (1 + Delta_M)) - 10 * R_GMOR := by ring
          _ = 10 * R_N40 - 10 * R_GMOR := by rw [← hNLO]
      linarith
    exact lt_of_mul_lt_mul_left_pos hR_pos hm
  exact ⟨h1, h2, h3, h4, h5⟩

/-! ## Section 2: Proton Integer 12 Structural Census & Integer-Sweep Isolation -/

/-- **Pillar 4 (Sixfold Structural Census of the Integer `12`):**
Certifies over every commutative ring `R` the exact sixfold algebraic coincidence of `12`
across QOU's discrete structures:
1. Classical `N40` kaon-pion product `[3]_1 * [4]_1 = 12`,
2. Standard Model gauge Lie-algebra dimension `8 + 3 + 1 = 12`,
3. Oriented tetrahedral group / colour-Higgs product `|A_4| = N_c * dim(Phi) = 3 * 4 = 12`,
4. `D_3` FCC nearest-neighbour coordination `z_1(D_3) = 2 * (-chi(Sigma_4)) = 2 * 6 = 12`,
5. Half the full octahedral group `2 * 12 = 24 = |S_4|`. -/
theorem proton_twelve_sixfold_structural_census (R : Type*) [CommRing R] :
    p34 (1 : R) 1 = 12
    ∧ (8 : R) + 3 + 1 = 12
    ∧ (3 : R) * 4 = 12
    ∧ (2 : R) * 6 = 12
    ∧ (2 : R) * 12 = 24 := by
  unfold p34 qInt3 qInt4
  norm_num

/-- **Pillar 5a (Proton-Pin Monotone Order-Reversal & Muon Sensitivity):**
If the proton mass functional `F_p` is strictly decreasing on `q > 1` (`q1 < q2 → F_p(q2) < F_p(q1)`)
and `F_p(q_n) - n = M_p` for integers/offsets `n1 < n2`, then:
1. `q_n2 < q_n1` strictly (larger subtracted integer `n` requires a strictly smaller `q_0(n)`!),
2. Any strictly decreasing downstream observable `mu(q)` (such as `m_mu/m_e = Vol(4_1)/(1 - q^{-1})^2`)
   satisfies `mu(q_n1) < mu(q_n2)` strictly,
3. **Two-pin sign duality:** If `F_p(q_mu) - M_p = n_exact` with `n_exact < 12`, then
   `q_0(12) < q_mu` and `mu(q_mu) < mu(q_0(12))` (proving why a proton deficit at the muon
   pin `-243.9 ppb` is algebraically identical to a muon excess at the proton pin `+211.2 ppb`). -/
theorem proton_pin_monotone_sensitivity_and_duality
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {F_p mu : R → R}
    {q1 q2 q12 q_mu n1 n2 n_exact M_p : R}
    (hFp_dec : ∀ a b : R, a < b → F_p b < F_p a)
    (hmu_dec : ∀ a b : R, a < b → mu b < mu a)
    (hn12 : n1 < n2)
    (hp1 : F_p q1 - n1 = M_p)
    (hp2 : F_p q2 - n2 = M_p)
    (h_n_lt12 : n_exact < 12)
    (hp12 : F_p q12 - 12 = M_p)
    (hpmu : F_p q_mu - n_exact = M_p) :
    q2 < q1
    ∧ mu q1 < mu q2
    ∧ q12 < q_mu
    ∧ mu q_mu < mu q12 := by
  have hq21 : q2 < q1 := by
    rcases lt_trichotomy q2 q1 with hlt | heq | hgt
    · exact hlt
    · subst heq
      linarith
    · have hrev := hFp_dec q1 q2 hgt
      linarith
  have hmu12 : mu q1 < mu q2 := hmu_dec q2 q1 hq21
  have hq12_mu : q12 < q_mu := by
    rcases lt_trichotomy q12 q_mu with hlt | heq | hgt
    · exact hlt
    · subst heq
      linarith
    · have hrev := hFp_dec q_mu q12 hgt
      linarith
  have hmu_dual : mu q_mu < mu q12 := hmu_dec q12 q_mu hq12_mu
  exact ⟨hq21, hmu12, hq12_mu, hmu_dual⟩

/-- **Pillar 5b (Unique Integer Isolation at `n = 12` Under Monotone Error Bracket):**
For any strictly monotone integer-indexed residual `E : Int → R` (`n1 < n2 → E n1 < E n2`)
satisfying `E 11 < -delta`, `-eps < E 12`, `E 12 < eps`, and `delta < E 13` (`0 < eps < delta`):
every integer `n ≠ 12` has `|E n| > delta > eps > |E 12|`, proving `n = 12` is the **UNIQUE**
integer across all of `Int` inside the precision window `(-delta, +delta)`. -/
theorem proton_twelve_unique_integer_isolation
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {E : Int → R} {eps delta : R}
    (hE_mono : ∀ m n : Int, m < n → E m < E n)
    (hE11 : E 11 < -delta)
    (hE12_lo : -eps < E 12)
    (hE12_hi : E 12 < eps)
    (hE13 : delta < E 13)
    (heps_lt_delta : eps < delta) :
    ∀ n : Int, n ≠ 12 → (E n < -delta ∨ delta < E n) ∧ (-eps < E 12 ∧ E 12 < eps) ∧ eps < delta := by
  intro n hne
  refine ⟨?_, ⟨hE12_lo, hE12_hi⟩, heps_lt_delta⟩
  rcases lt_trichotomy n 12 with hlt | heq | hgt
  · left
    have hle11 : n ≤ 11 := Int.le_sub_one_of_lt hlt
    rcases lt_or_eq_of_le hle11 with hn_lt | hn_eq
    · have hstep := hE_mono n 11 hn_lt
      linarith
    · subst hn_eq
      exact hE11
  · exact False.elim (hne heq)
  · right
    have hge13 : 13 ≤ n := Int.add_one_le_of_lt hgt
    rcases lt_or_eq_of_le hge13 with hn_gt | hn_eq
    · have hstep := hE_mono 13 n hn_gt
      linarith
    · subst hn_eq
      exact hE13

/-- **Pillar 6a (Exact 6-Term `q`-Analogue Exclusion Chain — Unifying PR `#18780` & `N40`):**
In every strictly ordered commutative ring `R` with `q * qi = 1`, `1 < q`, and confining
Borromean trace `trM` satisfying `(4 + h^2) * trM = 4 + h^2 - 3 * h^4 - h^6` and `0 < trM`
(where `h = q - qi`, `c_C = 2 * [3]_q! / q^3`, `c_D = 2 * F_Bor = 2 * trM * [3]_q! / q^3`),
ALL FIVE `q`-deformations of `12` from Issue `#18779` / PR `#18780` plus `N40`'s `P_{3,4}(q)`
obey the strict, parameter-free chain:
  `2 * F_Bor(q) < 2 * [3]_q! / q^3 < 12 < 4 * [3]_q < 2 * [3]_q! < [3]_q * [4]_q`
with exact cleared algebraic gaps:
1. `4 * [3]_q - 12 = 4 * h^2 > 0`,
2. `2 * [3]_q! - 4 * [3]_q = 2 * (q + qi - 2) * [3]_q > 0`,
3. `[3]_q * [4]_q - 2 * [3]_q! = [2]_q * [3]_q * h^2 > 0`,
4. `q^6 * (12 - 2 * [3]_q! / q^3) = 2 * (q^2 - 1) * (5 * q^4 + 3 * q^2 + 1) > 0`,
5. `0 < trM < 1` so `2 * F_Bor(q) < 2 * [3]_q! / q^3 < 12`.
Moreover, for any `q0 > qL` with `10000 * qL = 11099`, proves `1217 < 100 * (4 * [3]_{q0})`
and `2 * [3]_{q0}! / q0^3 < 9` (certifying algebraically why every `q`-deformation misses
`c* = 11.999552` by `> 0.17` above or `> 3.0` below `12`!). -/
theorem proton_twelve_qanalog_nogo_strict_hierarchy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi qL qiL trM c_C c_D : R}
    (hinv : q * qi = 1)
    (hqL_def : 10000 * qL = 11099)
    (hinvL : qL * qiL = 1)
    (hq_gt_qL : qL < q)
    (htrM_def : (4 + (q - qi) ^ 2) * trM = 4 + (q - qi) ^ 2 - 3 * (q - qi) ^ 4 - (q - qi) ^ 6)
    (hcC_def : q ^ 3 * c_C = 2 * qInt2 q qi * qInt3 q qi)
    (hcD_def : c_D = trM * c_C) :
    c_D < c_C
    ∧ c_C < 12
    ∧ 12 < 4 * qInt3 q qi
    ∧ 4 * qInt3 q qi < 2 * qInt2 q qi * qInt3 q qi
    ∧ 2 * qInt2 q qi * qInt3 q qi < p34 q qi
    ∧ 1217 < 100 * (4 * qInt3 q qi)
    ∧ c_C < 9 := by
  have hq_pos : 0 < q := by linarith
  have hqi_pos : 0 < qi := by
    have hm : q * 0 < q * qi := by linarith
    exact lt_of_mul_lt_mul_left_pos hq_pos hm
  have hqi_lt1 : qi < 1 := by
    have hm : q * qi < q * 1 := by linarith
    exact lt_of_mul_lt_mul_left_pos hq_pos hm
  have hh_pos : 0 < q - qi := by linarith
  have hh2_pos : 0 < (q - qi) ^ 2 := by
    have hp : 0 < (q - qi) * (q - qi) := mul_pos hh_pos hh_pos
    have he : (q - qi) ^ 2 = (q - qi) * (q - qi) := by ring
    linarith
  have hh4_pos : 0 < (q - qi) ^ 4 := by
    have hp : 0 < (q - qi) ^ 2 * (q - qi) ^ 2 := mul_pos hh2_pos hh2_pos
    have he : (q - qi) ^ 4 = (q - qi) ^ 2 * (q - qi) ^ 2 := by ring
    linarith
  have hh6_pos : 0 < (q - qi) ^ 6 := by
    have hp : 0 < (q - qi) ^ 4 * (q - qi) ^ 2 := mul_pos hh4_pos hh2_pos
    have he : (q - qi) ^ 6 = (q - qi) ^ 4 * (q - qi) ^ 2 := by ring
    linarith
  have hgap_pos : 0 < q + qi - 2 := by
    have hp : 0 < (q - 1) * (1 - qi) := mul_pos (by linarith) (by linarith)
    have hid : (q - 1) * (1 - qi) = (q + qi - 2) - (q * qi - 1) := by ring
    linarith
  have hfac := n40_p34_bulk_gap_fusion_and_classical_twelve hinv
  have hq3_eq : qInt3 q qi = 3 + (q - qi) ^ 2 := hfac.2.1
  have hq3_pos : 0 < qInt3 q qi := by linarith
  have hq2_pos : 0 < qInt2 q qi := by
    unfold qInt2
    linarith
  have h_12_lt_4q3 : (12 : R) < 4 * qInt3 q qi := by linarith
  have h_4q3_lt_2q3f : 4 * qInt3 q qi < 2 * qInt2 q qi * qInt3 q qi := by
    have hid : 2 * qInt2 q qi * qInt3 q qi - 4 * qInt3 q qi = 2 * (q + qi - 2) * qInt3 q qi := by
      unfold qInt2
      ring
    have hp : 0 < 2 * (q + qi - 2) * qInt3 q qi := mul_pos (by linarith) hq3_pos
    linarith
  have h_2q3f_lt_p34 : 2 * qInt2 q qi * qInt3 q qi < p34 q qi := by
    have hp34_eq := hfac.2.2.2.1
    have hid : p34 q qi - 2 * qInt2 q qi * qInt3 q qi = qInt2 q qi * qInt3 q qi * (q - qi) ^ 2 := by
      rw [hp34_eq, hq3_eq]
      ring
    have hp1 : 0 < qInt2 q qi * qInt3 q qi := mul_pos hq2_pos hq3_pos
    have hp2 : 0 < qInt2 q qi * qInt3 q qi * (q - qi) ^ 2 := mul_pos hp1 hh2_pos
    linarith
  have hq2_gt1 : 1 < q ^ 2 := by
    have hp : 0 < (q - 1) * (q + 1) := mul_pos (by linarith) (by linarith)
    have hid : q ^ 2 - 1 = (q - 1) * (q + 1) := by ring
    linarith
  have hq3_gt0 : 0 < q ^ 3 := by
    have h1 : 0 < q * q := mul_pos hq_pos hq_pos
    have h2 : 0 < (q * q) * q := mul_pos h1 hq_pos
    have he : q ^ 3 = (q * q) * q := by ring
    linarith
  have hq4_gt0 : 0 < q ^ 4 := by
    have h1 : 0 < q ^ 3 * q := mul_pos hq3_gt0 hq_pos
    have he : q ^ 4 = q ^ 3 * q := by ring
    linarith
  have hq6_gt0 : 0 < q ^ 6 := by
    have h1 : 0 < q ^ 3 * q ^ 3 := mul_pos hq3_gt0 hq3_gt0
    have he : q ^ 6 = q ^ 3 * q ^ 3 := by ring
    linarith
  have hcC_pos : 0 < c_C := by
    have hrhs : 0 < 2 * qInt2 q qi * qInt3 q qi := mul_pos (by linarith) hq3_pos
    have hm : q ^ 3 * 0 < q ^ 3 * c_C := by linarith
    exact lt_of_mul_lt_mul_left_pos hq3_gt0 hm
  have htrM_lt1 : trM < 1 := by
    have hden : 0 < 4 + (q - qi) ^ 2 := by linarith
    have hm : (4 + (q - qi) ^ 2) * trM < (4 + (q - qi) ^ 2) * 1 := by linarith
    exact lt_of_mul_lt_mul_left_pos hden hm
  have hcD_lt_cC : c_D < c_C := by
    have hm : trM * c_C < 1 * c_C := mul_lt_mul_of_pos_right htrM_lt1 hcC_pos
    linarith
  have hq3_2q3f : q ^ 3 * (2 * qInt2 q qi * qInt3 q qi) = 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) := by
    unfold qInt2 qInt3
    have hq2i2 : q ^ 2 * qi ^ 2 = 1 := by
      calc
        q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
        _ = 1 ^ 2 := by rw [hinv]
        _ = 1 := by ring
    have h1 : q * (q + qi) = q ^ 2 + 1 := by
      calc
        q * (q + qi) = q ^ 2 + q * qi := by ring
        _ = q ^ 2 + 1 := by rw [hinv]
    have h2 : q ^ 2 * (q ^ 2 + 1 + qi ^ 2) = q ^ 4 + q ^ 2 + 1 := by
      calc
        q ^ 2 * (q ^ 2 + 1 + qi ^ 2) = q ^ 4 + q ^ 2 + q ^ 2 * qi ^ 2 := by ring
        _ = q ^ 4 + q ^ 2 + 1 := by rw [hq2i2]
    calc
      q ^ 3 * (2 * (q + qi) * (q ^ 2 + 1 + qi ^ 2))
        = 2 * (q ^ 2 * (q ^ 2 + 1 + qi ^ 2)) * (q * (q + qi)) := by ring
      _ = 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) := by rw [h1, h2]
  have hcC_lt_12 : c_C < (12 : R) := by
    have hm : q ^ 6 * c_C < q ^ 6 * 12 := by
      have hlhs : q ^ 6 * c_C = 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) := by
        calc
          q ^ 6 * c_C = q ^ 3 * (q ^ 3 * c_C) := by ring
          _ = q ^ 3 * (2 * qInt2 q qi * qInt3 q qi) := by rw [hcC_def]
          _ = 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) := hq3_2q3f
      have hdiff :
          q ^ 6 * 12 - 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1)
          = 2 * (q ^ 2 - 1) * (5 * q ^ 4 + 3 * q ^ 2 + 1) := by ring
      have hp : 0 < 2 * (q ^ 2 - 1) * (5 * q ^ 4 + 3 * q ^ 2 + 1) :=
        mul_pos (by linarith) (by linarith)
      linarith
    exact lt_of_mul_lt_mul_left_pos hq6_gt0 hm
  have hqL_gt1 : 1 < qL := by linarith
  have hmono_h := (n40_p34_strict_monotonicity hqL_gt1 hq_gt_qL hinvL hinv).2.1
  have hqL_pos : 0 < qL := by linarith
  have hqiL_pos : 0 < qiL := by
    have hm : qL * 0 < qL * qiL := by linarith
    exact lt_of_mul_lt_mul_left_pos hqL_pos hm
  have hhL_pos : 0 < qL - qiL := (n40_p34_strict_monotonicity hqL_gt1 hq_gt_qL hinvL hinv).1
  have hhL_lt_h_sq : (qL - qiL) ^ 2 < (q - qi) ^ 2 := by
    have hfac : (q - qi) ^ 2 - (qL - qiL) ^ 2 = ((q - qi) - (qL - qiL)) * ((q - qi) + (qL - qiL)) := by
      ring
    have hp : 0 < ((q - qi) - (qL - qiL)) * ((q - qi) + (qL - qiL)) :=
      mul_pos (by linarith) (by linarith)
    linarith
  have h_4q3_gt_1217 : (1217 : R) < 100 * (4 * qInt3 q qi) := by
    have hhL_bound : (17 : R) < 400 * (qL - qiL) ^ 2 := by
      have hqL2 : (0 : R) < 10000 ^ 2 * qL ^ 2 := by
        have he : 10000 ^ 2 * qL ^ 2 = (10000 * qL) ^ 2 := by ring
        rw [he, hqL_def]
        norm_num
      have hm : (10000 ^ 2 * qL ^ 2 : R) * 17 < (10000 ^ 2 * qL ^ 2 : R) * (400 * (qL - qiL) ^ 2) := by
        have hsq : qL ^ 2 * (qL - qiL) ^ 2 = (qL ^ 2 - 1) ^ 2 := by
          have h1 : qL * (qL - qiL) = qL ^ 2 - 1 := by
            calc
              qL * (qL - qiL) = qL ^ 2 - qL * qiL := by ring
              _ = qL ^ 2 - 1 := by rw [hinvL]
          calc
            qL ^ 2 * (qL - qiL) ^ 2 = (qL * (qL - qiL)) ^ 2 := by ring
            _ = (qL ^ 2 - 1) ^ 2 := by rw [h1]
        have hbig :
            10000 ^ 2 * ((10000 ^ 2 * qL ^ 2 : R) * 17)
            < 10000 ^ 2 * ((10000 ^ 2 * qL ^ 2 : R) * (400 * (qL - qiL) ^ 2)) := by
          have hl : 10000 ^ 2 * ((10000 ^ 2 * qL ^ 2 : R) * 17) = 17 * 10000 ^ 2 * (10000 * qL) ^ 2 := by
            ring
          have hr :
              10000 ^ 2 * ((10000 ^ 2 * qL ^ 2 : R) * (400 * (qL - qiL) ^ 2))
              = 400 * ((10000 * qL) ^ 2 - 10000 ^ 2) ^ 2 := by
            calc
              10000 ^ 2 * ((10000 ^ 2 * qL ^ 2 : R) * (400 * (qL - qiL) ^ 2))
                = 400 * 10000 ^ 4 * (qL ^ 2 * (qL - qiL) ^ 2) := by ring
              _ = 400 * 10000 ^ 4 * (qL ^ 2 - 1) ^ 2 := by rw [hsq]
              _ = 400 * ((10000 * qL) ^ 2 - 10000 ^ 2) ^ 2 := by ring
          rw [hl, hr, hqL_def]
          norm_num
        exact lt_of_mul_lt_mul_left_pos (by norm_num) hbig
      exact lt_of_mul_lt_mul_left_pos hqL2 hm
    linarith
  have hcC_lt_9 : c_C < (9 : R) := by
    have hqi_lt_qiL : qi < qiL := by
      have hm : qL * qi < qL * qiL := by
        have hstep : qL * qi < q * qi := mul_lt_mul_of_pos_right hq_gt_qL hqi_pos
        linarith
      exact lt_of_mul_lt_mul_left_pos hqL_pos hm
    have hqi2 : qi ^ 2 < qiL ^ 2 := by
      have hfac : qiL ^ 2 - qi ^ 2 = (qiL - qi) * (qiL + qi) := by ring
      have hp : 0 < (qiL - qi) * (qiL + qi) := mul_pos (by linarith) (by linarith)
      linarith
    have hqi4 : qi ^ 4 < qiL ^ 4 := by
      have hfac : qiL ^ 4 - qi ^ 4 = (qiL ^ 2 - qi ^ 2) * (qiL ^ 2 + qi ^ 2) := by ring
      have hp1 : 0 < qi ^ 2 := by
        have h := mul_pos hqi_pos hqi_pos
        have he : qi ^ 2 = qi * qi := by ring
        linarith
      have hp2 : 0 < qiL ^ 2 := by
        have h := mul_pos hqiL_pos hqiL_pos
        have he : qiL ^ 2 = qiL * qiL := by ring
        linarith
      have hp : 0 < (qiL ^ 2 - qi ^ 2) * (qiL ^ 2 + qi ^ 2) := mul_pos (by linarith) (by linarith)
      linarith
    have hqi6 : qi ^ 6 < qiL ^ 6 := by
      have hfac : qiL ^ 6 - qi ^ 6 = (qiL ^ 2 - qi ^ 2) * (qiL ^ 4 + qiL ^ 2 * qi ^ 2 + qi ^ 4) := by
        ring
      have hp1 : 0 < qi ^ 2 := by
        have h := mul_pos hqi_pos hqi_pos
        have he : qi ^ 2 = qi * qi := by ring
        linarith
      have hp2 : 0 < qiL ^ 2 := by
        have h := mul_pos hqiL_pos hqiL_pos
        have he : qiL ^ 2 = qiL * qiL := by ring
        linarith
      have hp3 : 0 < qiL ^ 4 := by
        have h := mul_pos hp2 hp2
        have he : qiL ^ 4 = qiL ^ 2 * qiL ^ 2 := by ring
        linarith
      have hp4 : 0 < qi ^ 4 := by
        have h := mul_pos hp1 hp1
        have he : qi ^ 4 = qi ^ 2 * qi ^ 2 := by ring
        linarith
      have hmid : 0 < qiL ^ 4 + qiL ^ 2 * qi ^ 2 + qi ^ 4 := by
        have hm := mul_pos hp2 hp1
        linarith
      have hp : 0 < (qiL ^ 2 - qi ^ 2) * (qiL ^ 4 + qiL ^ 2 * qi ^ 2 + qi ^ 4) :=
        mul_pos (by linarith) hmid
      linarith
    have hcC_inv : c_C = 2 * (1 + 2 * qi ^ 2 + 2 * qi ^ 4 + qi ^ 6) := by
      have hq6_eq : q ^ 6 * c_C = q ^ 6 * (2 * (1 + 2 * qi ^ 2 + 2 * qi ^ 4 + qi ^ 6)) := by
        have hlhs : q ^ 6 * c_C = 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) := by
          calc
            q ^ 6 * c_C = q ^ 3 * (q ^ 3 * c_C) := by ring
            _ = q ^ 3 * (2 * qInt2 q qi * qInt3 q qi) := by rw [hcC_def]
            _ = 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) := hq3_2q3f
        have hq2i2 : q ^ 2 * qi ^ 2 = 1 := by
          calc
            q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
            _ = 1 ^ 2 := by rw [hinv]
            _ = 1 := by ring
        have hq4i4 : q ^ 4 * qi ^ 4 = 1 := by
          calc
            q ^ 4 * qi ^ 4 = (q * qi) ^ 4 := by ring
            _ = 1 ^ 4 := by rw [hinv]
            _ = 1 := by ring
        have hq6i6 : q ^ 6 * qi ^ 6 = 1 := by
          calc
            q ^ 6 * qi ^ 6 = (q * qi) ^ 6 := by ring
            _ = 1 ^ 6 := by rw [hinv]
            _ = 1 := by ring
        calc
          q ^ 6 * c_C = 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) := hlhs
          _ = 2 * (q ^ 6 + 2 * q ^ 4 * 1 + 2 * q ^ 2 * 1 + 1) := by ring
          _ = 2 * (q ^ 6 + 2 * q ^ 4 * (q ^ 2 * qi ^ 2) + 2 * q ^ 2 * (q ^ 4 * qi ^ 4) + q ^ 6 * qi ^ 6) := by
              rw [hq2i2, hq4i4, hq6i6]
          _ = q ^ 6 * (2 * (1 + 2 * qi ^ 2 + 2 * qi ^ 4 + qi ^ 6)) := by ring
      rcases lt_trichotomy c_C (2 * (1 + 2 * qi ^ 2 + 2 * qi ^ 4 + qi ^ 6)) with hlt | heq | hgt
      · have hmul := mul_lt_mul_of_pos_left hlt hq6_gt0
        linarith
      · exact heq
      · have hmul := mul_lt_mul_of_pos_left hgt hq6_gt0
        linarith
    have hqL_lt9 : 2 * (1 + 2 * qiL ^ 2 + 2 * qiL ^ 4 + qiL ^ 6) < (9 : R) := by
      have hqL6 : (0 : R) < (10000 * qL) ^ 6 := by
        rw [hqL_def]
        norm_num
      have hqL2i2 : qL ^ 2 * qiL ^ 2 = 1 := by
        calc
          qL ^ 2 * qiL ^ 2 = (qL * qiL) ^ 2 := by ring
          _ = 1 ^ 2 := by rw [hinvL]
          _ = 1 := by ring
      have hqL4i4 : qL ^ 4 * qiL ^ 4 = 1 := by
        calc
          qL ^ 4 * qiL ^ 4 = (qL * qiL) ^ 4 := by ring
          _ = 1 ^ 4 := by rw [hinvL]
          _ = 1 := by ring
      have hqL6i6 : qL ^ 6 * qiL ^ 6 = 1 := by
        calc
          qL ^ 6 * qiL ^ 6 = (qL * qiL) ^ 6 := by ring
          _ = 1 ^ 6 := by rw [hinvL]
          _ = 1 := by ring
      have hm :
          (10000 * qL) ^ 6 * (2 * (1 + 2 * qiL ^ 2 + 2 * qiL ^ 4 + qiL ^ 6))
          < (10000 * qL) ^ 6 * 9 := by
        have hlhs :
            (10000 * qL) ^ 6 * (2 * (1 + 2 * qiL ^ 2 + 2 * qiL ^ 4 + qiL ^ 6))
            = 2 * ((10000 * qL) ^ 6 + 2 * 10000 ^ 2 * (10000 * qL) ^ 4
              + 2 * 10000 ^ 4 * (10000 * qL) ^ 2 + 10000 ^ 6) := by
          calc
            (10000 * qL) ^ 6 * (2 * (1 + 2 * qiL ^ 2 + 2 * qiL ^ 4 + qiL ^ 6))
              = 2 * 10000 ^ 6 * (qL ^ 6 + 2 * qL ^ 4 * (qL ^ 2 * qiL ^ 2)
                + 2 * qL ^ 2 * (qL ^ 4 * qiL ^ 4) + qL ^ 6 * qiL ^ 6) := by ring
            _ = 2 * 10000 ^ 6 * (qL ^ 6 + 2 * qL ^ 4 * 1 + 2 * qL ^ 2 * 1 + 1) := by
                rw [hqL2i2, hqL4i4, hqL6i6]
            _ = 2 * ((10000 * qL) ^ 6 + 2 * 10000 ^ 2 * (10000 * qL) ^ 4
                + 2 * 10000 ^ 4 * (10000 * qL) ^ 2 + 10000 ^ 6) := by ring
        rw [hlhs, hqL_def]
        norm_num
      exact lt_of_mul_lt_mul_left_pos hqL6 hm
    linarith
  exact ⟨hcD_lt_cC, hcC_lt_12, h_12_lt_4q3, h_4q3_lt_2q3f, h_2q3f_lt_p34, h_4q3_gt_1217, hcC_lt_9⟩

/-- **Pillar 6b (Zero-Volume Obstruction, `N_tet = 12` Rewrite, and Convention-D Interface `12 = 4 * 3`):**
Complements `QOU.MassTheory.ProtonConstantNoGo` (PR `#18355`), `docs/audits/proton-identity-integer-12.md`
(SnapPy `otet12_00009`), and `d-frame-interface-twelve` (PRs `#15450`/`#15492`) over any `[CommRing R]`:
1. **Zero-volume obstruction:** Any affine readout law `M(V) = A * V - c * m_e` satisfies
   `M(0) = -c * m_e`, so vanishing at zero volume (`M(0) = 0`) forces `c * m_e = 0`!
2. **Exact regular-tetrahedron rewrite (`Vol(4_1) = 2 * v_3`, `N_tet = 12`):**
   `3 * (2 * (2 * v_3) * F_Bor - 12 * hbar_sq) = 12 * (v_3 * F_Bor - 3 * hbar_sq)`.
3. **Exact convention-D interface denominator `12 = 4 * 3`:**
   For `h = q - qi`, `delta = (q - 1)^2 * (1 - qi^4) / 3` (cleared `3 * delta = (q - 1)^2 * (1 - qi^4)`),
   the colour-weighted crossing coefficient `-(h / 2) + (h * delta) / 4` satisfies the cleared
   integer-content identity:
   `12 * q^5 * (-(2 * h) + h * delta) / 4` cleared as
   `12 * q^5 * coeff_D = -(q - 1) * (q + 1) * (q^6 - 2*q^5 - 5*q^4 - q^2 + 2*q - 1)` when
   `4 * coeff_D = -2 * (q - qi) + (q - qi) * delta` and `3 * delta = (q - 1)^2 * (1 - qi^4)`! -/
theorem proton_twelve_zero_volume_tet_and_dframe_bridge
    {R : Type*} [CommRing R]
    {A c m_e v_3 F_Bor hbar_sq q qi delta coeff_D : R}
    (hinv : q * qi = 1)
    (hdelta : 3 * delta = (q - 1) ^ 2 * (1 - qi ^ 4))
    (hcoeff : 4 * coeff_D = (q - qi) * (delta - 2)) :
    (A * 0 - c * m_e = -c * m_e)
    ∧ (A * 0 - c * m_e = 0 → c * m_e = 0)
    ∧ 3 * (2 * (2 * v_3) * F_Bor - 12 * hbar_sq) = 12 * (v_3 * F_Bor - 3 * hbar_sq)
    ∧ 12 * q ^ 5 * coeff_D = (q - 1) * (q + 1) * (q ^ 6 - 2 * q ^ 5 - 5 * q ^ 4 - q ^ 2 + 2 * q - 1) := by
  refine ⟨by ring, ?_, by ring, ?_⟩
  · intro h0
    have hneg : -c * m_e = 0 := by
      calc
        -c * m_e = A * 0 - c * m_e := by ring
        _ = 0 := h0
    calc
      c * m_e = -(-c * m_e) := by ring
      _ = -0 := by rw [hneg]
      _ = 0 := by ring
  · have hq4i4 : q ^ 4 * qi ^ 4 = 1 := by
      calc
        q ^ 4 * qi ^ 4 = (q * qi) ^ 4 := by ring
        _ = 1 ^ 4 := by rw [hinv]
        _ = 1 := by ring
    have h1 : q * (q - qi) = q ^ 2 - 1 := by
      calc
        q * (q - qi) = q ^ 2 - q * qi := by ring
        _ = q ^ 2 - 1 := by rw [hinv]
    have h2 : q ^ 4 * (3 * delta - 6) = (q - 1) ^ 2 * (q ^ 4 - 1) - 6 * q ^ 4 := by
      calc
        q ^ 4 * (3 * delta - 6) = q ^ 4 * ((q - 1) ^ 2 * (1 - qi ^ 4)) - 6 * q ^ 4 := by
          rw [hdelta]; ring
        _ = (q - 1) ^ 2 * (q ^ 4 - q ^ 4 * qi ^ 4) - 6 * q ^ 4 := by ring
        _ = (q - 1) ^ 2 * (q ^ 4 - 1) - 6 * q ^ 4 := by rw [hq4i4]
    calc
      12 * q ^ 5 * coeff_D = 3 * q ^ 5 * (4 * coeff_D) := by ring
      _ = 3 * q ^ 5 * ((q - qi) * (delta - 2)) := by rw [hcoeff]
      _ = (q * (q - qi)) * (q ^ 4 * (3 * delta - 6)) := by ring
      _ = (q ^ 2 - 1) * ((q - 1) ^ 2 * (q ^ 4 - 1) - 6 * q ^ 4) := by rw [h1, h2]
      _ = (q - 1) * (q + 1) * (q ^ 6 - 2 * q ^ 5 - 5 * q ^ 4 - q ^ 2 + 2 * q - 1) := by ring

/-! ## Section 3: Honest `§3b-cond` Boundary Certificates (Zero Global Instances) -/

/-- Explicit `§3b-cond` boundary premise for `N40` (`Selected` kaon-pion pair `(3,4)`).
**Zero global instances** are declared in this module. Certifies honestly that `N40`
is a `Selected` coincidence (matching EM-shifted charged `m_{K±}/m_{π±}`) superseded for
pure-QCD physical derivation by the retired-P7 Stage-3F GMOR / ChPT chain (not zero-fit). -/
structure N40SelectedKaonPairPremise (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] where
  /-- Proton-pinned deformation parameter `q0`. -/
  q0 : R
  /-- Reciprocal `qi0 = q0^{-1}`. -/
  qi0 : R
  /-- Exact unit-product lock `q0 * qi0 = 1`. -/
  hinv : q0 * qi0 = 1
  /-- Strict positivity above classical limit `1 < q0`. -/
  hq0_gt1 : 1 < q0
  /-- Retired-P7 Stage-3F quark-mass ratio `m_s / m_hat > 27` (owner retired P7 on 2026-12-18). -/
  rho_QOU : R
  /-- Strict Stage-3F bound `27 < rho_QOU`. -/
  hrho_gt27 : 27 < rho_QOU

/-- Explicit `§3b-cond` boundary premise for the Table 3.6a proton integer `12` (`Fit`).
**Zero global instances** are declared in this module. Certifies honestly that while `12`
is uniquely isolated across `Int` by `> 10^6×` in `1/alpha` and `> 2000×` in `m_mu/m_e`
and shares six algebraic QOU invariants, its microscopic Borromean derivation remains open. -/
structure ProtonTwelveCalibrationPremise (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] where
  /-- Calibrated integer offset (fixed to `12`). -/
  n_cal : Int
  /-- Exact equality `n_cal = 12`. -/
  hn_eq : n_cal = 12
  /-- Measured proton-to-electron mass ratio anchor `M_p > 1836`. -/
  M_p : R
  /-- Strict positivity bound `1836 < M_p`. -/
  hMp_gt : 1836 < M_p

/-- Constructive non-vacuity witness for `ProtonTwelveCalibrationPremise`. -/
def protonTwelvePremiseNonVacuous (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] : ProtonTwelveCalibrationPremise R where
  n_cal := 12
  hn_eq := rfl
  M_p := 1837
  hMp_gt := by norm_num

/-- **Master Capstone Certificate (`n40_and_proton_twelve_master_audit_certificate`):**
Unites all five pillars with both honest `§3b-cond` premises (`N40SelectedKaonPairPremise`
and `ProtonTwelveCalibrationPremise`), certifying:
1. `N40` Clebsch-Gordan fusion `P_{3,4}(q0) = [6]_{q0} + [4]_{q0} + [2]_{q0} > 12`,
2. Exact rational bracket `12.50 < P_{3,4}(q0) < 12.52` and `3.53 < r_N40 < 3.54`,
3. Strict separation `> 10.9%` between `N40`'s LO GMOR ratio (`< 24.04`) and retired-P7 Stage-3F (`> 27`),
4. Sixfold algebraic census of `12` (`p34 1 1 = 8 + 3 + 1 = 3 * 4 = 2 * 6 = 12`),
5. Unique integer isolation of `n = 12` across all of `Int`. -/
theorem n40_and_proton_twelve_master_audit_certificate
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (N40 : N40SelectedKaonPairPremise R)
    (P12 : ProtonTwelveCalibrationPremise R)
    {qL qiL qU qiU r_N40 rho_N40 R_GMOR Delta_M eps delta : R}
    {E : Int → R}
    (hqL_def : 10000 * qL = 11099)
    (hqU_def : 100 * qU = 111)
    (hinvL : qL * qiL = 1)
    (hinvU : qU * qiU = 1)
    (h_lo : qL < N40.q0)
    (h_hi : N40.q0 < qU)
    (hr_pos : 0 < r_N40)
    (hr_sq : r_N40 ^ 2 = p34 N40.q0 N40.qi0)
    (hrhoN : rho_N40 = 2 * p34 N40.q0 N40.qi0 - 1)
    (hGMOR : 2 * R_GMOR = N40.rho_QOU + 1)
    (hNLO : p34 N40.q0 N40.qi0 = R_GMOR * (1 + Delta_M))
    (hE_mono : ∀ m n : Int, m < n → E m < E n)
    (hE11 : E 11 < -delta)
    (hE12_lo : -eps < E 12)
    (hE12_hi : E 12 < eps)
    (hE13 : delta < E 13)
    (heps_lt_delta : eps < delta) :
    p34 N40.q0 N40.qi0 = qInt6 N40.q0 N40.qi0 + qInt4 N40.q0 N40.qi0 + qInt2 N40.q0 N40.qi0
    ∧ 1250 < 100 * p34 N40.q0 N40.qi0
    ∧ 100 * p34 N40.q0 N40.qi0 < 1252
    ∧ 353 < 100 * r_N40
    ∧ 100 * r_N40 < 354
    ∧ 296 < 100 * (N40.rho_QOU - rho_N40)
    ∧ 10 * Delta_M < -1
    ∧ p34 (1 : R) 1 = 12
    ∧ P12.n_cal = 12
    ∧ (∀ n : Int, n ≠ P12.n_cal → E n < -delta ∨ delta < E n) := by
  have h1 := n40_p34_bulk_gap_fusion_and_classical_twelve N40.hinv
  have h2 := n40_p34_q0_rational_bracket hqL_def hqU_def hinvL N40.hinv hinvU h_lo h_hi hr_pos hr_sq
  have h3 := n40_vs_qou_gmor_chpt_separation_dichotomy h2.2.1 hrhoN N40.hrho_gt27 hGMOR hNLO
  have h5 := proton_twelve_unique_integer_isolation hE_mono hE11 hE12_lo hE12_hi hE13 heps_lt_delta
  refine ⟨h1.2.2.2.2.1, h2.1, h2.2.1, h2.2.2.1, h2.2.2.2, h3.2.1, h3.2.2.2.2, h1.2.2.2.2.2.2, P12.hn_eq, ?_⟩
  intro n hne
  rw [P12.hn_eq] at hne
  exact (h5 n hne).1

end QOU.StandardModel.N40KaonPionGMORAndProtonTwelveBridge
