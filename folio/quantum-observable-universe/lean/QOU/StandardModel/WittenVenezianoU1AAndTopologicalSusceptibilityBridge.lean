import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Witten-Veneziano U(1)_A Resolution, Weinberg Bound Falsification, and Topological Susceptibility Bridge

Pure Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `Real`,
zero `Complex`, zero `Rat`, zero `[Field]`, zero `Matrix`, zero `Classical`, completely
proved, zero custom axioms) algebraic formalization of the QCD `U(1)_A` axial-anomaly
sector and topological susceptibility screening:

1. **`witten_veneziano_trace_invariance_and_u1a_excess`** (Witten 1979; Veneziano 1979):
   From pseudoscalar octet GMO (`3 m_{eta_8}^2 = 4 m_K^2 - m_pi^2`), pure-quark `U(3)`
   singlet (`3 m_{eta_0,q}^2 = 2 m_K^2 + m_pi^2`), anomaly shift
   `m_{eta_0}^2 = m_{eta_0,q}^2 + M_0^2`, and two-state trace invariance
   `m_eta^2 + m_{eta'}^2 = m_{eta_8}^2 + m_{eta_0}^2`, proves that `m_pi^2` cancels
   identically from the pure-quark trace (`m_{eta_8}^2 + m_{eta_0,q}^2 = 2 m_K^2`), that
   `M_0^2 = m_eta^2 + m_{eta'}^2 - 2 m_K^2`, and that `0 < M_0^2` iff
   `2 m_K^2 < m_eta^2 + m_{eta'}^2`.

2. **`witten_veneziano_susceptibility_and_large_nc_scaling`**:
   From the Witten-Veneziano susceptibility lock `f_pi^2 M_0^2 = 2 N_f chi_YM` and the
   't Hooft large-`N_c` scaling `f_pi^2 = N_c c_f` at fixed pure-glue `chi_YM > 0`, proves
   strict positivity `0 < M_0^2`, exact planar invariance `M_0^2(N_c1) N_c1 = M_0^2(N_c2) N_c2`,
   and strict `1 / N_c` suppression `0 < M_0^2(N_c2) < M_0^2(N_c1)` for `0 < N_c1 < N_c2`.

3. **`weinberg_u1a_bound_falsification_and_u3_determinant_identity`** (Weinberg 1975):
   Proves the exact `U(3)` Witten-Veneziano factorized mass-matrix identity
   `3 (m_eta^2 - m_pi^2) (m_{eta'}^2 - m_pi^2) = 4 (m_K^2 - m_pi^2) M_0^2`.
   When `M_0^2 = 0` (no `U(1)_A` anomaly), proves exact collapse of the lighter eigenstate
   to `m_eta^2 = m_pi^2 < 3 m_pi^2` (strictly inside Weinberg's `m_eta <= sqrt(3) m_pi`
   bound) and `m_{eta'}^2 = 2 m_K^2 - m_pi^2`. Conversely, violation of Weinberg's bound
   (`3 m_pi^2 < m_eta^2 <= m_{eta'}^2` with `m_pi^2 < m_K^2`) strictly forces `0 < M_0^2`.

4. **`leutwyler_smilga_qcd_susceptibility_and_isospin_bound`** (Leutwyler & Smilga 1992):
   For full QCD with dynamical quarks `m_u, m_d, m_s > 0`, proves strict strange-quark
   screening `0 < chi_QCD^(3) < chi_QCD^(2)`, the exact AM-GM isospin upper bound
   `4 chi_QCD^(2) <= f_pi^2 m_pi^2` (strict whenever `m_u != m_d`), and exact saturation
   `4 chi_QCD^(2) = f_pi^2 m_pi^2` in the isospin limit `m_u = m_d`.

5. **`dynamical_quark_topological_screening_theorem`**:
   Eliminating `f_pi^2` identically between `f_pi^2 M_0^2 = 6 chi_YM` (`N_f = 3`) and
   `4 chi_QCD^(2) <= f_pi^2 m_pi^2`, proves the universal `f_pi`-independent bound
   `2 M_0^2 chi_QCD^(3) < 2 M_0^2 chi_QCD^(2) <= 3 m_pi^2 chi_YM`, and hence strict
   dynamical-quark screening `chi_QCD^(3) < chi_QCD^(2) <= chi_YM` whenever
   `3 m_pi^2 <= 2 M_0^2`.

6. **`massless_up_quark_complete_screening_theorem`**:
   Proves that a single massless light quark (`m_u = 0`, `m_d, m_s > 0`) completely screens
   the full-QCD topological susceptibility: `chi_QCD^(2) = 0` and `chi_QCD^(3) = 0`.
-/

namespace QOU.StandardModel.WittenVenezianoU1AAndTopologicalSusceptibilityBridge

/-- Helper: cancellation of a strictly positive left factor in an inequality over any
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`. -/
private theorem lt_of_mul_lt_mul_pos_left
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a x y : R} (ha : 0 < a) (h : a * x < a * y) : x < y := by
  by_contra hxy
  have hyx : y ≤ x := le_of_not_gt hxy
  have h1 : 0 ≤ a * (x - y) := mul_nonneg (le_of_lt ha) (sub_nonneg.mpr hyx)
  have hid : a * (x - y) = a * x - a * y := by ring
  linarith only [h, h1, hid]

/-- Helper: cancellation of a strictly positive left factor in an equality over any
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`. -/
private theorem eq_of_mul_eq_mul_pos_left
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a x y : R} (ha : 0 < a) (h : a * x = a * y) : x = y := by
  rcases lt_trichotomy x y with hlt | heq | hgt
  · have hmul : 0 < a * (y - x) := mul_pos ha (sub_pos.mpr hlt)
    have hid : a * (y - x) = a * y - a * x := by ring
    linarith only [h, hmul, hid]
  · exact heq
  · have hmul : 0 < a * (x - y) := mul_pos ha (sub_pos.mpr hgt)
    have hid : a * (x - y) = a * x - a * y := by ring
    linarith only [h, hmul, hid]

/-- Helper: no zero divisors over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`. -/
private theorem mul_eq_zero_or
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x y : R} (h : x * y = 0) : x = 0 ∨ y = 0 := by
  rcases lt_trichotomy x 0 with hxneg | hx0 | hxpos
  · right
    rcases lt_trichotomy y 0 with hyneg | hy0 | hypos
    · have hp : 0 < (-x) * (-y) := mul_pos (by linarith only [hxneg]) (by linarith only [hyneg])
      have hid : (-x) * (-y) = x * y := by ring
      linarith only [h, hp, hid]
    · exact hy0
    · have hp : 0 < (-x) * y := mul_pos (by linarith only [hxneg]) hypos
      have hid : (-x) * y = -(x * y) := by ring
      linarith only [h, hp, hid]
  · left; exact hx0
  · right
    rcases lt_trichotomy y 0 with hyneg | hy0 | hypos
    · have hp : 0 < x * (-y) := mul_pos hxpos (by linarith only [hyneg])
      have hid : x * (-y) = -(x * y) := by ring
      linarith only [h, hp, hid]
    · exact hy0
    · have hp : 0 < x * y := mul_pos hxpos hypos
      linarith only [h, hp]

/-- Theorem 1 (Witten-Veneziano `U(1)_A` Trace-Invariance Identity):
From pseudoscalar octet GMO (`3 m_{eta_8}^2 = 4 m_K^2 - m_pi^2`), pure-quark `U(3)`
singlet (`3 m_{eta_0,q}^2 = 2 m_K^2 + m_pi^2`), anomaly shift
`m_{eta_0}^2 = m_{eta_0,q}^2 + M_0^2`, and two-state trace invariance
`m_eta^2 + m_{eta'}^2 = m_{eta_8}^2 + m_{eta_0}^2`:
1. `m_{eta_8}^2 + m_{eta_0,q}^2 = 2 m_K^2` (`m_pi^2` cancels identically),
2. `M_0^2 = m_eta^2 + m_{eta'}^2 - 2 m_K^2`, and
3. `0 < M_0^2 ↔ 2 m_K^2 < m_eta^2 + m_{eta'}^2`. -/
theorem witten_veneziano_trace_invariance_and_u1a_excess
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (m_pi_sq m_K_sq m_eta8_sq m_eta0_q_sq m_eta0_sq M0_sq m_eta_sq m_etap_sq : R)
    (h8 : 3 * m_eta8_sq = 4 * m_K_sq - m_pi_sq)
    (h0q : 3 * m_eta0_q_sq = 2 * m_K_sq + m_pi_sq)
    (h0 : m_eta0_sq = m_eta0_q_sq + M0_sq)
    (htr : m_eta_sq + m_etap_sq = m_eta8_sq + m_eta0_sq) :
    (m_eta8_sq + m_eta0_q_sq = 2 * m_K_sq) ∧
    (M0_sq = m_eta_sq + m_etap_sq - 2 * m_K_sq) ∧
    (0 < M0_sq ↔ 2 * m_K_sq < m_eta_sq + m_etap_sq) := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have h3 : (0 : R) < 3 := by linarith only [h1]
  have hq3 : 3 * (m_eta8_sq + m_eta0_q_sq) = 3 * (2 * m_K_sq) := by
    linear_combination h8 + h0q
  have hq : m_eta8_sq + m_eta0_q_sq = 2 * m_K_sq := eq_of_mul_eq_mul_pos_left h3 hq3
  have hM0 : M0_sq = m_eta_sq + m_etap_sq - 2 * m_K_sq := by
    linarith only [hq, h0, htr]
  refine ⟨hq, hM0, ?_⟩
  constructor
  · intro hpos; linarith only [hM0, hpos]
  · intro hgt; linarith only [hM0, hgt]

/-- Theorem 2 (Witten-Veneziano Topological Susceptibility & Large-`N_c` `1 / N_c` Scaling):
From `f_pi^2 M_0^2 = 2 N_f chi_YM` and the 't Hooft scaling `f_pi^2(N_c) = N_c c_f` at
fixed pure-glue `chi_YM > 0`:
1. `0 < M_0^2`,
2. exact planar invariant `M_0^2(N_c1) * N_c1 = M_0^2(N_c2) * N_c2`, and
3. strict `1 / N_c` suppression `0 < M_0^2(N_c2) ∧ M_0^2(N_c2) < M_0^2(N_c1)` for
   `0 < N_c1 < N_c2`. -/
theorem witten_veneziano_susceptibility_and_large_nc_scaling
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (f_pi_sq N_f chi_YM M0_sq c_f N_c1 N_c2 M0_sq_1 M0_sq_2 : R)
    (hf : 0 < f_pi_sq) (hNf : 0 < N_f) (hchi : 0 < chi_YM)
    (hcf : 0 < c_f) (hNc1 : 0 < N_c1) (hNc12 : N_c1 < N_c2)
    (hwv : f_pi_sq * M0_sq = 2 * N_f * chi_YM)
    (h1 : (N_c1 * c_f) * M0_sq_1 = 2 * N_f * chi_YM)
    (h2 : (N_c2 * c_f) * M0_sq_2 = 2 * N_f * chi_YM) :
    (0 < M0_sq) ∧
    (M0_sq_1 * N_c1 = M0_sq_2 * N_c2) ∧
    (0 < M0_sq_2 ∧ M0_sq_2 < M0_sq_1) := by
  have hrhs : 0 < 2 * N_f * chi_YM := mul_pos (by linarith only [hNf]) hchi
  have hM0_pos : 0 < M0_sq := by
    have hz : f_pi_sq * 0 = 0 := by ring
    exact lt_of_mul_lt_mul_pos_left hf (by linarith only [hwv, hrhs, hz])
  have hNc2 : 0 < N_c2 := by linarith only [hNc1, hNc12]
  have hNc2_cf : 0 < N_c2 * c_f := mul_pos hNc2 hcf
  have hM02_pos : 0 < M0_sq_2 := by
    have hz : (N_c2 * c_f) * 0 = 0 := by ring
    exact lt_of_mul_lt_mul_pos_left hNc2_cf (by linarith only [h2, hrhs, hz])
  have hinv_cf : c_f * (M0_sq_1 * N_c1) = c_f * (M0_sq_2 * N_c2) := by
    linear_combination h1 - h2
  have hinv : M0_sq_1 * N_c1 = M0_sq_2 * N_c2 := eq_of_mul_eq_mul_pos_left hcf hinv_cf
  have hdiff : N_c1 * (M0_sq_1 - M0_sq_2) = (N_c2 - N_c1) * M0_sq_2 := by
    linear_combination hinv
  have hdiff_pos : 0 < N_c1 * (M0_sq_1 - M0_sq_2) := by
    have hp := mul_pos (sub_pos.mpr hNc12) hM02_pos
    linarith only [hdiff, hp]
  have hlt : M0_sq_2 < M0_sq_1 := by
    have hz : N_c1 * 0 = 0 := by ring
    have hsub : 0 < M0_sq_1 - M0_sq_2 :=
      lt_of_mul_lt_mul_pos_left hNc1 (by linarith only [hdiff_pos, hz])
    linarith only [hsub]
  exact ⟨hM0_pos, hinv, hM02_pos, hlt⟩

/-- Theorem 3 (Weinberg 1975 `U(1)_A` Bound Falsification & Exact `U(3)` Determinant Identity):
For the `U(3)` pseudoscalar mass-squared matrix with `U(1)_A` anomaly shift `M_0^2`:
1. Exact factorized identity:
   `3 * (m_eta^2 - m_pi^2) * (m_{eta'}^2 - m_pi^2) = 4 * (m_K^2 - m_pi^2) * M_0^2`.
2. Zero-anomaly Weinberg collapse: if `M_0^2 = 0`, `0 < m_pi^2 < m_K^2`, and
   `m_eta^2 ≤ m_{eta'}^2`, then `m_eta^2 = m_pi^2` (`< 3 m_pi^2`, inside Weinberg's bound!)
   and `m_{eta'}^2 = 2 m_K^2 - m_pi^2`.
3. Anomaly necessity: whenever `0 < m_pi^2 < m_K^2` and `3 m_pi^2 < m_eta^2 ≤ m_{eta'}^2`
   (Weinberg's `m_eta <= sqrt(3) m_pi` bound is violated), `0 < M_0^2` strictly. -/
theorem weinberg_u1a_bound_falsification_and_u3_determinant_identity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (m_pi_sq m_K_sq m_eta8_sq m_eta0_sq m80_sq_sq M0_sq m_eta_sq m_etap_sq : R)
    (h8 : 3 * m_eta8_sq = 4 * m_K_sq - m_pi_sq)
    (h0 : 3 * m_eta0_sq = 2 * m_K_sq + m_pi_sq + 3 * M0_sq)
    (h80 : 9 * m80_sq_sq = 8 * (m_K_sq - m_pi_sq) ^ 2)
    (htr : m_eta_sq + m_etap_sq = m_eta8_sq + m_eta0_sq)
    (hdet : m_eta_sq * m_etap_sq = m_eta8_sq * m_eta0_sq - m80_sq_sq) :
    (3 * (m_eta_sq - m_pi_sq) * (m_etap_sq - m_pi_sq) = 4 * (m_K_sq - m_pi_sq) * M0_sq) ∧
    ((M0_sq = 0 ∧ 0 < m_pi_sq ∧ m_pi_sq < m_K_sq ∧ m_eta_sq ≤ m_etap_sq) →
      m_eta_sq = m_pi_sq ∧ m_eta_sq < 3 * m_pi_sq ∧ m_etap_sq = 2 * m_K_sq - m_pi_sq) ∧
    ((0 < m_pi_sq ∧ m_pi_sq < m_K_sq ∧ 3 * m_pi_sq < m_eta_sq ∧ m_eta_sq ≤ m_etap_sq) →
      0 < M0_sq) := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have h3 : (0 : R) < 3 := by linarith only [h1]
  have hfac9 :
      3 * (3 * (m_eta_sq - m_pi_sq) * (m_etap_sq - m_pi_sq)) =
      3 * (4 * (m_K_sq - m_pi_sq) * M0_sq) := by
    linear_combination
      9 * hdet - 9 * m_pi_sq * htr + 3 * m_eta0_sq * h8 +
      (4 * m_K_sq - m_pi_sq) * h0 - h80 - 3 * m_pi_sq * h8 - 3 * m_pi_sq * h0
  have hfac : 3 * (m_eta_sq - m_pi_sq) * (m_etap_sq - m_pi_sq) =
      4 * (m_K_sq - m_pi_sq) * M0_sq := eq_of_mul_eq_mul_pos_left h3 hfac9
  have htr3 : 3 * (m_eta_sq + m_etap_sq) = 3 * (2 * m_K_sq + M0_sq) := by
    linear_combination 3 * htr + h8 + h0
  have htr_wv : m_eta_sq + m_etap_sq = 2 * m_K_sq + M0_sq :=
    eq_of_mul_eq_mul_pos_left h3 htr3
  refine ⟨hfac, ?_, ?_⟩
  · rintro ⟨hM0_zero, hpi_pos, hK_gt, hord⟩
    have hprod0 : (m_eta_sq - m_pi_sq) * (m_etap_sq - m_pi_sq) = 0 := by
      have h3p : 3 * ((m_eta_sq - m_pi_sq) * (m_etap_sq - m_pi_sq)) = 3 * 0 := by
        linear_combination hfac + 4 * (m_K_sq - m_pi_sq) * hM0_zero
      exact eq_of_mul_eq_mul_pos_left h3 h3p
    rcases mul_eq_zero_or hprod0 with hleft | hright
    · have heta : m_eta_sq = m_pi_sq := by linarith only [hleft]
      have hetap : m_etap_sq = 2 * m_K_sq - m_pi_sq := by
        linarith only [htr_wv, hM0_zero, heta]
      exact ⟨heta, by linarith only [heta, hpi_pos], hetap⟩
    · have hetap_pi : m_etap_sq = m_pi_sq := by linarith only [hright]
      have heta_2K : m_eta_sq = 2 * m_K_sq - m_pi_sq := by
        linarith only [htr_wv, hM0_zero, hetap_pi]
      linarith only [hord, hetap_pi, heta_2K, hK_gt]
  · rintro ⟨hpi_pos, hK_gt, hwb_viol, hord⟩
    have h1_pos : 0 < m_eta_sq - m_pi_sq := by linarith only [hpi_pos, hwb_viol]
    have h2_pos : 0 < m_etap_sq - m_pi_sq := by linarith only [hpi_pos, hwb_viol, hord]
    have hlhs_pos : 0 < 3 * (m_eta_sq - m_pi_sq) * (m_etap_sq - m_pi_sq) :=
      mul_pos (mul_pos h3 h1_pos) h2_pos
    have hcoeff_pos : 0 < 4 * (m_K_sq - m_pi_sq) := by linarith only [hK_gt]
    have hz : (4 * (m_K_sq - m_pi_sq)) * 0 = 0 := by ring
    exact lt_of_mul_lt_mul_pos_left hcoeff_pos (by linarith only [hfac, hlhs_pos, hz])

/-- Theorem 4 (Leutwyler-Smilga 1992 Full-QCD Topological Susceptibility & Isospin Bound):
For `m_u, m_d, m_s, f_pi^2, m_pi^2 > 0`:
- `N_f = 2`: `(m_u + m_d)^2 * chi2 = f_pi^2 * m_pi^2 * m_u * m_d`,
- `N_f = 3`: `(m_u + m_d) * (m_u m_d + m_d m_s + m_s m_u) * chi3 = f_pi^2 * m_pi^2 * m_u * m_d * m_s`.
Proves:
1. `0 < chi3 ∧ chi3 < chi2` (strange quark strictly screens `chi_QCD`),
2. `4 * chi2 ≤ f_pi^2 * m_pi^2` (exact AM-GM isospin upper bound),
3. `m_u ≠ m_d → 4 * chi2 < f_pi^2 * m_pi^2` (strict isospin-breaking suppression), and
4. `m_u = m_d → 4 * chi2 = f_pi^2 * m_pi^2` (exact isospin-limit saturation). -/
theorem leutwyler_smilga_qcd_susceptibility_and_isospin_bound
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (m_u m_d m_s f_pi_sq m_pi_sq chi2 chi3 : R)
    (hmu : 0 < m_u) (hmd : 0 < m_d) (hms : 0 < m_s)
    (hf : 0 < f_pi_sq) (hmpi : 0 < m_pi_sq)
    (h2 : (m_u + m_d) ^ 2 * chi2 = f_pi_sq * m_pi_sq * m_u * m_d)
    (h3 : (m_u + m_d) * (m_u * m_d + m_d * m_s + m_s * m_u) * chi3 =
          f_pi_sq * m_pi_sq * m_u * m_d * m_s) :
    (0 < chi3 ∧ chi3 < chi2) ∧
    (4 * chi2 ≤ f_pi_sq * m_pi_sq) ∧
    (m_u ≠ m_d → 4 * chi2 < f_pi_sq * m_pi_sq) ∧
    (m_u = m_d → 4 * chi2 = f_pi_sq * m_pi_sq) := by
  have hmud : 0 < m_u + m_d := by linarith only [hmu, hmd]
  have hmud2 : 0 < (m_u + m_d) ^ 2 := by
    have h := mul_pos hmud hmud
    have hid : (m_u + m_d) ^ 2 = (m_u + m_d) * (m_u + m_d) := by ring
    linarith only [h, hid]
  have hS : 0 < m_u * m_d + m_d * m_s + m_s * m_u := by
    have h1 := mul_pos hmu hmd
    have h2' := mul_pos hmd hms
    have h3' := mul_pos hms hmu
    linarith only [h1, h2', h3']
  have hden3 : 0 < (m_u + m_d) * (m_u * m_d + m_d * m_s + m_s * m_u) := mul_pos hmud hS
  have hfm : 0 < f_pi_sq * m_pi_sq := mul_pos hf hmpi
  have hnum2 : 0 < f_pi_sq * m_pi_sq * m_u * m_d := mul_pos (mul_pos hfm hmu) hmd
  have hnum3 : 0 < f_pi_sq * m_pi_sq * m_u * m_d * m_s := mul_pos hnum2 hms
  have hchi3_pos : 0 < chi3 := by
    have hz : ((m_u + m_d) * (m_u * m_d + m_d * m_s + m_s * m_u)) * 0 = 0 := by ring
    exact lt_of_mul_lt_mul_pos_left hden3 (by linarith only [h3, hnum3, hz])
  -- Exact cleared difference between chi2 and chi3:
  have hdiff32 :
      ((m_u + m_d) ^ 2 * (m_u * m_d + m_d * m_s + m_s * m_u)) * (chi2 - chi3) =
      f_pi_sq * m_pi_sq * (m_u * m_d) ^ 2 := by
    linear_combination (m_u * m_d + m_d * m_s + m_s * m_u) * h2 - (m_u + m_d) * h3
  have hden32 : 0 < (m_u + m_d) ^ 2 * (m_u * m_d + m_d * m_s + m_s * m_u) :=
    mul_pos hmud2 hS
  have hrhs32 : 0 < f_pi_sq * m_pi_sq * (m_u * m_d) ^ 2 := by
    have hmud_p := mul_pos hmu hmd
    have hsq : 0 < (m_u * m_d) ^ 2 := by
      have h := mul_pos hmud_p hmud_p
      have hid : (m_u * m_d) ^ 2 = (m_u * m_d) * (m_u * m_d) := by ring
      linarith only [h, hid]
    exact mul_pos hfm hsq
  have hchi3_lt_chi2 : chi3 < chi2 := by
    have hz : ((m_u + m_d) ^ 2 * (m_u * m_d + m_d * m_s + m_s * m_u)) * 0 = 0 := by ring
    have hsub : 0 < chi2 - chi3 :=
      lt_of_mul_lt_mul_pos_left hden32 (by linarith only [hdiff32, hrhs32, hz])
    linarith only [hsub]
  -- Exact AM-GM identity for 4 * chi2 vs f_pi^2 * m_pi^2:
  have hamgm :
      (m_u + m_d) ^ 2 * (f_pi_sq * m_pi_sq - 4 * chi2) =
      f_pi_sq * m_pi_sq * (m_u - m_d) ^ 2 := by
    linear_combination -4 * h2
  have hsq_nonneg : 0 ≤ (m_u - m_d) ^ 2 := sq_nonneg (m_u - m_d)
  have hle : 4 * chi2 ≤ f_pi_sq * m_pi_sq := by
    by_contra hgt
    have hneg : f_pi_sq * m_pi_sq - 4 * chi2 < 0 := by linarith only [hgt]
    have hlhs_neg : (m_u + m_d) ^ 2 * (f_pi_sq * m_pi_sq - 4 * chi2) < 0 := by
      have hp := mul_pos hmud2 (by linarith only [hneg] : 0 < 4 * chi2 - f_pi_sq * m_pi_sq)
      have hid : (m_u + m_d) ^ 2 * (4 * chi2 - f_pi_sq * m_pi_sq) =
          -((m_u + m_d) ^ 2 * (f_pi_sq * m_pi_sq - 4 * chi2)) := by ring
      linarith only [hp, hid]
    have hrhs_nonneg : 0 ≤ f_pi_sq * m_pi_sq * (m_u - m_d) ^ 2 :=
      mul_nonneg (le_of_lt hfm) hsq_nonneg
    linarith only [hamgm, hlhs_neg, hrhs_nonneg]
  refine ⟨⟨hchi3_pos, hchi3_lt_chi2⟩, hle, ?_, ?_⟩
  · intro hne
    have hsq_pos : 0 < (m_u - m_d) ^ 2 := by
      rcases lt_trichotomy m_u m_d with hlt | heq | hgt
      · have hp := mul_pos (sub_pos.mpr hlt) (sub_pos.mpr hlt)
        have hid : (m_u - m_d) ^ 2 = (m_d - m_u) * (m_d - m_u) := by ring
        linarith only [hp, hid]
      · exact absurd heq hne
      · have hp := mul_pos (sub_pos.mpr hgt) (sub_pos.mpr hgt)
        have hid : (m_u - m_d) ^ 2 = (m_u - m_d) * (m_u - m_d) := by ring
        linarith only [hp, hid]
    have hrhs_pos : 0 < f_pi_sq * m_pi_sq * (m_u - m_d) ^ 2 := mul_pos hfm hsq_pos
    have hz : (m_u + m_d) ^ 2 * 0 = 0 := by ring
    have hsub : 0 < f_pi_sq * m_pi_sq - 4 * chi2 :=
      lt_of_mul_lt_mul_pos_left hmud2 (by linarith only [hamgm, hrhs_pos, hz])
    linarith only [hsub]
  · intro heq
    have h0 : (m_u + m_d) ^ 2 * (f_pi_sq * m_pi_sq - 4 * chi2) = (m_u + m_d) ^ 2 * 0 := by
      linear_combination hamgm + f_pi_sq * m_pi_sq * (m_u - m_d) * heq
    have hsub := eq_of_mul_eq_mul_pos_left hmud2 h0
    linarith only [hsub]

/-- Theorem 5 (Universal `f_pi`-Free Dynamical-Quark Topological Screening Theorem):
Eliminating `f_pi^2` identically between `N_f = 3` Witten-Veneziano (`f_pi^2 M_0^2 = 6 chi_YM`),
the Leutwyler-Smilga upper bound (`4 chi2 ≤ f_pi^2 m_pi^2`), and strange-quark screening
(`chi3 < chi2`):
1. `2 * M_0^2 * chi2 ≤ 3 * m_pi^2 * chi_YM` and `2 * M_0^2 * chi3 < 3 * m_pi^2 * chi_YM`
   (parameter-free, independent of `f_pi` and `m_u / m_d`), and
2. whenever `3 * m_pi^2 ≤ 2 * M_0^2`, `chi3 < chi2 ∧ chi2 ≤ chi_YM` (strictly `chi3 < chi_YM`). -/
theorem dynamical_quark_topological_screening_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (f_pi_sq m_pi_sq M0_sq chi_YM chi2 chi3 : R)
    (hmpi : 0 < m_pi_sq) (hM0 : 0 < M0_sq) (hchi2 : 0 < chi2)
    (hwv : f_pi_sq * M0_sq = 6 * chi_YM)
    (hb2 : 4 * chi2 ≤ f_pi_sq * m_pi_sq)
    (h32 : chi3 < chi2) :
    (2 * M0_sq * chi2 ≤ 3 * m_pi_sq * chi_YM) ∧
    (2 * M0_sq * chi3 < 3 * m_pi_sq * chi_YM) ∧
    (3 * m_pi_sq ≤ 2 * M0_sq → chi3 < chi2 ∧ chi2 ≤ chi_YM ∧ chi3 < chi_YM) := by
  have hmul_le : 0 ≤ M0_sq * (f_pi_sq * m_pi_sq - 4 * chi2) :=
    mul_nonneg (le_of_lt hM0) (sub_nonneg.mpr hb2)
  have hid : M0_sq * (f_pi_sq * m_pi_sq - 4 * chi2) =
      2 * (3 * m_pi_sq * chi_YM - 2 * M0_sq * chi2) := by
    linear_combination m_pi_sq * hwv
  have hbound2 : 2 * M0_sq * chi2 ≤ 3 * m_pi_sq * chi_YM := by
    linarith only [hmul_le, hid]
  have h2M0 : 0 < 2 * M0_sq := by linarith only [hM0]
  have hstrict32 : 2 * M0_sq * chi3 < 2 * M0_sq * chi2 := by
    have hp := mul_pos h2M0 (sub_pos.mpr h32)
    have hid' : (2 * M0_sq) * (chi2 - chi3) = 2 * M0_sq * chi2 - 2 * M0_sq * chi3 := by ring
    linarith only [hp, hid']
  have hbound3 : 2 * M0_sq * chi3 < 3 * m_pi_sq * chi_YM := by
    linarith only [hstrict32, hbound2]
  refine ⟨hbound2, hbound3, ?_⟩
  intro hmass
  have h3mpi : 0 < 3 * m_pi_sq := by linarith only [hmpi]
  have hstep : 3 * m_pi_sq * chi2 ≤ 2 * M0_sq * chi2 := by
    have hnn := mul_nonneg (sub_nonneg.mpr hmass) (le_of_lt hchi2)
    have hid' : (2 * M0_sq - 3 * m_pi_sq) * chi2 =
        2 * M0_sq * chi2 - 3 * m_pi_sq * chi2 := by ring
    linarith only [hnn, hid']
  have hchi2_le_YM : chi2 ≤ chi_YM := by
    by_contra hgt
    have hlt : chi_YM < chi2 := lt_of_not_ge hgt
    have hp := mul_pos h3mpi (sub_pos.mpr hlt)
    have hid' : (3 * m_pi_sq) * (chi2 - chi_YM) =
        3 * m_pi_sq * chi2 - 3 * m_pi_sq * chi_YM := by ring
    linarith only [hp, hid', hstep, hbound2]
  exact ⟨h32, hchi2_le_YM, lt_of_lt_of_le h32 hchi2_le_YM⟩

/-- Theorem 6 (Massless Up-Quark Complete Topological Screening Theorem):
If `m_u = 0` with `0 < m_d` and `0 < m_s`, both `N_f = 2` and `N_f = 3` Leutwyler-Smilga
topological susceptibilities vanish identically (`chi2 = 0 ∧ chi3 = 0`): a single massless
quark completely screens topological charge fluctuations. -/
theorem massless_up_quark_complete_screening_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (m_u m_d m_s f_pi_sq m_pi_sq chi2 chi3 : R)
    (hmd : 0 < m_d) (hms : 0 < m_s)
    (h2 : (m_u + m_d) ^ 2 * chi2 = f_pi_sq * m_pi_sq * m_u * m_d)
    (h3 : (m_u + m_d) * (m_u * m_d + m_d * m_s + m_s * m_u) * chi3 =
          f_pi_sq * m_pi_sq * m_u * m_d * m_s)
    (hmu0 : m_u = 0) :
    chi2 = 0 ∧ chi3 = 0 := by
  have hmd2 : 0 < m_d ^ 2 := by
    have h := mul_pos hmd hmd
    have hid : m_d ^ 2 = m_d * m_d := by ring
    linarith only [h, hid]
  have hmd2_ms : 0 < m_d ^ 2 * m_s := mul_pos hmd2 hms
  have hc2 : m_d ^ 2 * chi2 = m_d ^ 2 * 0 := by
    rw [hmu0] at h2
    linear_combination h2
  have hc3 : (m_d ^ 2 * m_s) * chi3 = (m_d ^ 2 * m_s) * 0 := by
    rw [hmu0] at h3
    linear_combination h3
  exact ⟨eq_of_mul_eq_mul_pos_left hmd2 hc2, eq_of_mul_eq_mul_pos_left hmd2_ms hc3⟩

end QOU.StandardModel.WittenVenezianoU1AAndTopologicalSusceptibilityBridge
