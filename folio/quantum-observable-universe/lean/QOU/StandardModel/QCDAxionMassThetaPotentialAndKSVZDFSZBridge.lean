import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QCD Axion Universal Product, Di Vecchia-Veneziano Theta-Potential Minimum, and KSVZ vs DFSZ Bridge

Pure Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `Real`,
zero `Complex`, zero `Rat`, zero `[Field]`, zero `Matrix`, zero `Classical`, completely
proved, zero custom axioms) algebraic formalization of the QCD axion mass, chiral
`theta`-potential, and photon-coupling structure:

1. **`axion_universal_product_and_fa_inverse_scaling`**:
   From `m_a1^2 f_a1^2 = chi_QCD` and `m_a2^2 f_a2^2 = chi_QCD` with `m_ai, f_ai > 0`,
   proves exact `f_a`-invariance `m_a1 f_a1 = m_a2 f_a2` and strict inverse scaling
   `f_a1 < f_a2 -> m_a2 < m_a1`.

2. **`di_vecchia_veneziano_vafa_witten_minimum_and_dashen_cusp`** (Di Vecchia & Veneziano 1980;
   Vafa & Witten 1984):
   For the chiral radicand `(m_u + m_d)^2 R(s) = (m_u + m_d)^2 - 4 m_u m_d s` with
   `s = sin^2(theta/2) in [0, 1]` and `m_u, m_d > 0`:
   - proves the exact Dashen-point factorization
     `(m_u + m_d)^2 R(s) = (m_d - m_u)^2 + 4 m_u m_d (1 - s)`,
   - proves `(m_d - m_u)^2 <= (m_u + m_d)^2 R(s)` and `0 < R(s)` strictly whenever
     `m_u != m_d`, while at `s = 1` (`theta = pi`), `R(1) = 0 <-> m_u = m_d` (Dashen cusp!),
   - proves the strict Vafa-Witten global minimum of `V(theta) = -f_pi^2 m_pi^2 sqrt(R(s))`
     at `theta = 0` (`s = 0`): `R(0) = 1` and `R(s) < 1` for all `0 < s`.

3. **`di_vecchia_veneziano_curvature_matches_chi_qcd_and_barrier_ratio`**:
   Proves that the curvature at `theta = 0` equals the Leutwyler-Smilga `N_f = 2` topological
   susceptibility identically (`V_curv = chi2`), and that for `0 < m_u <= m_d` the exact
   barrier `dV_pi` satisfies `m_d * dV_pi = 2 (m_u + m_d) chi2`, proving
   `2 chi2 < dV_pi <= 4 chi2` (strictly steeper than a simple cosine potential `2 chi2`).

4. **`ksvz_dfsz_photon_slope_fa_cancellation_theorem`**:
   From `m_a f_a = Lambda_chi` and `2 pi f_a g_{agg} = alpha C_{ag}` (`pi_val, f_a > 0`),
   proves that `f_a` cancels identically (`2 pi Lambda_chi g_{agg} = alpha C_{ag} m_a`)
   and proves the exact haloscope power ratio lock `C_2^2 g_1^2 = C_1^2 g_2^2` at fixed `m_a`.

5. **`lo_chpt_dfsz_positivity_barrier_duality_and_stage3f_nine_to_one_lock`** (Kaplan 1985;
   Srednicki 1985; Grilli di Cortona et al. 2016):
   For arbitrary `z = m_u / m_d > 0`, `3 (1 + z) c_QCD = 2 (4 + z)`, `C_KSVZ = -c_QCD`, and
   `3 C_DFSZ = 8 - 3 c_QCD`:
   - proves exact DFSZ simplification `(1 + z) C_DFSZ = 2 z` (the constant `8` cancels!) and
     `0 < C_DFSZ` for all `z > 0` (DFSZ is never photophobic at LO),
   - proves the exact **DFSZ-Di Vecchia-Veneziano Barrier Duality**: `C_DFSZ = b_pi`
     identically where `(1 + z) b_pi = 2 z` (`b_pi = Delta V(pi) / (f_pi^2 m_pi^2)`),
   - proves strict KSVZ haloscope dominance `C_DFSZ^2 < C_KSVZ^2` for all `0 < z < 2`,
   - proves the exact QOU Stage-3F (`2 z = 1`) lock: `c_QCD = 2`, `C_KSVZ = -2`,
     `3 C_DFSZ = 2`, and `C_KSVZ^2 = 9 C_DFSZ^2` (exact `9 : 1` haloscope signal-power ratio!).

6. **`nlo_ksvz_dfsz_324_over_49_haloscope_power_lock`**:
   At NLO ChPT `100 c_NLO = 192` (`c_NLO = 1.92`), proves exact `49 C_KSVZ^2 = 324 C_DFSZ^2`
   (`324/49 = 6.6122...`) and strict bracketing `6 C_DFSZ^2 < C_KSVZ^2 < 7 C_DFSZ^2`.
-/

namespace QOU.StandardModel.QCDAxionMassThetaPotentialAndKSVZDFSZBridge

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

/-- Helper: equal squares of strictly positive elements are equal. -/
private theorem eq_of_sq_eq_sq_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x y : R} (hx : 0 < x) (hy : 0 < y) (hsq : x ^ 2 = y ^ 2) : x = y := by
  have hsum : 0 < x + y := by linarith only [hx, hy]
  have hfac : (x + y) * (x - y) = (x + y) * 0 := by linear_combination hsq
  have hsub : x - y = 0 := eq_of_mul_eq_mul_pos_left hsum hfac
  linarith only [hsub]

/-- Theorem 1 (QCD Axion Universal Product & `f_a` Inverse Scaling):
From `m_a1^2 f_a1^2 = chi_QCD` and `m_a2^2 f_a2^2 = chi_QCD` with `m_a1, m_a2, f_a1, f_a2 > 0`:
1. `m_a1 * f_a1 = m_a2 * f_a2` (exact `f_a`-invariance), and
2. `f_a1 < f_a2 → m_a2 < m_a1` (strict inverse scaling). -/
theorem axion_universal_product_and_fa_inverse_scaling
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (m_a1 f_a1 m_a2 f_a2 chi_QCD : R)
    (hm1 : 0 < m_a1) (hf1 : 0 < f_a1) (hm2 : 0 < m_a2) (hf2 : 0 < f_a2)
    (h1 : m_a1 ^ 2 * f_a1 ^ 2 = chi_QCD)
    (h2 : m_a2 ^ 2 * f_a2 ^ 2 = chi_QCD) :
    (m_a1 * f_a1 = m_a2 * f_a2) ∧
    (f_a1 < f_a2 → m_a2 < m_a1) := by
  have hp1 : 0 < m_a1 * f_a1 := mul_pos hm1 hf1
  have hp2 : 0 < m_a2 * f_a2 := mul_pos hm2 hf2
  have hsq : (m_a1 * f_a1) ^ 2 = (m_a2 * f_a2) ^ 2 := by
    linear_combination h1 - h2
  have hinv : m_a1 * f_a1 = m_a2 * f_a2 := eq_of_sq_eq_sq_pos hp1 hp2 hsq
  refine ⟨hinv, ?_⟩
  intro hf12
  have hdiff : f_a1 * (m_a1 - m_a2) = (f_a2 - f_a1) * m_a2 := by
    linear_combination hinv
  have hrhs : 0 < (f_a2 - f_a1) * m_a2 := mul_pos (sub_pos.mpr hf12) hm2
  have hz : f_a1 * 0 = 0 := by ring
  have hsub : 0 < m_a1 - m_a2 := lt_of_mul_lt_mul_pos_left hf1 (by linarith only [hdiff, hrhs, hz])
  linarith only [hsub]

/-- Theorem 2 (Di Vecchia-Veneziano Vafa-Witten Global Minimum & Dashen-Point Cusp):
Let `(m_u + m_d)^2 * R_s = (m_u + m_d)^2 - 4 * m_u * m_d * s`,
`(m_u + m_d)^2 * R_0 = (m_u + m_d)^2`, and
`(m_u + m_d)^2 * R_1 = (m_u + m_d)^2 - 4 * m_u * m_d`
with `0 < m_u`, `0 < m_d`, and `0 ≤ s ≤ 1`:
1. Exact Dashen-point factorization:
   `(m_u + m_d)^2 * R_s = (m_d - m_u)^2 + 4 * m_u * m_d * (1 - s)`,
2. Barrier positivity: `(m_d - m_u)^2 ≤ (m_u + m_d)^2 * R_s` and `(m_u ≠ m_d → 0 < R_s)`,
3. Exact Dashen cusp at `s = 1` (`theta = pi`): `R_1 = 0 ↔ m_u = m_d`,
4. Strict Vafa-Witten global minimum at `theta = 0` (`s = 0`): `R_0 = 1` and `(0 < s → R_s < R_0)`. -/
theorem di_vecchia_veneziano_vafa_witten_minimum_and_dashen_cusp
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (m_u m_d s R_s R_0 R_1 : R)
    (hmu : 0 < m_u) (hmd : 0 < m_d) (hs0 : 0 ≤ s) (hs1 : s ≤ 1)
    (hRs : (m_u + m_d) ^ 2 * R_s = (m_u + m_d) ^ 2 - 4 * m_u * m_d * s)
    (hR0 : (m_u + m_d) ^ 2 * R_0 = (m_u + m_d) ^ 2)
    (hR1 : (m_u + m_d) ^ 2 * R_1 = (m_u + m_d) ^ 2 - 4 * m_u * m_d) :
    ((m_u + m_d) ^ 2 * R_s = (m_d - m_u) ^ 2 + 4 * m_u * m_d * (1 - s)) ∧
    ((m_d - m_u) ^ 2 ≤ (m_u + m_d) ^ 2 * R_s) ∧
    (m_u ≠ m_d → 0 < R_s) ∧
    (R_1 = 0 ↔ m_u = m_d) ∧
    (R_0 = 1 ∧ (0 < s → R_s < R_0)) := by
  have _hs0_used := hs0
  have hmud : 0 < m_u + m_d := by linarith only [hmu, hmd]
  have hmud2 : 0 < (m_u + m_d) ^ 2 := by
    have h := mul_pos hmud hmud
    have hid : (m_u + m_d) ^ 2 = (m_u + m_d) * (m_u + m_d) := by ring
    linarith only [h, hid]
  have h4mud : 0 < 4 * m_u * m_d := by
    have h := mul_pos hmu hmd
    have hid : 4 * m_u * m_d = 4 * (m_u * m_d) := by ring
    linarith only [h, hid]
  have hfac : (m_u + m_d) ^ 2 * R_s = (m_d - m_u) ^ 2 + 4 * m_u * m_d * (1 - s) := by
    linear_combination hRs
  have hrem : 0 ≤ 4 * m_u * m_d * (1 - s) := mul_nonneg (le_of_lt h4mud) (sub_nonneg.mpr hs1)
  have hle : (m_d - m_u) ^ 2 ≤ (m_u + m_d) ^ 2 * R_s := by linarith only [hfac, hrem]
  have hR0_eq : R_0 = 1 := by
    have h1 : (m_u + m_d) ^ 2 * R_0 = (m_u + m_d) ^ 2 * 1 := by linear_combination hR0
    exact eq_of_mul_eq_mul_pos_left hmud2 h1
  have hR1_fac : (m_u + m_d) ^ 2 * R_1 = (m_d - m_u) ^ 2 := by linear_combination hR1
  refine ⟨hfac, hle, ?_, ?_, hR0_eq, ?_⟩
  · intro hne
    have hsq_pos : 0 < (m_d - m_u) ^ 2 := by
      rcases lt_trichotomy m_u m_d with hlt | heq | hgt
      · have hp := mul_pos (sub_pos.mpr hlt) (sub_pos.mpr hlt)
        have hid : (m_d - m_u) ^ 2 = (m_d - m_u) * (m_d - m_u) := by ring
        linarith only [hp, hid]
      · exact absurd heq hne
      · have hp := mul_pos (sub_pos.mpr hgt) (sub_pos.mpr hgt)
        have hid : (m_d - m_u) ^ 2 = (m_u - m_d) * (m_u - m_d) := by ring
        linarith only [hp, hid]
    have hz : (m_u + m_d) ^ 2 * 0 = 0 := by ring
    exact lt_of_mul_lt_mul_pos_left hmud2 (by linarith only [hle, hsq_pos, hz])
  · constructor
    · intro hR1_0
      have hsq0 : (m_d - m_u) ^ 2 = 0 := by linear_combination -hR1_fac + (m_u + m_d) ^ 2 * hR1_0
      rcases lt_trichotomy m_u m_d with hlt | heq | hgt
      · have hp := mul_pos (sub_pos.mpr hlt) (sub_pos.mpr hlt)
        have hid : (m_d - m_u) ^ 2 = (m_d - m_u) * (m_d - m_u) := by ring
        linarith only [hsq0, hp, hid]
      · exact heq
      · have hp := mul_pos (sub_pos.mpr hgt) (sub_pos.mpr hgt)
        have hid : (m_d - m_u) ^ 2 = (m_u - m_d) * (m_u - m_d) := by ring
        linarith only [hsq0, hp, hid]
    · intro heq
      have h0 : (m_u + m_d) ^ 2 * R_1 = (m_u + m_d) ^ 2 * 0 := by
        rw [heq] at hR1_fac ⊢
        linear_combination hR1_fac
      exact eq_of_mul_eq_mul_pos_left hmud2 h0
  · intro hs_pos
    have hdiff : (m_u + m_d) ^ 2 * (R_0 - R_s) = 4 * m_u * m_d * s := by
      linear_combination hR0 - hRs
    have hrhs : 0 < 4 * m_u * m_d * s := mul_pos h4mud hs_pos
    have hz : (m_u + m_d) ^ 2 * 0 = 0 := by ring
    have hsub : 0 < R_0 - R_s := lt_of_mul_lt_mul_pos_left hmud2 (by linarith only [hdiff, hrhs, hz])
    linarith only [hsub]

/-- Theorem 3 (Di Vecchia-Veneziano Curvature-Susceptibility Lock & Barrier Steepness):
Given `0 < m_u ≤ m_d`, `0 < f_pi_sq`, `0 < m_pi_sq`, curvature
`(m_u + m_d)^2 * V_curv = f_pi_sq * m_pi_sq * m_u * m_d`, Leutwyler-Smilga `chi2`
`(m_u + m_d)^2 * chi2 = f_pi_sq * m_pi_sq * m_u * m_d`, and barrier height
`(m_u + m_d) * dV_pi = 2 * m_u * f_pi_sq * m_pi_sq`:
1. `V_curv = chi2` (exact curvature lock with Wave-22 `#19107`),
2. `m_d * dV_pi = 2 * (m_u + m_d) * chi2` (exact barrier-to-susceptibility law), and
3. `2 * chi2 < dV_pi ∧ dV_pi ≤ 4 * chi2` (strictly steeper than a cosine potential `2 chi2`). -/
theorem di_vecchia_veneziano_curvature_matches_chi_qcd_and_barrier_ratio
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (m_u m_d f_pi_sq m_pi_sq V_curv chi2 dV_pi : R)
    (hmu : 0 < m_u) (hmd : 0 < m_d) (hmud_le : m_u ≤ m_d)
    (hf : 0 < f_pi_sq) (hmpi : 0 < m_pi_sq)
    (hV : (m_u + m_d) ^ 2 * V_curv = f_pi_sq * m_pi_sq * m_u * m_d)
    (hchi : (m_u + m_d) ^ 2 * chi2 = f_pi_sq * m_pi_sq * m_u * m_d)
    (hdV : (m_u + m_d) * dV_pi = 2 * m_u * f_pi_sq * m_pi_sq) :
    (V_curv = chi2) ∧
    (m_d * dV_pi = 2 * (m_u + m_d) * chi2) ∧
    (2 * chi2 < dV_pi ∧ dV_pi ≤ 4 * chi2) := by
  have hmud : 0 < m_u + m_d := by linarith only [hmu, hmd]
  have hmud2 : 0 < (m_u + m_d) ^ 2 := by
    have h := mul_pos hmud hmud
    have hid : (m_u + m_d) ^ 2 = (m_u + m_d) * (m_u + m_d) := by ring
    linarith only [h, hid]
  have hVeq : V_curv = chi2 := eq_of_mul_eq_mul_pos_left hmud2 (by linarith only [hV, hchi])
  have hchi_pos : 0 < chi2 := by
    have hnum : 0 < f_pi_sq * m_pi_sq * m_u * m_d := mul_pos (mul_pos (mul_pos hf hmpi) hmu) hmd
    have hz : (m_u + m_d) ^ 2 * 0 = 0 := by ring
    exact lt_of_mul_lt_mul_pos_left hmud2 (by linarith only [hchi, hnum, hz])
  have hbar_mul : (m_u + m_d) * (m_d * dV_pi) = (m_u + m_d) * (2 * (m_u + m_d) * chi2) := by
    linear_combination m_d * hdV - 2 * hchi
  have hbar : m_d * dV_pi = 2 * (m_u + m_d) * chi2 := eq_of_mul_eq_mul_pos_left hmud hbar_mul
  have hgt2 : 2 * chi2 < dV_pi := by
    have hdiff : m_d * (dV_pi - 2 * chi2) = 2 * m_u * chi2 := by linear_combination hbar
    have hrhs : 0 < 2 * m_u * chi2 := mul_pos (by linarith only [hmu]) hchi_pos
    have hz : m_d * 0 = 0 := by ring
    have hsub : 0 < dV_pi - 2 * chi2 := lt_of_mul_lt_mul_pos_left hmd (by linarith only [hdiff, hrhs, hz])
    linarith only [hsub]
  have hle4 : dV_pi ≤ 4 * chi2 := by
    have hdiff : m_d * (4 * chi2 - dV_pi) = 2 * (m_d - m_u) * chi2 := by linear_combination -hbar
    have hrhs : 0 ≤ 2 * (m_d - m_u) * chi2 :=
      mul_nonneg (by linarith only [hmud_le]) (le_of_lt hchi_pos)
    by_contra hgt
    have hneg : 0 < dV_pi - 4 * chi2 := by linarith only [hgt]
    have hp := mul_pos hmd hneg
    have hid : m_d * (dV_pi - 4 * chi2) = -(m_d * (4 * chi2 - dV_pi)) := by ring
    linarith only [hp, hid, hdiff, hrhs]
  exact ⟨hVeq, hbar, hgt2, hle4⟩

/-- Theorem 4 (KSVZ / DFSZ Photon-Coupling `f_a`-Cancellation & Haloscope Power Lock):
From `m_a * f_a = Lambda_chi`, `2 * pi_val * f_a * g1 = alpha * C1`, and
`2 * pi_val * f_a * g2 = alpha * C2` with `0 < f_a` and `0 < pi_val`:
1. `2 * pi_val * Lambda_chi * g1 = alpha * C1 * m_a` (`f_a` cancels identically!),
2. `C2 * g1 = C1 * g2` (model-independent coupling ratio), and
3. `C2^2 * g1^2 = C1^2 * g2^2` (exact haloscope signal-power ratio lock). -/
theorem ksvz_dfsz_photon_slope_fa_cancellation_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (m_a f_a Lambda_chi pi_val alpha C1 C2 g1 g2 : R)
    (hf : 0 < f_a) (hpi : 0 < pi_val)
    (hprod : m_a * f_a = Lambda_chi)
    (hg1 : 2 * pi_val * f_a * g1 = alpha * C1)
    (hg2 : 2 * pi_val * f_a * g2 = alpha * C2) :
    (2 * pi_val * Lambda_chi * g1 = alpha * C1 * m_a) ∧
    (C2 * g1 = C1 * g2) ∧
    (C2 ^ 2 * g1 ^ 2 = C1 ^ 2 * g2 ^ 2) := by
  have hslope : 2 * pi_val * Lambda_chi * g1 = alpha * C1 * m_a := by
    linear_combination -2 * pi_val * g1 * hprod + m_a * hg1
  have h2pf : 0 < 2 * pi_val * f_a := mul_pos (by linarith only [hpi]) hf
  have hrat_mul : (2 * pi_val * f_a) * (C2 * g1) = (2 * pi_val * f_a) * (C1 * g2) := by
    linear_combination C2 * hg1 - C1 * hg2
  have hrat : C2 * g1 = C1 * g2 := eq_of_mul_eq_mul_pos_left h2pf hrat_mul
  have hpow : C2 ^ 2 * g1 ^ 2 = C1 ^ 2 * g2 ^ 2 := by
    linear_combination (C2 * g1 + C1 * g2) * hrat
  exact ⟨hslope, hrat, hpow⟩

/-- Theorem 5 (LO ChPT DFSZ Positivity, Barrier Duality & QOU Stage-3F Exact `9 : 1` Lock):
For arbitrary `z > 0` (`z = m_u / m_d`), cleared LO mixing `3 * (1 + z) * c_QCD = 2 * (4 + z)`,
KSVZ `C_KSVZ = -c_QCD`, DFSZ `3 * C_DFSZ = 8 - 3 * c_QCD`, and dimensionless Di Vecchia-Veneziano
barrier `(1 + z) * b_pi = 2 * z`:
1. `(1 + z) * C_DFSZ = 2 * z` and `0 < C_DFSZ` (DFSZ is never photophobic at LO),
2. `C_DFSZ = b_pi` (exact DFSZ-Di Vecchia-Veneziano barrier duality!),
3. `z < 2 → C_DFSZ^2 < C_KSVZ^2` (strict KSVZ haloscope dominance for all `0 < z < 2`), and
4. at QOU Stage-3F `2 * z = 1` (`z = 1/2`):
   `c_QCD = 2 ∧ C_KSVZ = -2 ∧ 3 * C_DFSZ = 2 ∧ C_KSVZ^2 = 9 * C_DFSZ^2` (exact `9 : 1` power ratio!). -/
theorem lo_chpt_dfsz_positivity_barrier_duality_and_stage3f_nine_to_one_lock
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (z c_QCD C_KSVZ C_DFSZ b_pi : R)
    (hz : 0 < z)
    (hc : 3 * (1 + z) * c_QCD = 2 * (4 + z))
    (hksvz : C_KSVZ = -c_QCD)
    (hdfsz : 3 * C_DFSZ = 8 - 3 * c_QCD)
    (hbar : (1 + z) * b_pi = 2 * z) :
    ((1 + z) * C_DFSZ = 2 * z ∧ 0 < C_DFSZ) ∧
    (C_DFSZ = b_pi) ∧
    (z < 2 → C_DFSZ ^ 2 < C_KSVZ ^ 2) ∧
    (2 * z = 1 → c_QCD = 2 ∧ C_KSVZ = -2 ∧ 3 * C_DFSZ = 2 ∧ C_KSVZ ^ 2 = 9 * C_DFSZ ^ 2) := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have h3 : (0 : R) < 3 := by linarith only [h1]
  have h1z : 0 < 1 + z := by linarith only [h1, hz]
  have hdfsz3 : 3 * ((1 + z) * C_DFSZ) = 3 * (2 * z) := by
    linear_combination (1 + z) * hdfsz - hc
  have hdfsz_eq : (1 + z) * C_DFSZ = 2 * z := eq_of_mul_eq_mul_pos_left h3 hdfsz3
  have hdfsz_pos : 0 < C_DFSZ := by
    have h2z : 0 < 2 * z := by linarith only [hz]
    have h0 : (1 + z) * 0 = 0 := by ring
    exact lt_of_mul_lt_mul_pos_left h1z (by linarith only [hdfsz_eq, h2z, h0])
  have hdual : C_DFSZ = b_pi := eq_of_mul_eq_mul_pos_left h1z (by linarith only [hdfsz_eq, hbar])
  refine ⟨⟨hdfsz_eq, hdfsz_pos⟩, hdual, ?_, ?_⟩
  · intro hz2
    have hden : 0 < 9 * (1 + z) ^ 2 := by
      have hp := mul_pos h1z h1z
      have hid : 9 * (1 + z) ^ 2 = 9 * ((1 + z) * (1 + z)) := by ring
      linarith only [hp, hid]
    have hdiff : 9 * (1 + z) ^ 2 * (C_KSVZ ^ 2 - C_DFSZ ^ 2) = 16 * (2 - z) * (2 + 2 * z) := by
      linear_combination
        (3 * (1 + z) * C_KSVZ - 3 * (1 + z) * c_QCD) * (3 * (1 + z) * hksvz) +
        (3 * (1 + z) * c_QCD + 2 * (4 + z)) * hc -
        (3 * (1 + z) * C_DFSZ + 6 * z) * (3 * hdfsz_eq)
    have hrhs : 0 < 16 * (2 - z) * (2 + 2 * z) :=
      mul_pos (by linarith only [hz2]) (by linarith only [h1, hz])
    have h0 : (9 * (1 + z) ^ 2) * 0 = 0 := by ring
    have hsub : 0 < C_KSVZ ^ 2 - C_DFSZ ^ 2 :=
      lt_of_mul_lt_mul_pos_left hden (by linarith only [hdiff, hrhs, h0])
    linarith only [hsub]
  · intro hhalf
    have h9 : (0 : R) < 9 := by linarith only [h1]
    have hc_mul : 9 * c_QCD = 9 * 2 := by
      linear_combination 2 * hc - (3 * c_QCD - 2) * hhalf
    have hc2 : c_QCD = 2 := eq_of_mul_eq_mul_pos_left h9 hc_mul
    have hk2 : C_KSVZ = -2 := by linarith only [hksvz, hc2]
    have hd2 : 3 * C_DFSZ = 2 := by linarith only [hdfsz, hc2]
    have hpow9 : C_KSVZ ^ 2 = 9 * C_DFSZ ^ 2 := by
      linear_combination (C_KSVZ - 2) * hk2 - (3 * C_DFSZ + 2) * hd2
    exact ⟨hc2, hk2, hd2, hpow9⟩

/-- Theorem 6 (NLO ChPT Exact `324 : 49` KSVZ-to-DFSZ Haloscope Power Lock):
At NLO ChPT `100 * c_NLO = 192` (`c_NLO = 1.92`), KSVZ `C_KSVZ = -c_NLO`, and DFSZ
`3 * C_DFSZ = 8 - 3 * c_NLO`:
1. `49 * C_KSVZ^2 = 324 * C_DFSZ^2` (exact `324/49 = (18/7)^2 ≈ 6.6122` power ratio), and
2. `6 * C_DFSZ^2 < C_KSVZ^2 ∧ C_KSVZ^2 < 7 * C_DFSZ^2`. -/
theorem nlo_ksvz_dfsz_324_over_49_haloscope_power_lock
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c_NLO C_KSVZ C_DFSZ : R)
    (hc : 100 * c_NLO = 192)
    (hksvz : C_KSVZ = -c_NLO)
    (hdfsz : 3 * C_DFSZ = 8 - 3 * c_NLO) :
    (49 * C_KSVZ ^ 2 = 324 * C_DFSZ ^ 2) ∧
    (6 * C_DFSZ ^ 2 < C_KSVZ ^ 2 ∧ C_KSVZ ^ 2 < 7 * C_DFSZ ^ 2) := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have h300 : (0 : R) < 300 := by linarith only [h1]
  have h49 : (0 : R) < 49 := by linarith only [h1]
  have hlin_mul : 300 * (7 * C_KSVZ + 18 * C_DFSZ) = 300 * 0 := by
    linear_combination 2100 * hksvz + 1800 * hdfsz - 75 * hc
  have hlin : 7 * C_KSVZ + 18 * C_DFSZ = 0 := eq_of_mul_eq_mul_pos_left h300 hlin_mul
  have hpow : 49 * C_KSVZ ^ 2 = 324 * C_DFSZ ^ 2 := by
    linear_combination (7 * C_KSVZ - 18 * C_DFSZ) * hlin
  have hdfsz_num : 300 * C_DFSZ = 224 := by
    linear_combination 100 * hdfsz - 3 * hc
  have hdfsz_pos : 0 < C_DFSZ := by
    have h224 : (0 : R) < 224 := by linarith only [h1]
    have h0 : (300 : R) * 0 = 0 := by ring
    exact lt_of_mul_lt_mul_pos_left h300 (by linarith only [hdfsz_num, h224, h0])
  have hdfsz_sq_pos : 0 < C_DFSZ ^ 2 := by
    have hp := mul_pos hdfsz_pos hdfsz_pos
    have hid : C_DFSZ ^ 2 = C_DFSZ * C_DFSZ := by ring
    linarith only [hp, hid]
  have hgt6 : 6 * C_DFSZ ^ 2 < C_KSVZ ^ 2 := by
    have hdiff : 49 * (C_KSVZ ^ 2 - 6 * C_DFSZ ^ 2) = 30 * C_DFSZ ^ 2 := by
      linear_combination hpow
    have hrhs : 0 < 30 * C_DFSZ ^ 2 := by linarith only [hdfsz_sq_pos]
    have h0 : (49 : R) * 0 = 0 := by ring
    have hsub : 0 < C_KSVZ ^ 2 - 6 * C_DFSZ ^ 2 :=
      lt_of_mul_lt_mul_pos_left h49 (by linarith only [hdiff, hrhs, h0])
    linarith only [hsub]
  have hlt7 : C_KSVZ ^ 2 < 7 * C_DFSZ ^ 2 := by
    have hdiff : 49 * (7 * C_DFSZ ^ 2 - C_KSVZ ^ 2) = 19 * C_DFSZ ^ 2 := by
      linear_combination -hpow
    have hrhs : 0 < 19 * C_DFSZ ^ 2 := by linarith only [hdfsz_sq_pos]
    have h0 : (49 : R) * 0 = 0 := by ring
    have hsub : 0 < 7 * C_DFSZ ^ 2 - C_KSVZ ^ 2 :=
      lt_of_mul_lt_mul_pos_left h49 (by linarith only [hdiff, hrhs, h0])
    linarith only [hsub]
  exact ⟨hpow, hgt6, hlt7⟩

end QOU.StandardModel.QCDAxionMassThetaPotentialAndKSVZDFSZBridge
