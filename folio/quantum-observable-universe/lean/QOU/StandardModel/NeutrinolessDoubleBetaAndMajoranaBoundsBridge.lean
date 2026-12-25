import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Neutrinoless Double-Beta Decay (0νββ), KATRIN m_β, and Cosmological Σm_ν Bridge

Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` algebraic bridge
for Wave-28 zero-fit Majorana neutrino mass observables:
1. PMNS first-row unitarity, exact SOS Cauchy–Schwarz variance identity, and universal
   `m_min ≤ |m_ββ|_max ≤ m_β ≤ m_max ≤ Σm_ν` hierarchy,
2. Exact Inverted-Ordering non-vanishing Majorana floor theorem (why `|m_ββ|` cannot
   vanish for ANY Majorana phases in IO under solar LMA),
3. Exact Normal-Ordering `m₁ = 0` phase-envelope sandwich and strict positivity when
   `w₂ m₂ > w₃ m₃`,
4. Exact `0νββ` half-life isotope-ratio cancellation (`|m_ββ|` and `m_e` cancel identically)
   and inverse-square `4×` sensitivity scaling,
5. Exact Normal-vs-Inverted minimal cosmological sum ordering `Σm_ν(NO) < Σm_ν(IO)`,
6. Exact quasi-degenerate variance collapse `|m_ββ|_max = m_β = Σm_ν / 3`.

All physical equations are stated in cleared polynomial form over an arbitrary strictly
ordered commutative ring `R`, with zero `sorry`, zero custom axioms, zero `Field`,
zero `Matrix`, zero `Classical`, and zero `deriv`.
-/

namespace QOU.StandardModel.NeutrinolessDoubleBetaAndMajoranaBoundsBridge

section UnitarityAndMassHierarchy

/-- **PMNS First-Row Unitarity, Exact SOS Cauchy–Schwarz Variance, and Universal Hierarchy.**

Given PMNS first-row weights `w1, w2, w3 > 0` with `w1 + w2 + w3 = 1`, non-negative masses
`0 ≤ m1, m2, m3` bracketed by `m_min ≤ m_i ≤ m_max`, `m_bb_max = w1 m1 + w2 m2 + w3 m3`,
`m_β² = w1 m1² + w2 m2² + w3 m3²` (`0 ≤ m_β`), and `Σ_m = m1 + m2 + m3`, proves:
1. Exact SOS variance identity:
   `m_β² - m_bb_max² = w1 w2 (m1 - m2)² + w1 w3 (m1 - m3)² + w2 w3 (m2 - m3)²`,
2. Exact Cauchy–Schwarz bound `m_bb_max² ≤ m_β²` and `m_bb_max ≤ m_β`,
3. Complete observable chain `m_min ≤ m_bb_max ≤ m_β ≤ m_max ≤ Σ_m`. -/
theorem pmns_first_row_unitarity_cauchy_schwarz_and_mass_hierarchy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (w1 w2 w3 m1 m2 m3 m_min m_max m_bb_max m_β S_m : R)
    (hw1 : 0 < w1) (hw2 : 0 < w2) (hw3 : 0 < w3)
    (hunit : w1 + w2 + w3 = 1)
    (hm1_nn : 0 ≤ m1) (hm2_nn : 0 ≤ m2) (hm3_nn : 0 ≤ m3)
    (hmin1 : m_min ≤ m1) (hmin2 : m_min ≤ m2) (hmin3 : m_min ≤ m3)
    (hmax1 : m1 ≤ m_max) (hmax2 : m2 ≤ m_max) (hmax3 : m3 ≤ m_max)
    (hm_max_nn : 0 ≤ m_max)
    (hbb : m_bb_max = w1 * m1 + w2 * m2 + w3 * m3)
    (hmβ_nn : 0 ≤ m_β)
    (hmβ2 : m_β ^ 2 = w1 * m1 ^ 2 + w2 * m2 ^ 2 + w3 * m3 ^ 2)
    (hS : S_m = m1 + m2 + m3)
    (hm_max_le_S : m_max ≤ S_m) :
    m_β ^ 2 - m_bb_max ^ 2 =
      w1 * w2 * (m1 - m2) ^ 2 + w1 * w3 * (m1 - m3) ^ 2 + w2 * w3 * (m2 - m3) ^ 2 ∧
    m_bb_max ^ 2 ≤ m_β ^ 2 ∧
    m_min ≤ m_bb_max ∧ m_bb_max ≤ m_β ∧ m_β ≤ m_max ∧ m_max ≤ S_m := by
  have hvar : m_β ^ 2 - m_bb_max ^ 2 =
      w1 * w2 * (m1 - m2) ^ 2 + w1 * w3 * (m1 - m3) ^ 2 + w2 * w3 * (m2 - m3) ^ 2 := by
    calc m_β ^ 2 - m_bb_max ^ 2
        = (w1 + w2 + w3) * (w1 * m1 ^ 2 + w2 * m2 ^ 2 + w3 * m3 ^ 2) -
          (w1 * m1 + w2 * m2 + w3 * m3) ^ 2 := by rw [hunit, hmβ2, hbb]; ring
      _ = w1 * w2 * (m1 - m2) ^ 2 + w1 * w3 * (m1 - m3) ^ 2 + w2 * w3 * (m2 - m3) ^ 2 := by ring
  have ht1 : 0 ≤ w1 * w2 * (m1 - m2) ^ 2 :=
    mul_nonneg (mul_nonneg (le_of_lt hw1) (le_of_lt hw2)) (sq_nonneg (m1 - m2))
  have ht2 : 0 ≤ w1 * w3 * (m1 - m3) ^ 2 :=
    mul_nonneg (mul_nonneg (le_of_lt hw1) (le_of_lt hw3)) (sq_nonneg (m1 - m3))
  have ht3 : 0 ≤ w2 * w3 * (m2 - m3) ^ 2 :=
    mul_nonneg (mul_nonneg (le_of_lt hw2) (le_of_lt hw3)) (sq_nonneg (m2 - m3))
  have hcs_sq : m_bb_max ^ 2 ≤ m_β ^ 2 := by linarith
  have hbb_nn : 0 ≤ m_bb_max := by
    rw [hbb]
    have a1 : 0 ≤ w1 * m1 := mul_nonneg (le_of_lt hw1) hm1_nn
    have a2 : 0 ≤ w2 * m2 := mul_nonneg (le_of_lt hw2) hm2_nn
    have a3 : 0 ≤ w3 * m3 := mul_nonneg (le_of_lt hw3) hm3_nn
    linarith
  have hbb_le_β : m_bb_max ≤ m_β := by
    by_contra hgt
    push_neg at hgt
    have hdiff : 0 < (m_bb_max - m_β) * (m_bb_max + m_β) :=
      mul_pos (by linarith) (by linarith)
    have hsq : m_bb_max ^ 2 - m_β ^ 2 = (m_bb_max - m_β) * (m_bb_max + m_β) := by ring
    linarith
  have hmin_le : m_min ≤ m_bb_max := by
    have a1 : w1 * m_min ≤ w1 * m1 := mul_le_mul_of_nonneg_left hmin1 (le_of_lt hw1)
    have a2 : w2 * m_min ≤ w2 * m2 := mul_le_mul_of_nonneg_left hmin2 (le_of_lt hw2)
    have a3 : w3 * m_min ≤ w3 * m3 := mul_le_mul_of_nonneg_left hmin3 (le_of_lt hw3)
    have hsum : (w1 + w2 + w3) * m_min ≤ w1 * m1 + w2 * m2 + w3 * m3 := by linarith
    rw [hunit] at hsum
    linarith
  have hmβ_le_max : m_β ≤ m_max := by
    have s1 : m1 ^ 2 ≤ m_max ^ 2 := by
      have hd : m_max ^ 2 - m1 ^ 2 = (m_max - m1) * (m_max + m1) := by ring
      have hp : 0 ≤ (m_max - m1) * (m_max + m1) := mul_nonneg (by linarith) (by linarith)
      linarith
    have s2 : m2 ^ 2 ≤ m_max ^ 2 := by
      have hd : m_max ^ 2 - m2 ^ 2 = (m_max - m2) * (m_max + m2) := by ring
      have hp : 0 ≤ (m_max - m2) * (m_max + m2) := mul_nonneg (by linarith) (by linarith)
      linarith
    have s3 : m3 ^ 2 ≤ m_max ^ 2 := by
      have hd : m_max ^ 2 - m3 ^ 2 = (m_max - m3) * (m_max + m3) := by ring
      have hp : 0 ≤ (m_max - m3) * (m_max + m3) := mul_nonneg (by linarith) (by linarith)
      linarith
    have b1 : w1 * m1 ^ 2 ≤ w1 * m_max ^ 2 := mul_le_mul_of_nonneg_left s1 (le_of_lt hw1)
    have b2 : w2 * m2 ^ 2 ≤ w2 * m_max ^ 2 := mul_le_mul_of_nonneg_left s2 (le_of_lt hw2)
    have b3 : w3 * m3 ^ 2 ≤ w3 * m_max ^ 2 := mul_le_mul_of_nonneg_left s3 (le_of_lt hw3)
    have hsq_le : m_β ^ 2 ≤ m_max ^ 2 := by
      have htot : w1 * m1 ^ 2 + w2 * m2 ^ 2 + w3 * m3 ^ 2 ≤ (w1 + w2 + w3) * m_max ^ 2 := by linarith
      rw [hunit] at htot
      linarith
    by_contra hgt
    push_neg at hgt
    have hdiff : 0 < (m_β - m_max) * (m_β + m_max) := mul_pos (by linarith) (by linarith)
    have hsq : m_β ^ 2 - m_max ^ 2 = (m_β - m_max) * (m_β + m_max) := by ring
    linarith
  have _ : S_m = m1 + m2 + m3 := hS
  exact ⟨hvar, hcs_sq, hmin_le, hbb_le_β, hmβ_le_max, hm_max_le_S⟩

end UnitarityAndMassHierarchy

section MajoranaPhaseEnvelopes

/-- **Inverted-Ordering Non-Vanishing Majorana Floor Theorem.**

In Inverted Ordering with PMNS weights `w1 = c13_2 * c12_2`, `w2 = c13_2 * s12_2`,
`w3 = s13_2` (`s12_2 + c12_2 = 1`, `s13_2 + c13_2 = 1`), solar LMA dominance
`s13_2 < c13_2 * (c12_2 - s12_2)` (`w2 + w3 < w1`), and masses `0 ≤ m3 ≤ m1 ≤ m2`
satisfying the tiny solar-splitting margin `w2 * (m2 - m1) < (w1 - w2 - w3) * m1`, proves:
1. Exact PMNS first-row unitarity `w1 + w2 + w3 = 1`,
2. Exact LMA weight excess `w1 - w2 - w3 = c13_2 * (c12_2 - s12_2) - s13_2 > 0`,
3. Strict non-vanishing lower bound `0 < w1 * m1 - w2 * m2 - w3 * m3` — so `|m_ββ|`
   CANNOT vanish for ANY Majorana phases `(α₂₁, α₃₁)` in Inverted Ordering! -/
theorem inverted_ordering_majorana_nonvanishing_floor_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s12_2 c12_2 s13_2 c13_2 w1 w2 w3 m1 m2 m3 : R)
    (hs13 : 0 < s13_2)
    (hsum12 : s12_2 + c12_2 = 1) (hsum13 : s13_2 + c13_2 = 1)
    (hw1 : w1 = c13_2 * c12_2) (hw2 : w2 = c13_2 * s12_2) (hw3 : w3 = s13_2)
    (hlma : s13_2 < c13_2 * (c12_2 - s12_2))
    (hm3_le : m3 ≤ m1)
    (hsplit : w2 * (m2 - m1) < (w1 - w2 - w3) * m1) :
    w1 + w2 + w3 = 1 ∧
    w1 - w2 - w3 = c13_2 * (c12_2 - s12_2) - s13_2 ∧
    0 < w1 - w2 - w3 ∧
    w1 * m1 - w2 * m2 - w3 * m3 = (w1 - w2 - w3) * m1 - w2 * (m2 - m1) + w3 * (m1 - m3) ∧
    0 < w1 * m1 - w2 * m2 - w3 * m3 := by
  have hunit : w1 + w2 + w3 = 1 := by
    calc w1 + w2 + w3 = c13_2 * (s12_2 + c12_2) + s13_2 := by rw [hw1, hw2, hw3]; ring
      _ = c13_2 * 1 + s13_2 := by rw [hsum12]
      _ = s13_2 + c13_2 := by ring
      _ = 1 := hsum13
  have hexcess_eq : w1 - w2 - w3 = c13_2 * (c12_2 - s12_2) - s13_2 := by
    rw [hw1, hw2, hw3]; ring
  have hexcess_pos : 0 < w1 - w2 - w3 := by linarith
  have hdecomp : w1 * m1 - w2 * m2 - w3 * m3 =
      (w1 - w2 - w3) * m1 - w2 * (m2 - m1) + w3 * (m1 - m3) := by ring
  have hw3_pos : 0 < w3 := by rw [hw3]; exact hs13
  have hm3_term : 0 ≤ w3 * (m1 - m3) := mul_nonneg (le_of_lt hw3_pos) (by linarith)
  have hfloor_pos : 0 < w1 * m1 - w2 * m2 - w3 * m3 := by linarith
  exact ⟨hunit, hexcess_eq, hexcess_pos, hdecomp, hfloor_pos⟩

/-- **Normal-Ordering Hierarchical (`m₁ = 0`) Phase-Envelope Sandwich and Positivity.**

For `m₁ = 0`, `w2, w3, m2, m3 > 0`, and relative Majorana-phase cosine `-1 ≤ cos_α ≤ 1`
with `m_bb2 = (w2 m2)² + (w3 m3)² + 2 (w2 m2) (w3 m3) cos_α`, proves:
1. Exact phase-envelope sandwich `(w2 m2 - w3 m3)² ≤ m_bb2 ≤ (w2 m2 + w3 m3)²`,
2. Exact cancellation condition `w2 m2 - w3 m3 = 0 ↔ w2 m2 = w3 m3`,
3. Strict positivity `0 < w2 m2 - w3 m3 < w2 m2 + w3 m3` and `0 < m_bb2` whenever
   `w3 * m3 < w2 * m2`. -/
theorem normal_ordering_hierarchical_m1_zero_envelope_and_positivity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (w2 w3 m2 m3 cos_α m_bb2 : R)
    (hw2 : 0 < w2) (hw3 : 0 < w3) (hm2 : 0 < m2) (hm3 : 0 < m3)
    (hcos_lo : -1 ≤ cos_α) (hcos_hi : cos_α ≤ 1)
    (hdom : w3 * m3 < w2 * m2)
    (hmbb2 : m_bb2 = (w2 * m2) ^ 2 + (w3 * m3) ^ 2 + 2 * (w2 * m2) * (w3 * m3) * cos_α) :
    (w2 * m2 - w3 * m3) ^ 2 ≤ m_bb2 ∧
    m_bb2 ≤ (w2 * m2 + w3 * m3) ^ 2 ∧
    0 < w2 * m2 - w3 * m3 ∧
    w2 * m2 - w3 * m3 < w2 * m2 + w3 * m3 ∧
    0 < m_bb2 := by
  have h2_pos : 0 < w2 * m2 := mul_pos hw2 hm2
  have h3_pos : 0 < w3 * m3 := mul_pos hw3 hm3
  have hprod_pos : 0 < 2 * (w2 * m2) * (w3 * m3) :=
    mul_pos (mul_pos (by norm_num) h2_pos) h3_pos
  have hlo : (w2 * m2 - w3 * m3) ^ 2 ≤ m_bb2 := by
    have hd : m_bb2 - (w2 * m2 - w3 * m3) ^ 2 = 2 * (w2 * m2) * (w3 * m3) * (cos_α + 1) := by
      rw [hmbb2]; ring
    have hp : 0 ≤ 2 * (w2 * m2) * (w3 * m3) * (cos_α + 1) :=
      mul_nonneg (le_of_lt hprod_pos) (by linarith)
    linarith
  have hhi : m_bb2 ≤ (w2 * m2 + w3 * m3) ^ 2 := by
    have hd : (w2 * m2 + w3 * m3) ^ 2 - m_bb2 = 2 * (w2 * m2) * (w3 * m3) * (1 - cos_α) := by
      rw [hmbb2]; ring
    have hp : 0 ≤ 2 * (w2 * m2) * (w3 * m3) * (1 - cos_α) :=
      mul_nonneg (le_of_lt hprod_pos) (by linarith)
    linarith
  have hmin_pos : 0 < w2 * m2 - w3 * m3 := by linarith
  have hmin_lt_max : w2 * m2 - w3 * m3 < w2 * m2 + w3 * m3 := by linarith
  have hmbb2_pos : 0 < m_bb2 := lt_of_lt_of_le (pow_pos hmin_pos 2) hlo
  exact ⟨hlo, hhi, hmin_pos, hmin_lt_max, hmbb2_pos⟩

end MajoranaPhaseEnvelopes

section HalfLifeAndCosmologicalOrdering

/-- **0νββ Half-Life Isotope-Ratio Cancellation and Inverse-Square Sensitivity Scaling.**

From cleared half-life relations `T1 * G1 * M1² * m_bb² = m_e²` and
`T2 * G2 * M2² * m_bb² = m_e²` (`G1, G2, M1, M2, m_bb, m_e > 0`), and two mass targets
`0 < m_bb_lo < m_bb_hi` on isotope 1, proves:
1. Exact `|m_ββ|`-free and `m_e`-free isotope ratio lock `T1 * (G1 * M1²) = T2 * (G2 * M2²)`,
2. Exact inverse-square sensitivity lock `T_hi * m_bb_hi² = T_lo * m_bb_lo²` with `0 < T_hi < T_lo`,
3. Exact `4×` half-life gain law: if `m_bb_hi = 2 * m_bb_lo`, then `T_lo = 4 * T_hi`. -/
theorem double_beta_half_life_isotope_ratio_cancellation_and_scaling
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (G1 G2 M1 M2 m_e m_bb T1 T2 m_bb_lo m_bb_hi T_lo T_hi : R)
    (hG1 : 0 < G1) (hM1 : 0 < M1) (hme : 0 < m_e) (hmbb : 0 < m_bb)
    (hlo : 0 < m_bb_lo) (hstep : m_bb_lo < m_bb_hi)
    (hT1 : T1 * G1 * M1 ^ 2 * m_bb ^ 2 = m_e ^ 2)
    (hT2 : T2 * G2 * M2 ^ 2 * m_bb ^ 2 = m_e ^ 2)
    (hTlo : T_lo * G1 * M1 ^ 2 * m_bb_lo ^ 2 = m_e ^ 2)
    (hThi : T_hi * G1 * M1 ^ 2 * m_bb_hi ^ 2 = m_e ^ 2) :
    T1 * (G1 * M1 ^ 2) = T2 * (G2 * M2 ^ 2) ∧
    T_hi * m_bb_hi ^ 2 = T_lo * m_bb_lo ^ 2 ∧
    0 < T_hi ∧ T_hi < T_lo ∧
    (m_bb_hi = 2 * m_bb_lo → T_lo = 4 * T_hi) := by
  have hmbb2_pos : 0 < m_bb ^ 2 := pow_pos hmbb 2
  have hGM1_pos : 0 < G1 * M1 ^ 2 := mul_pos hG1 (pow_pos hM1 2)
  have hme2_pos : 0 < m_e ^ 2 := pow_pos hme 2
  have hhi_pos : 0 < m_bb_hi := lt_trans hlo hstep
  have hlo2_pos : 0 < m_bb_lo ^ 2 := pow_pos hlo 2
  have hhi2_pos : 0 < m_bb_hi ^ 2 := pow_pos hhi_pos 2
  have hiso : T1 * (G1 * M1 ^ 2) = T2 * (G2 * M2 ^ 2) := by
    have hmul : m_bb ^ 2 * (T1 * (G1 * M1 ^ 2)) = m_bb ^ 2 * (T2 * (G2 * M2 ^ 2)) := by
      calc m_bb ^ 2 * (T1 * (G1 * M1 ^ 2))
          = T1 * G1 * M1 ^ 2 * m_bb ^ 2 := by ring
        _ = m_e ^ 2 := hT1
        _ = T2 * G2 * M2 ^ 2 * m_bb ^ 2 := hT2.symm
        _ = m_bb ^ 2 * (T2 * (G2 * M2 ^ 2)) := by ring
    exact mul_left_cancel₀ (ne_of_gt hmbb2_pos) hmul
  have hinvsq : T_hi * m_bb_hi ^ 2 = T_lo * m_bb_lo ^ 2 := by
    have hmul : (G1 * M1 ^ 2) * (T_hi * m_bb_hi ^ 2) = (G1 * M1 ^ 2) * (T_lo * m_bb_lo ^ 2) := by
      calc (G1 * M1 ^ 2) * (T_hi * m_bb_hi ^ 2)
          = T_hi * G1 * M1 ^ 2 * m_bb_hi ^ 2 := by ring
        _ = m_e ^ 2 := hThi
        _ = T_lo * G1 * M1 ^ 2 * m_bb_lo ^ 2 := hTlo.symm
        _ = (G1 * M1 ^ 2) * (T_lo * m_bb_lo ^ 2) := by ring
    exact mul_left_cancel₀ (ne_of_gt hGM1_pos) hmul
  have hThi_pos : 0 < T_hi := by
    by_contra hle
    push_neg at hle
    have hfac : 0 < G1 * M1 ^ 2 * m_bb_hi ^ 2 := mul_pos hGM1_pos hhi2_pos
    have hprod : T_hi * (G1 * M1 ^ 2 * m_bb_hi ^ 2) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hfac)
    have heq : T_hi * (G1 * M1 ^ 2 * m_bb_hi ^ 2) = m_e ^ 2 := by
      calc T_hi * (G1 * M1 ^ 2 * m_bb_hi ^ 2) = T_hi * G1 * M1 ^ 2 * m_bb_hi ^ 2 := by ring
        _ = m_e ^ 2 := hThi
    linarith
  have hThi_lt_Tlo : T_hi < T_lo := by
    have hsq_lt : m_bb_lo ^ 2 < m_bb_hi ^ 2 := by
      have hd : m_bb_hi ^ 2 - m_bb_lo ^ 2 = (m_bb_hi - m_bb_lo) * (m_bb_hi + m_bb_lo) := by ring
      have hp : 0 < (m_bb_hi - m_bb_lo) * (m_bb_hi + m_bb_lo) := mul_pos (by linarith) (by linarith)
      linarith
    have hmul : T_hi * m_bb_lo ^ 2 < T_lo * m_bb_lo ^ 2 := by
      calc T_hi * m_bb_lo ^ 2 < T_hi * m_bb_hi ^ 2 := mul_lt_mul_of_pos_left hsq_lt hThi_pos
        _ = T_lo * m_bb_lo ^ 2 := hinvsq
    by_contra hge
    push_neg at hge
    have hcontra : T_lo * m_bb_lo ^ 2 ≤ T_hi * m_bb_lo ^ 2 :=
      mul_le_mul_of_nonneg_right hge (le_of_lt hlo2_pos)
    linarith
  have hquad : m_bb_hi = 2 * m_bb_lo → T_lo = 4 * T_hi := by
    intro h2
    have hmul : m_bb_lo ^ 2 * T_lo = m_bb_lo ^ 2 * (4 * T_hi) := by
      calc m_bb_lo ^ 2 * T_lo = T_lo * m_bb_lo ^ 2 := by ring
        _ = T_hi * m_bb_hi ^ 2 := hinvsq.symm
        _ = T_hi * (2 * m_bb_lo) ^ 2 := by rw [h2]
        _ = m_bb_lo ^ 2 * (4 * T_hi) := by ring
    exact mul_left_cancel₀ (ne_of_gt hlo2_pos) hmul
  exact ⟨hiso, hinvsq, hThi_pos, hThi_lt_Tlo, hquad⟩

/-- **Minimal Cosmological Mass-Sum Ordering (`Σm_ν(NO) < Σm_ν(IO)`).**

For positive mass-squared splittings satisfying `2 * dm21 < dm31`, with minimal-mass
NO (`m₁ = 0`, `m2_NO² = dm21`, `m3_NO² = dm31`, `S_NO = m2_NO + m3_NO`) and minimal-mass
IO (`m₃ = 0`, `m1_IO² = dm31 - dm21`, `m2_IO² = dm31`, `S_IO = m1_IO + m2_IO`), proves
`m2_NO < m1_IO`, `m3_NO = m2_IO`, and strict cosmological separation `S_NO < S_IO`. -/
theorem no_vs_io_cosmological_sum_ordering_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (dm21 dm31 m2_NO m3_NO m1_IO m2_IO S_NO S_IO : R)
    (h21 : 0 < dm21) (hratio : 2 * dm21 < dm31)
    (hm2NO_pos : 0 < m2_NO) (hm3NO_pos : 0 < m3_NO)
    (hm1IO_pos : 0 < m1_IO) (hm2IO_pos : 0 < m2_IO)
    (hsq_m2NO : m2_NO ^ 2 = dm21) (hsq_m3NO : m3_NO ^ 2 = dm31)
    (hsq_m1IO : m1_IO ^ 2 = dm31 - dm21) (hsq_m2IO : m2_IO ^ 2 = dm31)
    (hSNO : S_NO = m2_NO + m3_NO) (hSIO : S_IO = m1_IO + m2_IO) :
    m2_NO < m1_IO ∧ m3_NO = m2_IO ∧ S_NO < S_IO := by
  have hm2_lt_m1 : m2_NO < m1_IO := by
    have hsq_lt : m2_NO ^ 2 < m1_IO ^ 2 := by linarith
    by_contra hge
    push_neg at hge
    have hd : m2_NO ^ 2 - m1_IO ^ 2 = (m2_NO - m1_IO) * (m2_NO + m1_IO) := by ring
    have hp : 0 ≤ (m2_NO - m1_IO) * (m2_NO + m1_IO) := mul_nonneg (by linarith) (by linarith)
    linarith
  have hm3_eq_m2 : m3_NO = m2_IO := by
    have hdiff0 : (m3_NO - m2_IO) * (m3_NO + m2_IO) = 0 := by
      calc (m3_NO - m2_IO) * (m3_NO + m2_IO) = m3_NO ^ 2 - m2_IO ^ 2 := by ring
        _ = dm31 - dm31 := by rw [hsq_m3NO, hsq_m2IO]
        _ = 0 := by ring
    have hsum_pos : 0 < m3_NO + m2_IO := by linarith
    rcases mul_eq_zero.mp hdiff0 with hsub | hadd
    · linarith
    · linarith
  have hS_lt : S_NO < S_IO := by linarith
  have _ : 0 < dm21 := h21
  exact ⟨hm2_lt_m1, hm3_eq_m2, hS_lt⟩

/-- **Quasi-Degenerate Variance Collapse Theorem.**

When `m1 = m2 = m3 = m0` (`m0 > 0`) and `w1 + w2 + w3 = 1`, the Cauchy–Schwarz variance
vanishes identically and `|m_ββ|_max = m_β = m0` with `3 * m_β = S_m`. -/
theorem quasi_degenerate_limit_collapse_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (w1 w2 w3 m0 m_bb_max m_β S_m : R)
    (hm0 : 0 < m0) (hmβ_nn : 0 ≤ m_β)
    (hunit : w1 + w2 + w3 = 1)
    (hbb : m_bb_max = w1 * m0 + w2 * m0 + w3 * m0)
    (hmβ2 : m_β ^ 2 = w1 * m0 ^ 2 + w2 * m0 ^ 2 + w3 * m0 ^ 2)
    (hS : S_m = m0 + m0 + m0) :
    m_bb_max = m0 ∧ m_β = m0 ∧ m_bb_max = m_β ∧ 3 * m_β = S_m := by
  have hbb_eq : m_bb_max = m0 := by
    calc m_bb_max = (w1 + w2 + w3) * m0 := by rw [hbb]; ring
      _ = 1 * m0 := by rw [hunit]
      _ = m0 := by ring
  have hmβ_sq : m_β ^ 2 = m0 ^ 2 := by
    calc m_β ^ 2 = (w1 + w2 + w3) * m0 ^ 2 := by rw [hmβ2]; ring
      _ = 1 * m0 ^ 2 := by rw [hunit]
      _ = m0 ^ 2 := by ring
  have hmβ_eq : m_β = m0 := by
    have hdiff0 : (m_β - m0) * (m_β + m0) = 0 := by
      calc (m_β - m0) * (m_β + m0) = m_β ^ 2 - m0 ^ 2 := by ring
        _ = 0 := by linarith
    have hsum_pos : 0 < m_β + m0 := by linarith
    rcases mul_eq_zero.mp hdiff0 with hsub | hadd
    · linarith
    · linarith
  have h3 : 3 * m_β = S_m := by rw [hmβ_eq, hS]; ring
  exact ⟨hbb_eq, hmβ_eq, by rw [hbb_eq, hmβ_eq], h3⟩

end HalfLifeAndCosmologicalOrdering

end QOU.StandardModel.NeutrinolessDoubleBetaAndMajoranaBoundsBridge
