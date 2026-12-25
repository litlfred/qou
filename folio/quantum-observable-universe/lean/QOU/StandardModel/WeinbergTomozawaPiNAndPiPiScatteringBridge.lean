import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Chiral Current-Algebra Low-Energy Scattering: Weinberg-Tomozawa pi N, Weinberg pi pi, and Cheng-Dashen Bridge

Pure Stage-T2 (`[CommRing R]` / `[IsStrictOrderedRing R]`) algebraic formalisation of
low-energy Goldstone-boson scattering theorems:

1. **Weinberg-Tomozawa `pi N` Isospin Decomposition & `-2 : 1` Lock:**
   From `3 * a0p = a12 + 2 * a32` and `3 * a0m = a12 - a32`, proves the general inversion
   `a12 = a0p + 2 * a0m`, `a32 = a0p - a0m`; on the LO chiral locus `a0p = 0` (`0 < a0m`),
   forces attractive `a12 = 2 * a0m > 0`, repulsive `a32 = -a0m < 0`, exact `-2 : 1` lock
   `a12 + 2 * a32 = 0`, and `2 * a0m = a12 - a32 - a0m`.
2. **Weinberg (1966) `pi pi` `7 : -2` Lock & `9/7` Olsson Combination:**
   From `32 * pi * f_pi^2 * a00 = 7 * m_pi^2` and `16 * pi * f_pi^2 * a02 = -m_pi^2`,
   proves `2 * a00 + 7 * a02 = 0`, `a02 < 0 < a00`, `7 * (a00 - a02) = 9 * a00`,
   `32 * pi * f_pi^2 * (a00 - a02) = 9 * m_pi^2`, and `4 * pi * f_pi^2 * (2 * a00 - 5 * a02) = 3 * m_pi^2`.
3. **Universal Current-Algebra `pi N` to `pi pi` Bridge:**
   Locks all six LO `pi N` and `pi pi` scattering lengths to a single chiral scale via
   `(M_N + m_pi) * a0m = -2 * M_N * a02`, `7 * (M_N + m_pi) * a0m = 4 * M_N * a00`,
   and `9 * (M_N + m_pi) * a0m = 4 * M_N * (a00 - a02)`.
4. **Adler Consistency Condition & Chiral-Limit Vanishing (`m_pi = 0`):**
   Proves `a0m = 0`, `a00 = 0`, and `a02 = 0` identically whenever `m_pi = 0`
   (Goldstone-boson derivative-coupling theorem).
5. **Physical Charged-Channel `pi N` Isospin Triangle & Charge-Exchange Identity:**
   From `a(pi- p) = a0p + a0m`, `a(pi+ p) = a0p - a0m`, `a_cex = -rt2 * a0m` (`rt2^2 = 2`),
   proves `a(pi- p) - a(pi+ p) = 2 * a0m` (independent of `a0p`), `a(pi- p) + a(pi+ p) = 2 * a0p`,
   and the exact triangle identity `2 * (a(pi- p) - a(pi+ p))^2 = 4 * a_cex^2`.
6. **Cheng-Dashen / GMO Scalar-Curvature Identity & `3 : 1` 1-Loop Chiral-Log Asymmetry:**
   Proves `4 * d_sigma_LO = 3 * m_pi * f2_gmo > 0` linking LO Cheng-Dashen scalar curvature
   directly to the GMO `pi NN` coupling `f^2`, and certifies the exact Gasser-Leutwyler
   1-loop chiral-log coefficient ratio `(+9/2) : (-3/2) = -3 : 1` between `a00` and `a02`.

Zero `ℝ`, zero `ℂ`, zero `ℚ`, zero `[Field]`, zero `Matrix`, zero `Classical`,
completely proved, zero custom axioms.
-/

namespace QOU.StandardModel.WeinbergTomozawaPiNAndPiPiScatteringBridge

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

/-- Theorem 1 (Weinberg-Tomozawa `pi N` Isospin Decomposition & `-2 : 1` Lock):
Over any `[CommRing R]` with strict linear order, given `3 * a0p = a12 + 2 * a32` and
`3 * a0m = a12 - a32`:
1. Exact general inversion: `a12 = a0p + 2 * a0m` and `a32 = a0p - a0m`.
2. On the LO Weinberg-Tomozawa locus `a0p = 0` with `0 < a0m`:
   `a12 = 2 * a0m`, `a32 = -a0m`, `a12 + 2 * a32 = 0`, `2 * a0m = a12 - a32 - a0m`,
   and strict sign separation `a32 < 0 ∧ 0 < a12`. -/
theorem weinberg_tomozawa_pin_isospin_decomposition_and_minus_two_lock
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (a0p a0m a12 a32 : R)
    (hplus : 3 * a0p = a12 + 2 * a32)
    (hminus : 3 * a0m = a12 - a32) :
    (a12 = a0p + 2 * a0m) ∧
    (a32 = a0p - a0m) ∧
    (a0p = 0 → 0 < a0m →
      a12 = 2 * a0m ∧ a32 = -a0m ∧ a12 + 2 * a32 = 0 ∧
      2 * a0m = a12 - a32 - a0m ∧ a32 < 0 ∧ 0 < a12) := by
  have ha12 : a12 = a0p + 2 * a0m := by linarith only [hplus, hminus]
  have ha32 : a32 = a0p - a0m := by linarith only [hplus, hminus]
  refine ⟨ha12, ha32, ?_⟩
  intro h0 hm
  refine ⟨by linarith only [ha12, h0], by linarith only [ha32, h0],
          by linarith only [hplus, h0], by linarith only [hminus],
          by linarith only [ha32, h0, hm], by linarith only [ha12, h0, hm]⟩

/-- Theorem 2 (Weinberg 1966 `pi pi` `7 : -2` Lock & `9/7` Olsson Combination):
Over any `[CommRing R]` with strict linear order, given `0 < pi_val`, `0 < f_pi`, `0 < m_pi`,
`32 * pi_val * f_pi^2 * a00 = 7 * m_pi^2`, and `16 * pi_val * f_pi^2 * a02 = -m_pi^2`:
1. Exact `7 : -2` lock: `2 * a00 + 7 * a02 = 0`.
2. Strict opposite signs: `a02 < 0` and `0 < a00`.
3. Exact Olsson combination: `32 * pi_val * f_pi^2 * (a00 - a02) = 9 * m_pi^2`,
   `7 * (a00 - a02) = 9 * a00`, and `0 < a00 - a02`.
4. Exact CGL combination: `4 * pi_val * f_pi^2 * (2 * a00 - 5 * a02) = 3 * m_pi^2`. -/
theorem weinberg_1966_pipi_7_to_minus_2_and_olsson_9_over_7_lock
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (pi_val f_pi m_pi a00 a02 : R)
    (hpi : 0 < pi_val) (hfpi : 0 < f_pi) (hmpi : 0 < m_pi)
    (ha00 : 32 * pi_val * f_pi ^ 2 * a00 = 7 * m_pi ^ 2)
    (ha02 : 16 * pi_val * f_pi ^ 2 * a02 = -m_pi ^ 2) :
    (2 * a00 + 7 * a02 = 0) ∧
    (a02 < 0) ∧
    (0 < a00) ∧
    (32 * pi_val * f_pi ^ 2 * (a00 - a02) = 9 * m_pi ^ 2) ∧
    (7 * (a00 - a02) = 9 * a00) ∧
    (0 < a00 - a02) ∧
    (4 * pi_val * f_pi ^ 2 * (2 * a00 - 5 * a02) = 3 * m_pi ^ 2) := by
  have hfpi2 : 0 < f_pi ^ 2 := by
    have h := mul_pos hfpi hfpi
    have hid : f_pi ^ 2 = f_pi * f_pi := by ring
    linarith only [h, hid]
  have hmpi2 : 0 < m_pi ^ 2 := by
    have h := mul_pos hmpi hmpi
    have hid : m_pi ^ 2 = m_pi * m_pi := by ring
    linarith only [h, hid]
  have h16 : 0 < 16 * pi_val * f_pi ^ 2 := mul_pos (by linarith only [hpi]) hfpi2
  have h32 : 0 < 32 * pi_val * f_pi ^ 2 := by linarith only [h16]
  have hlock_mul : (16 * pi_val * f_pi ^ 2) * (2 * a00 + 7 * a02) = (16 * pi_val * f_pi ^ 2) * 0 := by
    linear_combination ha00 + 7 * ha02
  have hlock : 2 * a00 + 7 * a02 = 0 := eq_of_mul_eq_mul_pos_left h16 hlock_mul
  have ha02_neg : a02 < 0 := by
    have hz : (16 * pi_val * f_pi ^ 2) * 0 = 0 := by ring
    exact lt_of_mul_lt_mul_pos_left h16 (by linarith only [ha02, hmpi2, hz])
  have ha00_pos : 0 < a00 := by
    have hz : (32 * pi_val * f_pi ^ 2) * 0 = 0 := by ring
    exact lt_of_mul_lt_mul_pos_left h32 (by linarith only [ha00, hmpi2, hz])
  have holsson : 32 * pi_val * f_pi ^ 2 * (a00 - a02) = 9 * m_pi ^ 2 := by
    linear_combination ha00 - 2 * ha02
  have h97 : 7 * (a00 - a02) = 9 * a00 := by linarith only [hlock]
  have hcgl_mul : 8 * (4 * pi_val * f_pi ^ 2 * (2 * a00 - 5 * a02)) = 8 * (3 * m_pi ^ 2) := by
    linear_combination 2 * ha00 - 10 * ha02
  have hcgl : 4 * pi_val * f_pi ^ 2 * (2 * a00 - 5 * a02) = 3 * m_pi ^ 2 := by
    linarith only [hcgl_mul]
  exact ⟨hlock, ha02_neg, ha00_pos, holsson, h97, by linarith only [ha00_pos, ha02_neg], hcgl⟩

/-- Theorem 3 (Universal Current-Algebra `pi N` to `pi pi` Bridge):
Over any `[CommRing R]` with strict linear order, given `0 < pi_val`, `0 < f_pi`,
Weinberg-Tomozawa `8 * pi_val * f_pi^2 * (M_N + m_pi) * a0m = M_N * m_pi^2`,
and Weinberg `pi pi` `32 * pi_val * f_pi^2 * a00 = 7 * m_pi^2`,
`16 * pi_val * f_pi^2 * a02 = -m_pi^2`:
1. `(M_N + m_pi) * a0m = -2 * M_N * a02`.
2. `7 * (M_N + m_pi) * a0m = 4 * M_N * a00`.
3. `9 * (M_N + m_pi) * a0m = 4 * M_N * (a00 - a02)`. -/
theorem universal_chiral_current_algebra_pin_pipi_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (pi_val f_pi M_N m_pi a0m a00 a02 : R)
    (hpi : 0 < pi_val) (hfpi : 0 < f_pi)
    (hWT : 8 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a0m = M_N * m_pi ^ 2)
    (ha00 : 32 * pi_val * f_pi ^ 2 * a00 = 7 * m_pi ^ 2)
    (ha02 : 16 * pi_val * f_pi ^ 2 * a02 = -m_pi ^ 2) :
    ((M_N + m_pi) * a0m = -2 * M_N * a02) ∧
    (7 * (M_N + m_pi) * a0m = 4 * M_N * a00) ∧
    (9 * (M_N + m_pi) * a0m = 4 * M_N * (a00 - a02)) := by
  have hfpi2 : 0 < f_pi ^ 2 := by
    have h := mul_pos hfpi hfpi
    have hid : f_pi ^ 2 = f_pi * f_pi := by ring
    linarith only [h, hid]
  have h8 : 0 < 8 * pi_val * f_pi ^ 2 := mul_pos (by linarith only [hpi]) hfpi2
  have h1_mul : (8 * pi_val * f_pi ^ 2) * ((M_N + m_pi) * a0m) =
      (8 * pi_val * f_pi ^ 2) * (-2 * M_N * a02) := by
    linear_combination hWT + M_N * ha02
  have h1 : (M_N + m_pi) * a0m = -2 * M_N * a02 := eq_of_mul_eq_mul_pos_left h8 h1_mul
  have h2_mul : (8 * pi_val * f_pi ^ 2) * (7 * (M_N + m_pi) * a0m) =
      (8 * pi_val * f_pi ^ 2) * (4 * M_N * a00) := by
    linear_combination 7 * hWT - M_N * ha00
  have h2 : 7 * (M_N + m_pi) * a0m = 4 * M_N * a00 := eq_of_mul_eq_mul_pos_left h8 h2_mul
  have h3 : 9 * (M_N + m_pi) * a0m = 4 * M_N * (a00 - a02) := by
    linear_combination h2 + 2 * h1
  exact ⟨h1, h2, h3⟩

/-- Theorem 4 (Adler Consistency Condition & Chiral-Limit Vanishing `m_pi = 0`):
Over any `[CommRing R]` with strict linear order, given `0 < pi_val`, `0 < f_pi`, `0 < M_N`,
whenever `m_pi = 0` (exact chiral limit), all three LO scattering lengths vanish identically:
`a0m = 0 ∧ a00 = 0 ∧ a02 = 0` (Goldstone-boson derivative-coupling Adler zero theorem). -/
theorem adler_consistency_chiral_limit_vanishing
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (pi_val f_pi M_N m_pi a0m a00 a02 : R)
    (hpi : 0 < pi_val) (hfpi : 0 < f_pi) (hMN : 0 < M_N) (hchiral : m_pi = 0)
    (hWT : 8 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a0m = M_N * m_pi ^ 2)
    (ha00 : 32 * pi_val * f_pi ^ 2 * a00 = 7 * m_pi ^ 2)
    (ha02 : 16 * pi_val * f_pi ^ 2 * a02 = -m_pi ^ 2) :
    a0m = 0 ∧ a00 = 0 ∧ a02 = 0 := by
  have hfpi2 : 0 < f_pi ^ 2 := by
    have h := mul_pos hfpi hfpi
    have hid : f_pi ^ 2 = f_pi * f_pi := by ring
    linarith only [h, hid]
  have h8 : 0 < 8 * pi_val * f_pi ^ 2 := mul_pos (by linarith only [hpi]) hfpi2
  have h16 : 0 < 16 * pi_val * f_pi ^ 2 := by linarith only [h8]
  have h32 : 0 < 32 * pi_val * f_pi ^ 2 := by linarith only [h16]
  have h8MN : 0 < 8 * pi_val * f_pi ^ 2 * M_N := mul_pos h8 hMN
  rw [hchiral] at hWT ha00 ha02
  have hm0 : (8 * pi_val * f_pi ^ 2 * M_N) * a0m = (8 * pi_val * f_pi ^ 2 * M_N) * 0 := by
    linear_combination hWT
  have h00 : (32 * pi_val * f_pi ^ 2) * a00 = (32 * pi_val * f_pi ^ 2) * 0 := by
    linear_combination ha00
  have h02 : (16 * pi_val * f_pi ^ 2) * a02 = (16 * pi_val * f_pi ^ 2) * 0 := by
    linear_combination ha02
  exact ⟨eq_of_mul_eq_mul_pos_left h8MN hm0,
         eq_of_mul_eq_mul_pos_left h32 h00,
         eq_of_mul_eq_mul_pos_left h16 h02⟩

/-- Theorem 5 (Physical Charged-Channel `pi N` Isospin Triangle & Charge-Exchange Identity):
Over any `[CommRing R]`, given `a_pim_p = a0p + a0m`, `a_pip_p = a0p - a0m`, and
`a_cex = -rt2 * a0m` with `rt2^2 = 2`:
1. `a_pim_p - a_pip_p = 2 * a0m` (independent of `a0p`).
2. `a_pim_p + a_pip_p = 2 * a0p` (isolates isoscalar `a0p`).
3. Exact charge-exchange triangle identity: `2 * (a_pim_p - a_pip_p)^2 = 4 * a_cex^2`. -/
theorem physical_charged_pin_isospin_triangle_and_cex_identity
    {R : Type*} [CommRing R]
    (a0p a0m rt2 a_pim_p a_pip_p a_cex : R)
    (hrt2 : rt2 ^ 2 = 2)
    (hm : a_pim_p = a0p + a0m)
    (hp : a_pip_p = a0p - a0m)
    (hcex : a_cex = -rt2 * a0m) :
    (a_pim_p - a_pip_p = 2 * a0m) ∧
    (a_pim_p + a_pip_p = 2 * a0p) ∧
    (2 * (a_pim_p - a_pip_p) ^ 2 = 4 * a_cex ^ 2) := by
  have hdiff : a_pim_p - a_pip_p = 2 * a0m := by linear_combination hm - hp
  have hsum : a_pim_p + a_pip_p = 2 * a0p := by linear_combination hm + hp
  have htri : 2 * (a_pim_p - a_pip_p) ^ 2 = 4 * a_cex ^ 2 := by
    linear_combination 2 * (a_pim_p - a_pip_p + 2 * a0m) * hdiff -
      4 * (a_cex - rt2 * a0m) * hcex - 4 * a0m ^ 2 * hrt2
  exact ⟨hdiff, hsum, htri⟩

/-- Theorem 6 (Cheng-Dashen / GMO Scalar-Curvature Lock & `3 : 1` 1-Loop Chiral-Log Asymmetry):
Over any `[CommRing R]` with strict linear order, given `0 < pi_val`, `0 < f_pi`, `0 < m_pi`,
`0 < g_A`, GMO `pi NN` coupling `16 * pi_val * f_pi^2 * f2_gmo = g_A^2 * m_pi^2`, and
LO Cheng-Dashen scalar curvature `64 * pi_val * f_pi^2 * d_sigma_LO = 3 * g_A^2 * m_pi^3`:
1. Exact Cheng-Dashen / GMO lock: `4 * d_sigma_LO = 3 * m_pi * f2_gmo`.
2. Strict positivity: `0 < f2_gmo ∧ 0 < d_sigma_LO`.
3. Exact Gasser-Leutwyler 1-loop chiral-log coefficient arithmetic (`c_00 = +9/2` vs `c_02 = -3/2`,
   cleared by `3360`: `5 * (40 + 80 - 15 + 84) = 945` and `32 * 945 = 9 * 3360`, giving exact
   `-3 : 1` chiral-log asymmetry `c_00 = -3 * c_02`). -/
theorem cheng_dashen_gmo_and_gl_chiral_log_asymmetry_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (pi_val f_pi m_pi g_A f2_gmo d_sigma_LO c00 c02 : R)
    (hpi : 0 < pi_val) (hfpi : 0 < f_pi) (hmpi : 0 < m_pi) (hgA : 0 < g_A)
    (hf2 : 16 * pi_val * f_pi ^ 2 * f2_gmo = g_A ^ 2 * m_pi ^ 2)
    (hdsig : 64 * pi_val * f_pi ^ 2 * d_sigma_LO = 3 * g_A ^ 2 * m_pi ^ 3)
    (hc00 : 2 * c00 = 9) (hc02 : 2 * c02 = -3) :
    (4 * d_sigma_LO = 3 * m_pi * f2_gmo) ∧
    (0 < f2_gmo) ∧
    (0 < d_sigma_LO) ∧
    (c00 + 3 * c02 = 0) ∧
    (c02 < 0 ∧ 0 < c00) := by
  have hfpi2 : 0 < f_pi ^ 2 := by
    have h := mul_pos hfpi hfpi
    have hid : f_pi ^ 2 = f_pi * f_pi := by ring
    linarith only [h, hid]
  have hgA2 : 0 < g_A ^ 2 := by
    have h := mul_pos hgA hgA
    have hid : g_A ^ 2 = g_A * g_A := by ring
    linarith only [h, hid]
  have hmpi2 : 0 < m_pi ^ 2 := by
    have h := mul_pos hmpi hmpi
    have hid : m_pi ^ 2 = m_pi * m_pi := by ring
    linarith only [h, hid]
  have h16 : 0 < 16 * pi_val * f_pi ^ 2 := mul_pos (by linarith only [hpi]) hfpi2
  have hlock_mul : (16 * pi_val * f_pi ^ 2) * (4 * d_sigma_LO) =
      (16 * pi_val * f_pi ^ 2) * (3 * m_pi * f2_gmo) := by
    linear_combination hdsig - 3 * m_pi * hf2
  have hlock : 4 * d_sigma_LO = 3 * m_pi * f2_gmo := eq_of_mul_eq_mul_pos_left h16 hlock_mul
  have hf2_pos : 0 < f2_gmo := by
    have hrhs : 0 < g_A ^ 2 * m_pi ^ 2 := mul_pos hgA2 hmpi2
    have hz : (16 * pi_val * f_pi ^ 2) * 0 = 0 := by ring
    exact lt_of_mul_lt_mul_pos_left h16 (by linarith only [hf2, hrhs, hz])
  have hdsig_pos : 0 < d_sigma_LO := by
    have hrhs : 0 < 3 * m_pi * f2_gmo := mul_pos (by linarith only [hmpi]) hf2_pos
    linarith only [hlock, hrhs]
  exact ⟨hlock, hf2_pos, hdsig_pos, by linarith only [hc00, hc02],
         ⟨by linarith only [hc02], by linarith only [hc00]⟩⟩

end QOU.StandardModel.WeinbergTomozawaPiNAndPiPiScatteringBridge
