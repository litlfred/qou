/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Double-Beta Decay (`2νββ` / `0νββ`) Fourth-Power Axial Quenching & Discovery-Window Laws

Pure ring-first Stage-`T2` formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `ℝ`/`ℂ`/`ℚ`, `0` field-division hypotheses,
`0` `Matrix`, `0` `Classical`, `0` `by_contra`, `0 sorry`, `0` custom axioms, `0` global
instances, `fake_retirements = 0`).

## Main Results

1. **§1 Fourth-Power Algebraic Factorization & Strict Monotonicity:**
   - `fourth_power_sub_factorization`: `b^4 - a^4 = (b - a) * (b + a) * (b^2 + a^2)`.
   - `fourth_power_strict_mono_pos` & `fourth_power_inverse_strict_antimono`:
     strict monotonicity of `x ↦ x^4` on `x > 0` and strict half-life lengthening under
     axial quenching `0 < a < b`.
2. **§2 Pure-QOU Triple-Identity Fourth-Power Quenching (`Q1 = [3]_q / [2]_q^2 = 1 - s4^2`)
   and Surface-vs-Bulk Hierarchy:**
   - `q_bulk_fourth_power_triple_identity`: cleared polynomial equivalence
     `q2^8 * (1 - s4^2)^4 = q3^4` and cleared half-life lengthening
     `q3^4 * T_quenched = q2^8 * T_bare`.
   - `q_surf_fourth_power_cleared_identity`: cleared surface midpoint fourth-power law
     `16 * q2^8 * qSurf^4 = (q2^2 + q3)^4`.
   - `double_beta_fourth_power_quenching_hierarchy`: for `2 < q2`,
     `81 / 256 < qBulk^4 < qSurf^4 < 1`, `qBulk2^4 < qBulk^4`, and the exact inverse
     half-life lengthening ordering
     `T0 < T_surf < T_bulk < (256 / 81) * T0` and `T_bulk < T_bulk2`.
3. **§3 Cleared `0νββ` Majorana Master Law, Universal Isotope Cancellation, `2ν/0ν` Axial
   Cancellation, and Discovery-Window Envelope Monotonicity:**
   - `zeronu_quenching_half_life_lengthening_cleared`: exact cleared `q^4 * T_q = T_bare`.
   - `zeronu_isotope_ratio_cancellation_with_gA`: simultaneous cancellation of
     `(g_A^eff)^4` and `m_ββ^2` across two isotopes (`T1 * G1 * M1^2 = T2 * G2 * M2^2`).
   - `twonu_over_zeronu_gA4_cancellation`: exact `2ν/0ν` ratio law showing `(g_A^eff)^4`
     cancels identically at equal quenching (`r = 1`), while momentum-transfer mismatch
     `gA_0 = r * gA_2` enters strictly as `r^4`.
   - `zeronu_envelope_monotonicity`: exact `[M_lo, M_hi] × [m_lo, m_hi]` half-life bracket.
4. **§4 Honest Non-Retirement Premises (`fake_retirements = 0`):**
   - `DoubleBetaQuenchingPremise` and `ZeroNuNMEAndPhaseSpacePremise` (zero global
     instances), keeping `qou-d0g1`–`qou-d0g4` explicitly OPEN and quarantining Tier-2
     continuum NMEs and phase-space factors (`G_{2ν}`, `G_{0ν}`) from Tier-1 QOU algebra.
-/

namespace QOU.StandardModel.DoubleBetaFourthPowerQuenchingAnd0nuDiscoveryBridge

/-! ### §1. Fourth-Power Algebraic Factorization & Strict Monotonicity -/

section FourthPowerOrder

/-- Exact quartic difference factorization over any commutative ring. -/
theorem fourth_power_sub_factorization {R : Type*} [CommRing R] (a b : R) :
    b ^ 4 - a ^ 4 = (b - a) * (b + a) * (b ^ 2 + a ^ 2) := by
  ring

/-- Strict monotonicity of the fourth power on positive elements of a strict ordered ring. -/
theorem fourth_power_strict_mono_pos {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {a b : R} (ha : 0 < a) (hab : a < b) :
    a ^ 4 < b ^ 4 := by
  have hb : 0 < b := lt_trans ha hab
  have h1 : 0 < b - a := sub_pos.mpr hab
  have h2 : 0 < b + a := add_pos hb ha
  have h3 : 0 < b ^ 2 + a ^ 2 := by positivity
  have hdiff : 0 < b ^ 4 - a ^ 4 := by
    rw [fourth_power_sub_factorization]
    exact mul_pos (mul_pos h1 h2) h3
  linarith

/-- Weak monotonicity of the fourth power on non-negative elements. -/
theorem fourth_power_mono_nonneg {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {a b : R} (ha : 0 ≤ a) (hab : a ≤ b) :
    a ^ 4 ≤ b ^ 4 := by
  have hb : 0 ≤ b := le_trans ha hab
  have h1 : 0 ≤ b - a := sub_nonneg.mpr hab
  have h2 : 0 ≤ b + a := add_nonneg hb ha
  have h3 : 0 ≤ b ^ 2 + a ^ 2 := by positivity
  have hdiff : 0 ≤ b ^ 4 - a ^ 4 := by
    rw [fourth_power_sub_factorization]
    exact mul_nonneg (mul_nonneg h1 h2) h3
  linarith

/-- Cleared inverse-fourth-power strict antimonotonicity: if `0 < a < b` and
`a^4 * T_a = b^4 * T_b` with `0 < T_b`, then `T_b < T_a` (axial quenching strictly
lengthens both `2νββ` and `0νββ` half-lives). -/
theorem fourth_power_inverse_strict_antimono {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {a b Ta Tb : R}
    (ha : 0 < a) (hab : a < b) (hTb : 0 < Tb)
    (hcons : a ^ 4 * Ta = b ^ 4 * Tb) :
    Tb < Ta := by
  have h4 : a ^ 4 < b ^ 4 := fourth_power_strict_mono_pos ha hab
  have ha4 : 0 < a ^ 4 := by positivity
  have hprod : a ^ 4 * Tb < b ^ 4 * Tb := mul_lt_mul_of_pos_right h4 hTb
  have hcmp : a ^ 4 * Tb < a ^ 4 * Ta := by rwa [← hcons] at hprod
  exact (mul_lt_mul_iff_right₀ ha4).mp hcmp

end FourthPowerOrder

/-! ### §2. Pure-QOU Triple-Identity Fourth-Power Quenching & Surface-vs-Bulk Hierarchy -/

section TripleIdentityQuenching

/-- Exact cleared polynomial fourth-power identity for QOU's bulk FCC / Jones–Wenzl
quenching factor `Q_1 = [3]_q / [2]_q^2 = 1 - s_4^2` (`s_4 = 1/[2]_q`, `[3]_q + 1 = [2]_q^2`). -/
theorem q_bulk_fourth_power_triple_identity {R : Type*} [CommRing R]
    (q2 q3 s4 : R) (hs4 : q2 * s4 = 1) (hq3 : q3 + 1 = q2 ^ 2) :
    q2 ^ 8 * (1 - s4 ^ 2) ^ 4 = q3 ^ 4 ∧
      (q3 + 1) ^ 4 * (1 - s4 ^ 2) ^ 4 = q3 ^ 4 := by
  have hlin : q2 ^ 2 * (1 - s4 ^ 2) = q3 := by
    linear_combination -hq3 - (q2 * s4 + 1) * hs4
  constructor
  · calc
      q2 ^ 8 * (1 - s4 ^ 2) ^ 4 = (q2 ^ 2 * (1 - s4 ^ 2)) ^ 4 := by ring
      _ = q3 ^ 4 := by rw [hlin]
  · rw [hq3]
    calc
      (q2 ^ 2) ^ 4 * (1 - s4 ^ 2) ^ 4 = (q2 ^ 2 * (1 - s4 ^ 2)) ^ 4 := by ring
      _ = q3 ^ 4 := by rw [hlin]

/-- Cleared half-life lengthening identity under bulk FCC/JW quenching `Q_1 = [3]_q / [2]_q^2`:
if `(1 - s_4^2)^4 * T_quenched = T_bare`, then `q_3^4 * T_quenched = q_2^8 * T_bare`. -/
theorem q_bulk_half_life_lengthening_cleared {R : Type*} [CommRing R]
    (q2 q3 s4 Tbare Tquenched : R)
    (hs4 : q2 * s4 = 1) (hq3 : q3 + 1 = q2 ^ 2)
    (hrate : (1 - s4 ^ 2) ^ 4 * Tquenched = Tbare) :
    q3 ^ 4 * Tquenched = q2 ^ 8 * Tbare := by
  have h := (q_bulk_fourth_power_triple_identity q2 q3 s4 hs4 hq3).1
  calc
    q3 ^ 4 * Tquenched = q2 ^ 8 * (1 - s4 ^ 2) ^ 4 * Tquenched := by rw [← h]
    _ = q2 ^ 8 * ((1 - s4 ^ 2) ^ 4 * Tquenched) := by ring
    _ = q2 ^ 8 * Tbare := by rw [hrate]

/-- Cleared fourth-power identity for the surface FCC midpoint quenching factor
`q_surf = 1 - s_4^2 / 2 = (1 + Q_1) / 2`. -/
theorem q_surf_fourth_power_cleared_identity {R : Type*} [CommRing R]
    (q2 q3 s4 qSurf : R)
    (hs4 : q2 * s4 = 1) (hq3 : q3 + 1 = q2 ^ 2)
    (hsurf : 2 * qSurf = 2 - s4 ^ 2) :
    16 * q2 ^ 8 * qSurf ^ 4 = (q2 ^ 2 + q3) ^ 4 := by
  have hlin : 2 * q2 ^ 2 * qSurf = q2 ^ 2 + q3 := by
    linear_combination q2 ^ 2 * hsurf - hq3 - (q2 * s4 + 1) * hs4
  calc
    16 * q2 ^ 8 * qSurf ^ 4 = (2 * q2 ^ 2 * qSurf) ^ 4 := by ring
    _ = (q2 ^ 2 + q3) ^ 4 := by rw [hlin]

/-- Exact cleared surface-vs-bulk fourth-power double-beta quenching hierarchy for any
`q_2 > 2` (satisfied by QOU's proton anchor `[2]_{q_0} = 2.0108968... > 2`):
1. `81 < 256 * qBulk^4` (i.e. `(3/4)^4 < Q_1^4`),
2. `0 < qBulk2^4 < qBulk^4 < qSurf^4 < 1`,
3. Cleared half-life lengthening ordering:
   `T0 < T_surf < T_bulk`, `81 * T_bulk < 256 * T0`, and `T_bulk < T_bulk2`. -/
theorem double_beta_fourth_power_quenching_hierarchy {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    {q2 s4 qBulk qSurf qBulk2 T0 Tsurf Tbulk Tbulk2 : R}
    (hq2 : 2 < q2)
    (hs4 : q2 * s4 = 1)
    (hbulk : qBulk = 1 - s4 ^ 2)
    (hsurf : 2 * qSurf = 2 - s4 ^ 2)
    (hbulk2 : qBulk2 = qBulk ^ 2)
    (hT0 : 0 < T0)
    (hrSurf : qSurf ^ 4 * Tsurf = T0)
    (hrBulk : qBulk ^ 4 * Tbulk = T0)
    (hrBulk2 : qBulk2 ^ 4 * Tbulk2 = T0) :
    81 < 256 * qBulk ^ 4 ∧
      0 < qBulk2 ^ 4 ∧
      qBulk2 ^ 4 < qBulk ^ 4 ∧
      qBulk ^ 4 < qSurf ^ 4 ∧
      qSurf ^ 4 < 1 ∧
      T0 < Tsurf ∧
      Tsurf < Tbulk ∧
      81 * Tbulk < 256 * T0 ∧
      Tbulk < Tbulk2 := by
  have hq2pos : 0 < q2 := by linarith
  have hs4pos : 0 < s4 := pos_of_mul_pos_right (by rw [hs4]; norm_num) (le_of_lt hq2pos)
  have h2s4 : 2 * s4 < 1 := by
    have hmul : 2 * s4 < q2 * s4 := mul_lt_mul_of_pos_right hq2 hs4pos
    linarith
  have h4s4sq : 4 * s4 ^ 2 < 1 := by
    have h2pos : 0 < 2 * s4 := by linarith
    have hsq : (2 * s4) ^ 2 < 1 ^ 2 := by nlinarith
    linarith
  have hs4sq_pos : 0 < s4 ^ 2 := by positivity
  -- Linear hierarchy: 3/4 < qBulk < qSurf < 1 and 0 < qBulk2 < qBulk
  have h3lt4qb : 3 < 4 * qBulk := by linarith
  have hqb_pos : 0 < qBulk := by linarith
  have hqb_lt_qs : qBulk < qSurf := by linarith
  have hqs_lt_1 : qSurf < 1 := by linarith
  have hqs_pos : 0 < qSurf := lt_trans hqb_pos hqb_lt_qs
  have hqb_lt_1 : qBulk < 1 := lt_trans hqb_lt_qs hqs_lt_1
  have hqb2_pos : 0 < qBulk2 := by rw [hbulk2]; positivity
  have hqb2_lt_qb : qBulk2 < qBulk := by
    rw [hbulk2]
    nlinarith
  -- Fourth-power hierarchy
  have h81 : 81 < 256 * qBulk ^ 4 := by
    have h4 : (3 : R) ^ 4 < (4 * qBulk) ^ 4 :=
      fourth_power_strict_mono_pos (by norm_num) h3lt4qb
    have hnorm : (3 : R) ^ 4 = 81 := by norm_num
    have hnorm4 : (4 * qBulk) ^ 4 = 256 * qBulk ^ 4 := by ring
    linarith
  have hqb2_4_pos : 0 < qBulk2 ^ 4 := by positivity
  have hqb2_4_lt_qb4 : qBulk2 ^ 4 < qBulk ^ 4 :=
    fourth_power_strict_mono_pos hqb2_pos hqb2_lt_qb
  have hqb4_lt_qs4 : qBulk ^ 4 < qSurf ^ 4 :=
    fourth_power_strict_mono_pos hqb_pos hqb_lt_qs
  have hqs4_lt_1 : qSurf ^ 4 < 1 := by
    have h := fourth_power_strict_mono_pos hqs_pos hqs_lt_1
    simpa using h
  -- Positivity of half-lives
  have hqb4_pos : 0 < qBulk ^ 4 := by positivity
  have hqs4_pos : 0 < qSurf ^ 4 := by positivity
  have hTsurf_pos : 0 < Tsurf := pos_of_mul_pos_right (by rw [hrSurf]; exact hT0) (le_of_lt hqs4_pos)
  have hTbulk_pos : 0 < Tbulk := pos_of_mul_pos_right (by rw [hrBulk]; exact hT0) (le_of_lt hqb4_pos)
  -- Inverse half-life lengthening ordering
  have hT0_lt_Tsurf : T0 < Tsurf :=
    fourth_power_inverse_strict_antimono hqs_pos hqs_lt_1 hT0 (by simpa using hrSurf)
  have hTsurf_lt_Tbulk : Tsurf < Tbulk :=
    fourth_power_inverse_strict_antimono hqb_pos hqb_lt_qs hTsurf_pos (by rw [hrBulk, hrSurf])
  have h81_Tbulk : 81 * Tbulk < 256 * T0 := by
    have hmul : 81 * Tbulk < 256 * qBulk ^ 4 * Tbulk :=
      mul_lt_mul_of_pos_right h81 hTbulk_pos
    have hrw : 256 * qBulk ^ 4 * Tbulk = 256 * T0 := by
      calc
        256 * qBulk ^ 4 * Tbulk = 256 * (qBulk ^ 4 * Tbulk) := by ring
        _ = 256 * T0 := by rw [hrBulk]
    linarith
  have hTbulk_lt_Tbulk2 : Tbulk < Tbulk2 :=
    fourth_power_inverse_strict_antimono hqb2_pos hqb2_lt_qb hTbulk_pos (by rw [hrBulk2, hrBulk])
  exact ⟨h81, hqb2_4_pos, hqb2_4_lt_qb4, hqb4_lt_qs4, hqs4_lt_1,
    hT0_lt_Tsurf, hTsurf_lt_Tbulk, h81_Tbulk, hTbulk_lt_Tbulk2⟩

end TripleIdentityQuenching

/-! ### §3. Cleared `0νββ` Majorana Master Law & Universal Cancellation Theorems -/

section ZeroNuMasterLaws

/-- Cleared `0νββ` axial-quenching half-life ratio identity over any commutative ring:
replacing `g_A ↦ q * g_A` lengthens `T_{1/2}^{0ν}` by the exact quartic factor `q^{-4}`. -/
theorem zeronu_quenching_half_life_lengthening_cleared {R : Type*} [CommRing R]
    (Tbare Tq G0 gA q M0 mbb me : R)
    (hbare : Tbare * G0 * gA ^ 4 * M0 ^ 2 * mbb ^ 2 = me ^ 2)
    (hq : Tq * G0 * (q * gA) ^ 4 * M0 ^ 2 * mbb ^ 2 = me ^ 2) :
    (q ^ 4 * Tq - Tbare) * (G0 * gA ^ 4 * M0 ^ 2 * mbb ^ 2) = 0 := by
  linear_combination hq - hbare

/-- Strict-ordered-ring cancellation corollary: for strictly positive `(G_0, g_A, M_0, m_ββ)`,
`q^4 * T_q = T_bare`. -/
theorem zeronu_quenching_half_life_lengthening_eq {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    {Tbare Tq G0 gA q M0 mbb me : R}
    (hG0 : 0 < G0) (hgA : 0 < gA) (hM0 : 0 < M0) (hmbb : 0 < mbb)
    (hbare : Tbare * G0 * gA ^ 4 * M0 ^ 2 * mbb ^ 2 = me ^ 2)
    (hq : Tq * G0 * (q * gA) ^ 4 * M0 ^ 2 * mbb ^ 2 = me ^ 2) :
    q ^ 4 * Tq = Tbare := by
  have hzero := zeronu_quenching_half_life_lengthening_cleared Tbare Tq G0 gA q M0 mbb me hbare hq
  have hpos : 0 < G0 * gA ^ 4 * M0 ^ 2 * mbb ^ 2 := by positivity
  have hne : G0 * gA ^ 4 * M0 ^ 2 * mbb ^ 2 ≠ 0 := ne_of_gt hpos
  have hdiff : q ^ 4 * Tq - Tbare = 0 := (mul_eq_zero.mp hzero).resolve_right hne
  exact sub_eq_zero.mp hdiff

/-- Universal isotope-ratio cancellation with explicit `(g_A^eff)^4` over any commutative ring:
for two isotopes `(1, 2)` sharing universal `g_A^eff` and `m_ββ`, BOTH `(g_A^eff)^4` and
`m_ββ^2` cancel simultaneously from `T_1 * G_1 * M_1^2 = T_2 * G_2 * M_2^2`. -/
theorem zeronu_isotope_ratio_cancellation_with_gA {R : Type*} [CommRing R]
    (T1 G1 M1 T2 G2 M2 gAeff mbb me : R)
    (h1 : T1 * G1 * gAeff ^ 4 * M1 ^ 2 * mbb ^ 2 = me ^ 2)
    (h2 : T2 * G2 * gAeff ^ 4 * M2 ^ 2 * mbb ^ 2 = me ^ 2) :
    (T1 * G1 * M1 ^ 2 - T2 * G2 * M2 ^ 2) * (gAeff ^ 4 * mbb ^ 2) = 0 := by
  linear_combination h1 - h2

/-- Strict-ordered-ring isotope-ratio equality `T_1 * G_1 * M_1^2 = T_2 * G_2 * M_2^2`. -/
theorem zeronu_isotope_ratio_eq_with_gA {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    {T1 G1 M1 T2 G2 M2 gAeff mbb me : R}
    (hgA : 0 < gAeff) (hmbb : 0 < mbb)
    (h1 : T1 * G1 * gAeff ^ 4 * M1 ^ 2 * mbb ^ 2 = me ^ 2)
    (h2 : T2 * G2 * gAeff ^ 4 * M2 ^ 2 * mbb ^ 2 = me ^ 2) :
    T1 * G1 * M1 ^ 2 = T2 * G2 * M2 ^ 2 := by
  have hzero := zeronu_isotope_ratio_cancellation_with_gA T1 G1 M1 T2 G2 M2 gAeff mbb me h1 h2
  have hpos : 0 < gAeff ^ 4 * mbb ^ 2 := by positivity
  have hdiff : T1 * G1 * M1 ^ 2 - T2 * G2 * M2 ^ 2 = 0 :=
    (mul_eq_zero.mp hzero).resolve_right (ne_of_gt hpos)
  exact sub_eq_zero.mp hdiff

/-- Exact cleared `2νββ / 0νββ` axial-coupling cancellation law over any commutative ring:
if `g_A^{0ν} = r * g_A^{2ν}` (where `r` parameterizes momentum-transfer quenching differences
between `q ~ 0` `2νββ` and `q ~ 100 MeV` `0νββ`), then
`r^4 * T_{0ν} * G_{0ν} * M_{0ν}^2 * m_ββ^2 = T_{2ν} * G_{2ν} * M_{2ν}^2 * m_e^2`.
At equal quenching (`r = 1`), `(g_A^eff)^4` cancels identically between `2νββ` and `0νββ`. -/
theorem twonu_over_zeronu_gA4_cancellation {R : Type*} [CommRing R]
    (T0 G0 M0 gA0 mbb me T2 G2 M2 gA2 r : R)
    (h0 : T0 * G0 * gA0 ^ 4 * M0 ^ 2 * mbb ^ 2 = me ^ 2)
    (h2 : T2 * G2 * gA2 ^ 4 * M2 ^ 2 = 1)
    (hr : gA0 = r * gA2) :
    (r ^ 4 * T0 * G0 * M0 ^ 2 * mbb ^ 2 - T2 * G2 * M2 ^ 2 * me ^ 2) * gA2 ^ 4 = 0 := by
  rw [hr] at h0
  linear_combination h0 - me ^ 2 * h2

/-- Strict-ordered-ring `2ν/0ν` equal-quenching (`r = 1`) axial-cancellation corollary. -/
theorem twonu_over_zeronu_equal_gA_eq {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    {T0 G0 M0 mbb me T2 G2 M2 gAeff : R}
    (hgA : 0 < gAeff)
    (h0 : T0 * G0 * gAeff ^ 4 * M0 ^ 2 * mbb ^ 2 = me ^ 2)
    (h2 : T2 * G2 * gAeff ^ 4 * M2 ^ 2 = 1) :
    T0 * G0 * M0 ^ 2 * mbb ^ 2 = T2 * G2 * M2 ^ 2 * me ^ 2 := by
  have hzero := twonu_over_zeronu_gA4_cancellation T0 G0 M0 gAeff mbb me T2 G2 M2 gAeff 1
    h0 h2 (by ring)
  have hpos : 0 < gAeff ^ 4 := by positivity
  have hdiff : 1 ^ 4 * T0 * G0 * M0 ^ 2 * mbb ^ 2 - T2 * G2 * M2 ^ 2 * me ^ 2 = 0 :=
    (mul_eq_zero.mp hzero).resolve_right (ne_of_gt hpos)
  linarith

/-- Exact `0νββ` discovery-window envelope monotonicity: for `0 < M_lo ≤ M ≤ M_hi` and
`0 < m_lo ≤ m ≤ m_hi`, the half-life `T` is bracketed by `T_short ≤ T ≤ T_long`. -/
theorem zeronu_envelope_monotonicity {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    {G0 gAeff me Mlo M Mhi mlo m mhi Tshort Tmid Tlong : R}
    (hG0 : 0 < G0) (hgA : 0 < gAeff)
    (hMlo : 0 < Mlo) (hM1 : Mlo ≤ M) (hM2 : M ≤ Mhi)
    (hmlo : 0 < mlo) (hm1 : mlo ≤ m) (hm2 : m ≤ mhi)
    (hTs_pos : 0 ≤ Tshort) (hTm_pos : 0 ≤ Tmid)
    (hshort : Tshort * G0 * gAeff ^ 4 * Mhi ^ 2 * mhi ^ 2 = me ^ 2)
    (hmid : Tmid * G0 * gAeff ^ 4 * M ^ 2 * m ^ 2 = me ^ 2)
    (hlong : Tlong * G0 * gAeff ^ 4 * Mlo ^ 2 * mlo ^ 2 = me ^ 2) :
    Tshort ≤ Tmid ∧ Tmid ≤ Tlong := by
  have hMpos : 0 < M := lt_of_lt_of_le hMlo hM1
  have hmpos : 0 < m := lt_of_lt_of_le hmlo hm1
  have hM1sq : Mlo ^ 2 ≤ M ^ 2 := by nlinarith
  have hM2sq : M ^ 2 ≤ Mhi ^ 2 := by nlinarith
  have hm1sq : mlo ^ 2 ≤ m ^ 2 := by nlinarith
  have hm2sq : m ^ 2 ≤ mhi ^ 2 := by nlinarith
  have hprod_lo : Mlo ^ 2 * mlo ^ 2 ≤ M ^ 2 * m ^ 2 :=
    mul_le_mul hM1sq hm1sq (by positivity) (by positivity)
  have hprod_hi : M ^ 2 * m ^ 2 ≤ Mhi ^ 2 * mhi ^ 2 :=
    mul_le_mul hM2sq hm2sq (by positivity) (by positivity)
  have hK : 0 < G0 * gAeff ^ 4 := by positivity
  have hdenom_mid : 0 < G0 * gAeff ^ 4 * M ^ 2 * m ^ 2 := by positivity
  have hdenom_lo : 0 < G0 * gAeff ^ 4 * Mlo ^ 2 * mlo ^ 2 := by positivity
  constructor
  · have hle : Tshort * (G0 * gAeff ^ 4 * M ^ 2 * m ^ 2) ≤
        Tshort * (G0 * gAeff ^ 4 * Mhi ^ 2 * mhi ^ 2) := by
      have hfac : G0 * gAeff ^ 4 * M ^ 2 * m ^ 2 ≤ G0 * gAeff ^ 4 * Mhi ^ 2 * mhi ^ 2 := by
        have := mul_le_mul_of_nonneg_left hprod_hi (le_of_lt hK)
        linarith
      exact mul_le_mul_of_nonneg_left hfac hTs_pos
    have hEq1 : Tshort * (G0 * gAeff ^ 4 * Mhi ^ 2 * mhi ^ 2) = me ^ 2 := by linarith
    have hEq2 : Tmid * (G0 * gAeff ^ 4 * M ^ 2 * m ^ 2) = me ^ 2 := by linarith
    have hcmp : Tshort * (G0 * gAeff ^ 4 * M ^ 2 * m ^ 2) ≤
        Tmid * (G0 * gAeff ^ 4 * M ^ 2 * m ^ 2) := by linarith
    exact (mul_le_mul_iff_left₀ hdenom_mid).mp hcmp
  · have hle : Tmid * (G0 * gAeff ^ 4 * Mlo ^ 2 * mlo ^ 2) ≤
        Tmid * (G0 * gAeff ^ 4 * M ^ 2 * m ^ 2) := by
      have hfac : G0 * gAeff ^ 4 * Mlo ^ 2 * mlo ^ 2 ≤ G0 * gAeff ^ 4 * M ^ 2 * m ^ 2 := by
        have := mul_le_mul_of_nonneg_left hprod_lo (le_of_lt hK)
        linarith
      exact mul_le_mul_of_nonneg_left hfac hTm_pos
    have hEq1 : Tmid * (G0 * gAeff ^ 4 * M ^ 2 * m ^ 2) = me ^ 2 := by linarith
    have hEq2 : Tlong * (G0 * gAeff ^ 4 * Mlo ^ 2 * mlo ^ 2) = me ^ 2 := by linarith
    have hcmp : Tmid * (G0 * gAeff ^ 4 * Mlo ^ 2 * mlo ^ 2) ≤
        Tlong * (G0 * gAeff ^ 4 * Mlo ^ 2 * mlo ^ 2) := by linarith
    exact (mul_le_mul_iff_left₀ hdenom_lo).mp hcmp

end ZeroNuMasterLaws

/-! ### §4. Zero-Global-Instance Honesty Premises (`fake_retirements = 0`) -/

/-- Explicit zero-global-instance premise recording that the microscopic many-body
derivation of in-medium `2νββ` / `0νββ` axial quenching (`qou-d0g4`, `qou-d0g1`) remains
OPEN and is NOT retired by this algebraic fourth-power bridge. -/
class DoubleBetaQuenchingPremise (R : Type*) [CommRing R] where
  q2 : R
  q3 : R
  s4 : R
  qBulk : R
  qSurf : R
  hs4_inv : q2 * s4 = 1
  hq3_id : q3 + 1 = q2 ^ 2
  hqBulk_def : qBulk = 1 - s4 ^ 2
  hqSurf_def : 2 * qSurf = 2 - s4 ^ 2

/-- Explicit zero-global-instance premise quarantining Tier-2 continuum double-beta
phase-space integrals (`G_{2ν}`, `G_{0ν}`) and nuclear matrix elements (`M^{2ν}`, `M^{0ν}`)
from Tier-1 QOU exact algebra (`fake_retirements = 0`). -/
class ZeroNuNMEAndPhaseSpacePremise (R : Type*) [CommRing R] where
  G0 : R
  M0 : R
  gAeff : R
  mbb : R
  me : R
  T0 : R
  master_law : T0 * G0 * gAeff ^ 4 * M0 ^ 2 * mbb ^ 2 = me ^ 2

/-- Packaging theorem: any `DoubleBetaQuenchingPremise` automatically satisfies the
cleared bulk and surface fourth-power identities. -/
theorem double_beta_quenching_premise_closure {R : Type*} [CommRing R]
    [P : DoubleBetaQuenchingPremise R] :
    P.q2 ^ 8 * P.qBulk ^ 4 = P.q3 ^ 4 ∧
      16 * P.q2 ^ 8 * P.qSurf ^ 4 = (P.q2 ^ 2 + P.q3) ^ 4 := by
  refine ⟨?_, ?_⟩
  · rw [P.hqBulk_def]
    exact (q_bulk_fourth_power_triple_identity P.q2 P.q3 P.s4 P.hs4_inv P.hq3_id).1
  · exact q_surf_fourth_power_cleared_identity P.q2 P.q3 P.s4 P.qSurf
      P.hs4_inv P.hq3_id P.hqSurf_def

end QOU.StandardModel.DoubleBetaFourthPowerQuenchingAnd0nuDiscoveryBridge
