import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Weinberg 1st & 2nd Chiral Sum Rules, DGMLY Electromagnetic Pion Mass Splitting, and Dashen's m_d > m_u Theorem

Pure Stage-T2 (`[CommRing R]` / `[IsStrictOrderedRing R]`) algebraic formalisation of
Weinberg's two chiral spectral-function sum rules, the Das-Guralnik-Mathur-Low-Young (DGMLY)
electromagnetic pion mass splitting, and Dashen's theorem proving `m_d > m_u`:

1. **Weinberg 1st & 2nd Sum Rules + KSRF Triple Algebraic Lock (`m_{a_1} = sqrt(2) m_rho`):**
   From `F_rho^2 - F_{a_1}^2 = f_pi^2`, `F_rho^2 m_rho^2 = F_{a_1}^2 m_{a_1}^2`, and KSRF
   `F_rho^2 = 2 f_pi^2`, proves `F_{a_1}^2 = f_pi^2`, `m_{a_1}^2 = 2 m_rho^2`, and strict
   chiral-partner mass ordering `0 < m_rho < m_{a_1}`.
2. **General Spontaneous Chiral Symmetry Breaking Positivity (`m_{a_1} > m_rho`):**
   For ANY `0 < f_pi^2 < F_rho^2`, proves `F_{a_1}^2 > 0` and strictly `m_rho^2 < m_{a_1}^2`
   — whenever chiral symmetry breaks spontaneously (`f_pi^2 > 0`), the axial-vector partner
   `a_1` is strictly heavier than the vector meson `rho`.
3. **Cross-Wave KSRF-Weinberg-Goldberger-Treiman Chiral Scale Lock (`m_{a_1} = 4 pi f_pi = g_A M_p`):**
   Proves `m_{a_1}^2 = 2 m_rho^2 = 16 pi^2 f_pi^2 = (g_A M_p)^2` whenever `m_rho = 2 sqrt(2) pi f_pi`
   and `f_pi^{GT} = g_A M_p / (4 pi)`.
4. **Exact DGMLY UV-Divergence Cancellation & Strict Positivity (`m_{pi+} > m_{pi0}`):**
   Proves identically over any `[CommRing R]` that Weinberg's 1st & 2nd sum rules cancel BOTH
   the quadratic (`Q^4`) AND logarithmic (`Q^2`) UV divergences in `Pi_{LR}(Q^2)`:
   `f_pi^2 (Q^2 + m_rho^2)(Q^2 + m_{a_1}^2) - F_rho^2 Q^2 (Q^2 + m_{a_1}^2) + F_{a_1}^2 Q^2 (Q^2 + m_rho^2)
    = f_pi^2 m_rho^2 m_{a_1}^2`,
   yielding the UV-finite positive splitting `Delta m_pi^2 > 0`, exact KSRF collapse
   `2 pi Delta m_pi^2 = 3 alpha m_rho^2 ln 2`, and strict `m_{pi0} < m_{pi+}`.
5. **Dashen's Theorem, Strict `m_d > m_u` Proof, & Monotonicity of Dashen Violation on `R`:**
   From `m_{pi+} > m_{pi0} > 0`, `m_{K0} > m_{K+} > 0`, and `eps > 0`, proves
   `(m_{K0}^2 - m_{K+}^2)_{QCD} > 0`, hence strictly `m_u < m_d`, and proves that NLO
   Dashen violation (`eps2 > eps1 > 0`) strictly decreases `R = (m_s - m_hat)/(m_d - m_u)`.
6. **LO ChPT `pi0 - eta_8` Strong Isospin-Breaking Positivity:**
   Proves `(m_{pi+}^2 - m_{pi0}^2)_{QCD} > 0` whenever `m_{eta_8}^2 > m_{pi0}^2` and `m_d != m_u`,
   constructively reinforcing the dominant DGMLY electromagnetic splitting.

Zero `ℝ`, zero `ℂ`, zero `ℚ`, zero `[Field]`, zero `Matrix`, zero `Classical`,
completely proved, zero custom axioms.
-/

namespace QOU.StandardModel.WeinbergSumRulesAndDGMLYPionSplittingBridge

/-- Helper: cancel a strictly positive left factor from a strict product inequality. -/
private lemma lt_of_mul_lt_mul_pos_left {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {c a b : R} (hc : 0 < c) (h : c * a < c * b) : a < b := by
  by_contra hnot
  have hle : b ≤ a := le_of_not_gt hnot
  have hba : c * b ≤ c * a := mul_le_mul_of_nonneg_left hle (le_of_lt hc)
  exact not_lt_of_ge hba h

/-- Helper: cancel a strictly positive left factor from an equality. -/
private lemma eq_of_mul_eq_mul_pos_left {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {c a b : R} (hc : 0 < c) (h : c * a = c * b) : a = b := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have hm := mul_lt_mul_of_pos_left hlt hc; linarith only [hm, h]
  · have hm := mul_lt_mul_of_pos_left hgt hc; linarith only [hm, h]

/-- Helper: strict order from squares on positive elements. -/
private lemma lt_of_sq_lt_sq_of_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hb : 0 < b) (hsq : a ^ 2 < b ^ 2) : a < b := by
  have hdiff : 0 < (b - a) * (b + a) := by
    have hid : b ^ 2 - a ^ 2 = (b - a) * (b + a) := by ring
    linarith only [hsq, hid]
  have hba_pos : 0 < b + a := by linarith only [ha, hb]
  have hmul : (b + a) * 0 < (b + a) * (b - a) := by
    have hz : (b + a) * 0 = 0 := by ring
    have hc : (b + a) * (b - a) = (b - a) * (b + a) := by ring
    linarith only [hdiff, hz, hc]
  have hsub : 0 < b - a := lt_of_mul_lt_mul_pos_left hba_pos hmul
  linarith only [hsub]

/-- Theorem 1 (Weinberg 1st & 2nd Sum Rules + KSRF Triple Algebraic Lock):
Over any `[CommRing R]` with strict linear order, given `0 < f_pi_sq`, `0 < m_rho`, `0 < m_a1`,
Weinberg's 1st sum rule `F_rho_sq - F_a1_sq = f_pi_sq`, Weinberg's 2nd sum rule
`F_rho_sq * m_rho^2 = F_a1_sq * m_a1^2`, and KSRF `F_rho_sq = 2 * f_pi_sq`:
1. `F_a1_sq = f_pi_sq`.
2. `m_a1^2 = 2 * m_rho^2` (`m_{a_1} = sqrt(2) m_rho`).
3. Strict chiral-partner hierarchy: `m_rho < m_a1`. -/
theorem weinberg_sum_rules_and_ksrf_triple_lock
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (F_rho_sq F_a1_sq f_pi_sq m_rho m_a1 : R)
    (hfpi : 0 < f_pi_sq) (hmr : 0 < m_rho) (hma : 0 < m_a1)
    (hW1 : F_rho_sq - F_a1_sq = f_pi_sq)
    (hW2 : F_rho_sq * m_rho ^ 2 = F_a1_sq * m_a1 ^ 2)
    (hKSRF : F_rho_sq = 2 * f_pi_sq) :
    (F_a1_sq = f_pi_sq) ∧
    (m_a1 ^ 2 = 2 * m_rho ^ 2) ∧
    (m_rho < m_a1) := by
  have hFa1 : F_a1_sq = f_pi_sq := by linarith only [hW1, hKSRF]
  have hmul : f_pi_sq * (m_a1 ^ 2) = f_pi_sq * (2 * m_rho ^ 2) := by
    linear_combination -hW2 + m_rho ^ 2 * hKSRF - m_a1 ^ 2 * hFa1
  have hma2 : m_a1 ^ 2 = 2 * m_rho ^ 2 := eq_of_mul_eq_mul_pos_left hfpi hmul
  have hmr2_pos : 0 < m_rho ^ 2 := by
    have h := mul_pos hmr hmr
    have hid : m_rho ^ 2 = m_rho * m_rho := by ring
    linarith only [h, hid]
  have hsq_lt : m_rho ^ 2 < m_a1 ^ 2 := by linarith only [hma2, hmr2_pos]
  exact ⟨hFa1, hma2, lt_of_sq_lt_sq_of_pos hmr hma hsq_lt⟩

/-- Theorem 2 (General Spontaneous Chiral Symmetry Breaking Positivity):
For ANY `0 < f_pi_sq < F_rho_sq` and `0 < m_rho_sq`, Weinberg's 1st & 2nd sum rules
(`F_rho_sq - F_a1_sq = f_pi_sq` and `F_rho_sq * m_rho_sq = F_a1_sq * m_a1_sq`) force:
1. `0 < F_a1_sq`.
2. Cleared mass-gap identity: `F_a1_sq * (m_a1_sq - m_rho_sq) = f_pi_sq * m_rho_sq`.
3. Strict chiral-partner splitting: `m_rho_sq < m_a1_sq` (axial-vector is strictly heavier
   than vector whenever spontaneous chiral symmetry breaking `f_pi^2 > 0` occurs). -/
theorem weinberg_general_chiral_partner_splitting_positivity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (F_rho_sq F_a1_sq f_pi_sq m_rho_sq m_a1_sq : R)
    (hfpi : 0 < f_pi_sq) (hFrho : f_pi_sq < F_rho_sq) (hmr2 : 0 < m_rho_sq)
    (hW1 : F_rho_sq - F_a1_sq = f_pi_sq)
    (hW2 : F_rho_sq * m_rho_sq = F_a1_sq * m_a1_sq) :
    (0 < F_a1_sq) ∧
    (F_a1_sq * (m_a1_sq - m_rho_sq) = f_pi_sq * m_rho_sq) ∧
    (m_rho_sq < m_a1_sq) := by
  have hFa1 : 0 < F_a1_sq := by linarith only [hW1, hFrho]
  have hgap : F_a1_sq * (m_a1_sq - m_rho_sq) = f_pi_sq * m_rho_sq := by
    linear_combination -hW2 + m_rho_sq * hW1
  have hrhs : 0 < f_pi_sq * m_rho_sq := mul_pos hfpi hmr2
  have hmul : F_a1_sq * 0 < F_a1_sq * (m_a1_sq - m_rho_sq) := by
    have hz : F_a1_sq * 0 = 0 := by ring
    linarith only [hgap, hrhs, hz]
  have hsub : 0 < m_a1_sq - m_rho_sq := lt_of_mul_lt_mul_pos_left hFa1 hmul
  exact ⟨hFa1, hgap, by linarith only [hsub]⟩

/-- Theorem 3 (Cross-Wave KSRF-Weinberg-Goldberger-Treiman Chiral Scale Lock):
Over any `[CommRing R]`, combining KSRF `m_rho^2 = 8 pi^2 f_pi^2` (`m_rho = 2 sqrt(2) pi f_pi`),
Weinberg `m_{a_1}^2 = 2 m_rho^2`, and QOU Goldberger-Treiman `4 pi f_pi = g_A M_p` yields:
1. `m_{a_1}^2 = 16 pi^2 f_pi^2` (identifying `m_{a_1}` with the Manohar-Georgi chiral scale `4 pi f_pi`),
2. `m_{a_1}^2 = (g_A M_p)^2`. -/
theorem ksrf_weinberg_chiral_scale_gt_identity
    {R : Type*} [CommRing R]
    (m_rho_sq m_a1_sq pi_val f_pi g_A M_p : R)
    (hKSRF_m : m_rho_sq = 8 * pi_val ^ 2 * f_pi ^ 2)
    (hW_m : m_a1_sq = 2 * m_rho_sq)
    (hGT : 4 * pi_val * f_pi = g_A * M_p) :
    (m_a1_sq = 16 * pi_val ^ 2 * f_pi ^ 2) ∧
    (m_a1_sq = (g_A * M_p) ^ 2) := by
  have h1 : m_a1_sq = 16 * pi_val ^ 2 * f_pi ^ 2 := by
    linear_combination hW_m + 2 * hKSRF_m
  have h2 : m_a1_sq = (g_A * M_p) ^ 2 := by
    linear_combination h1 + (4 * pi_val * f_pi + g_A * M_p) * hGT
  exact ⟨h1, h2⟩

/-- Theorem 4 (Exact DGMLY UV-Divergence Cancellation, KSRF Collapse & Strict `m_{pi+} > m_{pi0}`):
Over any `[CommRing R]` with strict linear order:
1. **Exact Quadratic (`Q^4`) & Logarithmic (`Q^2`) UV-Divergence Cancellation:**
   Whenever Weinberg's 1st & 2nd sum rules hold (`F_rho_sq - F_a1_sq = f_pi_sq` and
   `F_rho_sq * m_rho_sq = F_a1_sq * m_a1_sq`), the cleared numerator of `Pi_{LR}(Q^2)`
   collapses identically to the `Q^2`-independent constant `f_pi_sq * m_rho_sq * m_a1_sq`,
   eliminating both the `Q^4` and `Q^2` UV-divergent terms identically!
2. **Strict Positivity & KSRF Collapse:**
   Given `0 < alpha`, `0 < pi_val`, `0 < m_rho_sq < m_a1_sq`, `0 < log_ratio`, and cleared
   DGMLY identity `4 * pi_val * (m_a1_sq - m_rho_sq) * dm_pi_sq = 3 * alpha * m_rho_sq * m_a1_sq * log_ratio`:
   - `0 < dm_pi_sq`,
   - At KSRF `m_a1_sq = 2 * m_rho_sq`: `2 * pi_val * dm_pi_sq = 3 * alpha * m_rho_sq * log_ratio`,
   - For positive pion masses `m_pip^2 - m_pi0^2 = dm_pi_sq`, strictly `m_pi0 < m_pip`. -/
theorem dgmly_uv_divergence_cancellation_and_positivity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Q2 F_rho_sq F_a1_sq f_pi_sq m_rho_sq m_a1_sq alpha pi_val log_ratio dm_pi_sq m_pi0 m_pip : R)
    (hW1 : F_rho_sq - F_a1_sq = f_pi_sq)
    (hW2 : F_rho_sq * m_rho_sq = F_a1_sq * m_a1_sq)
    (halpha : 0 < alpha) (hpi : 0 < pi_val)
    (hmr2 : 0 < m_rho_sq) (hsplit : m_rho_sq < m_a1_sq) (hlog : 0 < log_ratio)
    (hDGMLY : 4 * pi_val * (m_a1_sq - m_rho_sq) * dm_pi_sq = 3 * alpha * m_rho_sq * m_a1_sq * log_ratio)
    (hpi0 : 0 < m_pi0) (hpip : 0 < m_pip)
    (hm_diff : m_pip ^ 2 - m_pi0 ^ 2 = dm_pi_sq) :
    (f_pi_sq * (Q2 + m_rho_sq) * (Q2 + m_a1_sq) - F_rho_sq * Q2 * (Q2 + m_a1_sq) +
        F_a1_sq * Q2 * (Q2 + m_rho_sq) = f_pi_sq * m_rho_sq * m_a1_sq) ∧
    (0 < dm_pi_sq) ∧
    (m_a1_sq = 2 * m_rho_sq → 2 * pi_val * dm_pi_sq = 3 * alpha * m_rho_sq * log_ratio) ∧
    (m_pi0 < m_pip) := by
  have huv :
      f_pi_sq * (Q2 + m_rho_sq) * (Q2 + m_a1_sq) - F_rho_sq * Q2 * (Q2 + m_a1_sq) +
          F_a1_sq * Q2 * (Q2 + m_rho_sq) = f_pi_sq * m_rho_sq * m_a1_sq := by
    linear_combination -Q2 * (Q2 + m_rho_sq + m_a1_sq) * hW1 + Q2 * hW2
  have hma2 : 0 < m_a1_sq := lt_trans hmr2 hsplit
  have hlhs_coeff : 0 < 4 * pi_val * (m_a1_sq - m_rho_sq) :=
    mul_pos (by linarith only [hpi]) (by linarith only [hsplit])
  have hrhs_pos : 0 < 3 * alpha * m_rho_sq * m_a1_sq * log_ratio :=
    mul_pos (mul_pos (mul_pos (by linarith only [halpha]) hmr2) hma2) hlog
  have hdm_pos : 0 < dm_pi_sq := by
    have hmul : (4 * pi_val * (m_a1_sq - m_rho_sq)) * 0 <
        (4 * pi_val * (m_a1_sq - m_rho_sq)) * dm_pi_sq := by
      have hz : (4 * pi_val * (m_a1_sq - m_rho_sq)) * 0 = 0 := by ring
      linarith only [hDGMLY, hrhs_pos, hz]
    exact lt_of_mul_lt_mul_pos_left hlhs_coeff hmul
  have hksrf_collapse :
      m_a1_sq = 2 * m_rho_sq → 2 * pi_val * dm_pi_sq = 3 * alpha * m_rho_sq * log_ratio := by
    intro h2
    have hD2 : 4 * pi_val * (2 * m_rho_sq - m_rho_sq) * dm_pi_sq =
        3 * alpha * m_rho_sq * (2 * m_rho_sq) * log_ratio := by
      rw [← h2]; exact hDGMLY
    have hmul2 : (2 * m_rho_sq) * (2 * pi_val * dm_pi_sq) =
        (2 * m_rho_sq) * (3 * alpha * m_rho_sq * log_ratio) := by
      linear_combination hD2
    exact eq_of_mul_eq_mul_pos_left (by linarith only [hmr2]) hmul2
  have hsq_lt : m_pi0 ^ 2 < m_pip ^ 2 := by linarith only [hm_diff, hdm_pos]
  exact ⟨huv, hdm_pos, hksrf_collapse, lt_of_sq_lt_sq_of_pos hpi0 hpip hsq_lt⟩

/-- Theorem 5 (Dashen's Theorem, Strict `m_d > m_u` Proof, & Monotonicity of Dashen Violation on `R`):
Over any `[CommRing R]` with strict linear order, given `0 < m_pi0 < m_pip`, `0 < m_Kp < m_K0`,
`0 < eps1 < eps2`, `0 < B0`, `0 < num_R` (representing `m_K^2 - m_pi^2`), and:
- `dK2_1 = (m_K0^2 - m_Kp^2) + eps1 * (m_pip^2 - m_pi0^2)` (exact Dashen at `eps1 = 1`),
- `dK2_2 = (m_K0^2 - m_Kp^2) + eps2 * (m_pip^2 - m_pi0^2)` (NLO Dashen violation `eps2 > 1`),
- `dK2_1 = B0 * (m_d - m_u)`, `R1 * dK2_1 = num_R`, `R2 * dK2_2 = num_R`:
1. Strict positivity: `0 < dK2_1` and `m_K0^2 - m_Kp^2 < dK2_1`.
2. Strict quark-mass ordering: `m_u < m_d`.
3. Strict monotonicity under NLO Dashen violation: `dK2_1 < dK2_2` and `R2 < R1`. -/
theorem dashen_theorem_and_md_gt_mu_proof
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (m_pi0 m_pip m_Kp m_K0 eps1 eps2 dK2_1 dK2_2 B0 m_u m_d num_R R1 R2 : R)
    (hpi0 : 0 < m_pi0) (hpi_lt : m_pi0 < m_pip)
    (hKp : 0 < m_Kp) (hK_lt : m_Kp < m_K0)
    (heps1 : 0 < eps1) (heps_lt : eps1 < eps2)
    (hB0 : 0 < B0) (hnum : 0 < num_R)
    (hd1 : dK2_1 = (m_K0 ^ 2 - m_Kp ^ 2) + eps1 * (m_pip ^ 2 - m_pi0 ^ 2))
    (hd2 : dK2_2 = (m_K0 ^ 2 - m_Kp ^ 2) + eps2 * (m_pip ^ 2 - m_pi0 ^ 2))
    (hgmor : dK2_1 = B0 * (m_d - m_u))
    (hR1 : R1 * dK2_1 = num_R) (hR2 : R2 * dK2_2 = num_R) :
    (0 < dK2_1) ∧
    (m_K0 ^ 2 - m_Kp ^ 2 < dK2_1) ∧
    (m_u < m_d) ∧
    (dK2_1 < dK2_2) ∧
    (R2 < R1) := by
  have hpi_diff : 0 < m_pip ^ 2 - m_pi0 ^ 2 := by
    have h : 0 < (m_pip - m_pi0) * (m_pip + m_pi0) :=
      mul_pos (by linarith only [hpi_lt]) (by linarith only [hpi0, hpi_lt])
    have hid : m_pip ^ 2 - m_pi0 ^ 2 = (m_pip - m_pi0) * (m_pip + m_pi0) := by ring
    linarith only [h, hid]
  have hK_diff : 0 < m_K0 ^ 2 - m_Kp ^ 2 := by
    have h : 0 < (m_K0 - m_Kp) * (m_K0 + m_Kp) :=
      mul_pos (by linarith only [hK_lt]) (by linarith only [hKp, hK_lt])
    have hid : m_K0 ^ 2 - m_Kp ^ 2 = (m_K0 - m_Kp) * (m_K0 + m_Kp) := by ring
    linarith only [h, hid]
  have heps_pi : 0 < eps1 * (m_pip ^ 2 - m_pi0 ^ 2) := mul_pos heps1 hpi_diff
  have hd1_gt_obs : m_K0 ^ 2 - m_Kp ^ 2 < dK2_1 := by linarith only [hd1, heps_pi]
  have hd1_pos : 0 < dK2_1 := lt_trans hK_diff hd1_gt_obs
  have hmd_gt_mu : m_u < m_d := by
    have hmul : B0 * 0 < B0 * (m_d - m_u) := by
      have hz : B0 * 0 = 0 := by ring
      linarith only [hd1_pos, hgmor, hz]
    have hsub : 0 < m_d - m_u := lt_of_mul_lt_mul_pos_left hB0 hmul
    linarith only [hsub]
  have hd12 : dK2_1 < dK2_2 := by
    have hinc : eps1 * (m_pip ^ 2 - m_pi0 ^ 2) < eps2 * (m_pip ^ 2 - m_pi0 ^ 2) :=
      mul_lt_mul_of_pos_right heps_lt hpi_diff
    linarith only [hd1, hd2, hinc]
  have hd2_pos : 0 < dK2_2 := lt_trans hd1_pos hd12
  have hR2_pos : 0 < R2 := by
    have hmul : dK2_2 * 0 < dK2_2 * R2 := by
      have hz : dK2_2 * 0 = 0 := by ring
      have hc : dK2_2 * R2 = R2 * dK2_2 := by ring
      linarith only [hnum, hR2, hz, hc]
    exact lt_of_mul_lt_mul_pos_left hd2_pos hmul
  have hR_lt : R2 < R1 := by
    have h1 : R2 * dK2_1 < R2 * dK2_2 := mul_lt_mul_of_pos_left hd12 hR2_pos
    have hmul : dK2_1 * R2 < dK2_1 * R1 := by
      have hc1 : dK2_1 * R2 = R2 * dK2_1 := by ring
      have hc2 : dK2_1 * R1 = R1 * dK2_1 := by ring
      linarith only [h1, hR1, hR2, hc1, hc2]
    exact lt_of_mul_lt_mul_pos_left hd1_pos hmul
  exact ⟨hd1_pos, hd1_gt_obs, hmd_gt_mu, hd12, hR_lt⟩

/-- Theorem 6 (LO ChPT `pi0 - eta_8` Mixing Strong Pion-Splitting Positivity):
Over any `[CommRing R]` with strict linear order, given `m_pi0_sq < m_eta8_sq`,
`dK2_qcd != 0`, and cleared LO ChPT `pi0 - eta_8` mixing relation
`3 * (m_eta8_sq - m_pi0_sq) * dm_pi_qcd_sq = dK2_qcd^2`, the strong isospin-breaking
shift `dm_pi_qcd_sq` is strictly positive (`0 < dm_pi_qcd_sq`), constructively reinforcing
the dominant DGMLY electromagnetic pion splitting. -/
theorem lo_chpt_pi0_eta_mixing_qcd_pion_splitting_positivity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (m_pi0_sq m_eta8_sq dK2_qcd dm_pi_qcd_sq : R)
    (heta_gt : m_pi0_sq < m_eta8_sq)
    (hdK_ne : dK2_qcd ≠ 0)
    (hmix : 3 * (m_eta8_sq - m_pi0_sq) * dm_pi_qcd_sq = dK2_qcd ^ 2) :
    0 < dm_pi_qcd_sq := by
  have hdK2_pos : 0 < dK2_qcd ^ 2 := by
    have hid : dK2_qcd ^ 2 = dK2_qcd * dK2_qcd := by ring
    rcases lt_or_gt_of_ne hdK_ne with hneg | hpos
    · have h := mul_pos_of_neg_of_neg hneg hneg; linarith only [h, hid]
    · have h := mul_pos hpos hpos; linarith only [h, hid]
  have hcoeff : 0 < 3 * (m_eta8_sq - m_pi0_sq) := by linarith only [heta_gt]
  have hmul : (3 * (m_eta8_sq - m_pi0_sq)) * 0 <
      (3 * (m_eta8_sq - m_pi0_sq)) * dm_pi_qcd_sq := by
    have hz : (3 * (m_eta8_sq - m_pi0_sq)) * 0 = 0 := by ring
    linarith only [hmix, hdK2_pos, hz]
  exact lt_of_mul_lt_mul_pos_left hcoeff hmul

end QOU.StandardModel.WeinbergSumRulesAndDGMLYPionSplittingBridge
