import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Gap #9 Wave-21: Purely Leptonic Pseudoscalar Meson Decays P^- -> l^- nubar_l
# Across All 6 Flavors (pi, K, D, D_s, B, B_c): Exact Chiral Helicity Suppression,
# Unique Rate Maximum at m_l^2 = M_P^2 / 3 & Universal f_P |V_{Qq}|-Free LFU Ratios

Pure Stage-T2 algebraic and order-theoretic theorems over arbitrary
`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(zero `[Field]`, zero `Real`/`Complex`/`Rat`, zero `sorry`, zero custom axioms).

Certifies:
1. Chiral helicity-suppression master profile `Phi(M_P, m_l) = m_l^2 * (M_P^2 - m_l^2)^2`:
   exact vanishing at `m_l = 0` (angular-momentum conservation forbids `J = 0` decay
   to an opposite-helicity massless pair) and at threshold `m_l = M_P`, strict
   positivity on `0 < m_l < M_P`.
2. Exact SOS unique maximum at `m_l^2 = M_P^2 / 3`:
   `4 - 27 x (1 - x)^2 = (1 - 3 x)^2 (4 - 3 x) >= 0` on `0 <= x <= 1`, with equality
   iff `3 x = 1` (and homogeneous form in `M_P^2, m_l^2`).
3. Exact cancellation of `G_F^2 |V_{Qq}|^2 f_P^2` in LFU ratios `R_{l1/l2}(P)`.
4. Strict monotonic decrease of `R_{e/mu}(P)` with meson mass:
   `m_e^2/m_mu^2 < R_{e/mu}(B_c) < R_{e/mu}(B) < R_{e/mu}(D_s) < R_{e/mu}(D) < R_{e/mu}(K) < R_{e/mu}(pi)`.
5. Strict monotonic increase of `R_{tau/mu}(P)` with meson mass and exact algebraic
   helicity-enhancement threshold:
   `R_{tau/mu}(P) > 1` iff `M_P^2 > m_tau^2 + m_tau m_mu + m_mu^2`
   (forcing `1 < R_{tau/mu}(D) < R_{tau/mu}(D_s) < R_{tau/mu}(B) < R_{tau/mu}(B_c) < (m_tau/m_mu)^2`).
-/

namespace QOU.StandardModel.PseudoscalarLeptonicHelicitySuppressionBridge

section ChiralHelicityMaster

/-- Chiral helicity-suppression master profile `Phi(M_P, m_l) = m_l^2 * (M_P^2 - m_l^2)^2`:
vanishes identically in the massless-lepton limit (`m_l = 0`) and at kinematic
threshold (`m_l = M_P`). -/
theorem chiral_helicity_master_zeros {R : Type*} [CommRing R] (M_P : R) :
    (0 : R) ^ 2 * (M_P ^ 2 - 0 ^ 2) ^ 2 = 0 ∧
    M_P ^ 2 * (M_P ^ 2 - M_P ^ 2) ^ 2 = 0 := by
  constructor <;> ring

/-- Strict positivity of the leptonic decay profile on the open physical window `0 < m_l < M_P`. -/
theorem chiral_helicity_master_positive {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {M_P m_l : R} (hm : 0 < m_l) (hkin : m_l < M_P) :
    0 < m_l ^ 2 * (M_P ^ 2 - m_l ^ 2) ^ 2 := by
  have h1 : 0 < M_P ^ 2 - m_l ^ 2 := by nlinarith
  exact mul_pos (sq_pos_of_pos hm) (sq_pos_of_pos h1)

/-- Exact SOS identity for the dimensionless helicity profile `x (1 - x)^2` (`x = m_l^2 / M_P^2`):
`4 - 27 x (1 - x)^2 = (1 - 3 x)^2 (4 - 3 x)` identically over any `[CommRing R]`. -/
theorem chiral_helicity_maximum_sos_identity {R : Type*} [CommRing R] (x : R) :
    4 - 27 * x * (1 - x) ^ 2 = (1 - 3 * x) ^ 2 * (4 - 3 * x) := by
  ring

/-- Unique global maximum of `x (1 - x)^2` on `[0, 1]` at `x = 1/3` (`m_l^2 = M_P^2 / 3`):
for all `0 <= x <= 1`, `27 * x * (1 - x)^2 <= 4`, with equality iff `3 * x = 1`. -/
theorem chiral_helicity_unique_maximum_at_one_third {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {x : R} (hx0 : 0 ≤ x) (hx1 : x ≤ 1) :
    27 * x * (1 - x) ^ 2 ≤ 4 ∧
    (27 * x * (1 - x) ^ 2 = 4 ↔ 3 * x = 1) := by
  have h4m : 0 < 4 - 3 * x := by linarith
  have hsos : 4 - 27 * x * (1 - x) ^ 2 = (1 - 3 * x) ^ 2 * (4 - 3 * x) := by ring
  have hnn : 0 ≤ (1 - 3 * x) ^ 2 * (4 - 3 * x) :=
    mul_nonneg (sq_nonneg (1 - 3 * x)) (le_of_lt h4m)
  constructor
  · linarith
  · constructor
    · intro heq
      have hzero : (1 - 3 * x) ^ 2 * (4 - 3 * x) = 0 := by linarith
      have hsq0 : (1 - 3 * x) ^ 2 = 0 := by
        rcases mul_eq_zero.mp hzero with h | h
        · exact h
        · linarith
      have hlin : 1 - 3 * x = 0 := sq_eq_zero_iff.mp hsq0
      linarith
    · intro h3
      have h1m : 1 - 3 * x = 0 := by linarith
      rw [h1m] at hsos
      linarith

/-- Homogeneous cleared form of the helicity maximum inequality in `(M_P, m_l)`:
`4 M_P^6 - 27 m_l^2 (M_P^2 - m_l^2)^2 = (M_P^2 - 3 m_l^2)^2 (4 M_P^2 - 3 m_l^2) >= 0`
for all `0 <= m_l <= M_P`. -/
theorem chiral_helicity_homogeneous_ceiling {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {M_P m_l : R} (hm : 0 ≤ m_l) (hkin : m_l ≤ M_P) :
    27 * m_l ^ 2 * (M_P ^ 2 - m_l ^ 2) ^ 2 ≤ 4 * M_P ^ 6 := by
  have hid :
      4 * M_P ^ 6 - 27 * m_l ^ 2 * (M_P ^ 2 - m_l ^ 2) ^ 2 =
      (M_P ^ 2 - 3 * m_l ^ 2) ^ 2 * (4 * M_P ^ 2 - 3 * m_l ^ 2) := by ring
  have h4m : 0 ≤ 4 * M_P ^ 2 - 3 * m_l ^ 2 := by nlinarith
  have hnn : 0 ≤ (M_P ^ 2 - 3 * m_l ^ 2) ^ 2 * (4 * M_P ^ 2 - 3 * m_l ^ 2) :=
    mul_nonneg (sq_nonneg _) h4m
  linarith

end ChiralHelicityMaster

section LFUCancellationAndFlavorMonotonicity

/-- Exact cancellation of `G_F^2 |V_{Qq}|^2 f_P^2` in purely leptonic LFU ratios:
when `Gamma_1 = C * m_1^2 * (M_P^2 - m_1^2)^2` and `Gamma_2 = C * m_2^2 * (M_P^2 - m_2^2)^2`,
the ratio `Gamma_1 / Gamma_2` depends purely on `(m_1, m_2, M_P)`. -/
theorem lfu_ratio_fp_vqq_gf_cancellation {R : Type*} [CommRing R]
    (C M_P m_1 m_2 : R) :
    (C * m_1 ^ 2 * (M_P ^ 2 - m_1 ^ 2) ^ 2) * (m_2 ^ 2 * (M_P ^ 2 - m_2 ^ 2) ^ 2) =
    (C * m_2 ^ 2 * (M_P ^ 2 - m_2 ^ 2) ^ 2) * (m_1 ^ 2 * (M_P ^ 2 - m_1 ^ 2) ^ 2) := by
  ring

/-- Strict monotonic decrease of `R_{e/mu}(P)` with pseudoscalar mass `M_P`
(proving `R_{e/mu}(K) < R_{e/mu}(pi)` and the entire 6-flavor chain):
for `0 < m_e < m_mu < M_1 < M_2`, the cleared phase-space factor satisfies
`(M_2^2 - m_e^2)^2 * (M_1^2 - m_mu^2)^2 < (M_1^2 - m_e^2)^2 * (M_2^2 - m_mu^2)^2`,
and `R_{e/mu}(P)` stays strictly above the asymptotic chiral floor `m_e^2 / m_mu^2`. -/
theorem lfu_e_over_mu_strictly_decreasing_in_meson_mass {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {m_e m_mu M_1 M_2 : R}
    (hme : 0 < m_e) (hlep : m_e < m_mu) (hkin : m_mu < M_1) (hM : M_1 < M_2) :
    (M_2 ^ 2 - m_e ^ 2) ^ 2 * (M_1 ^ 2 - m_mu ^ 2) ^ 2 <
    (M_1 ^ 2 - m_e ^ 2) ^ 2 * (M_2 ^ 2 - m_mu ^ 2) ^ 2 ∧
    (M_2 ^ 2 - m_mu ^ 2) ^ 2 < (M_2 ^ 2 - m_e ^ 2) ^ 2 := by
  have hgap :
      (M_1 ^ 2 - m_e ^ 2) * (M_2 ^ 2 - m_mu ^ 2) -
      (M_2 ^ 2 - m_e ^ 2) * (M_1 ^ 2 - m_mu ^ 2) =
      (M_2 ^ 2 - M_1 ^ 2) * (m_mu ^ 2 - m_e ^ 2) := by ring
  have hM2 : 0 < M_2 ^ 2 - M_1 ^ 2 := by nlinarith
  have hl2 : 0 < m_mu ^ 2 - m_e ^ 2 := by nlinarith
  have hA : 0 < (M_2 ^ 2 - m_e ^ 2) * (M_1 ^ 2 - m_mu ^ 2) := by
    have h1 : 0 < M_2 ^ 2 - m_e ^ 2 := by nlinarith
    have h2 : 0 < M_1 ^ 2 - m_mu ^ 2 := by nlinarith
    exact mul_pos h1 h2
  have hB : (M_2 ^ 2 - m_e ^ 2) * (M_1 ^ 2 - m_mu ^ 2) <
            (M_1 ^ 2 - m_e ^ 2) * (M_2 ^ 2 - m_mu ^ 2) := by
    have hpos : 0 < (M_2 ^ 2 - M_1 ^ 2) * (m_mu ^ 2 - m_e ^ 2) := mul_pos hM2 hl2
    linarith
  constructor
  · have hsq : ((M_2 ^ 2 - m_e ^ 2) * (M_1 ^ 2 - m_mu ^ 2)) ^ 2 <
               ((M_1 ^ 2 - m_e ^ 2) * (M_2 ^ 2 - m_mu ^ 2)) ^ 2 := by nlinarith
    linarith
  · have h2m : 0 < M_2 ^ 2 - m_mu ^ 2 := by nlinarith
    nlinarith

/-- Strict monotonic increase of `R_{tau/mu}(P)` with pseudoscalar mass `M_P`
(proving `R_{tau/mu}(D) < R_{tau/mu}(D_s) < R_{tau/mu}(B) < R_{tau/mu}(B_c) < (m_tau/m_mu)^2`):
for `0 < m_mu < m_tau < M_1 < M_2`,
`(M_1^2 - m_tau^2)^2 * (M_2^2 - m_mu^2)^2 < (M_2^2 - m_tau^2)^2 * (M_1^2 - m_mu^2)^2`,
and `R_{tau/mu}(P)` stays strictly below the asymptotic chiral ceiling `(m_tau/m_mu)^2`. -/
theorem lfu_tau_over_mu_strictly_increasing_in_meson_mass {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {m_mu m_tau M_1 M_2 : R}
    (hmu : 0 < m_mu) (hlep : m_mu < m_tau) (hkin : m_tau < M_1) (hM : M_1 < M_2) :
    (M_1 ^ 2 - m_tau ^ 2) ^ 2 * (M_2 ^ 2 - m_mu ^ 2) ^ 2 <
    (M_2 ^ 2 - m_tau ^ 2) ^ 2 * (M_1 ^ 2 - m_mu ^ 2) ^ 2 ∧
    (M_2 ^ 2 - m_tau ^ 2) ^ 2 < (M_2 ^ 2 - m_mu ^ 2) ^ 2 := by
  have hgap :
      (M_2 ^ 2 - m_tau ^ 2) * (M_1 ^ 2 - m_mu ^ 2) -
      (M_1 ^ 2 - m_tau ^ 2) * (M_2 ^ 2 - m_mu ^ 2) =
      (M_2 ^ 2 - M_1 ^ 2) * (m_tau ^ 2 - m_mu ^ 2) := by ring
  have hM2 : 0 < M_2 ^ 2 - M_1 ^ 2 := by nlinarith
  have hl2 : 0 < m_tau ^ 2 - m_mu ^ 2 := by nlinarith
  have hA : 0 < (M_1 ^ 2 - m_tau ^ 2) * (M_2 ^ 2 - m_mu ^ 2) := by
    have h1 : 0 < M_1 ^ 2 - m_tau ^ 2 := by nlinarith
    have h2 : 0 < M_2 ^ 2 - m_mu ^ 2 := by nlinarith
    exact mul_pos h1 h2
  have hB : (M_1 ^ 2 - m_tau ^ 2) * (M_2 ^ 2 - m_mu ^ 2) <
            (M_2 ^ 2 - m_tau ^ 2) * (M_1 ^ 2 - m_mu ^ 2) := by
    have hpos : 0 < (M_2 ^ 2 - M_1 ^ 2) * (m_tau ^ 2 - m_mu ^ 2) := mul_pos hM2 hl2
    linarith
  constructor
  · have hsq : ((M_1 ^ 2 - m_tau ^ 2) * (M_2 ^ 2 - m_mu ^ 2)) ^ 2 <
               ((M_2 ^ 2 - m_tau ^ 2) * (M_1 ^ 2 - m_mu ^ 2)) ^ 2 := by nlinarith
    linarith
  · have h2t : 0 < M_2 ^ 2 - m_tau ^ 2 := by nlinarith
    nlinarith

/-- Exact algebraic threshold for tauonic helicity enhancement `R_{tau/mu}(P) > 1`:
for `0 < m_mu < m_tau < M_P`,
`m_mu^2 * (M_P^2 - m_mu^2)^2 < m_tau^2 * (M_P^2 - m_tau^2)^2` holds if and only if
`m_tau^2 + m_tau * m_mu + m_mu^2 < M_P^2` (numerically `M_P > 1832.1 MeV`, satisfied
by all four heavy pseudoscalars `D, D_s, B, B_c`). -/
theorem tau_over_mu_helicity_enhancement_threshold_iff {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {m_mu m_tau M_P : R}
    (hmu : 0 < m_mu) (hlep : m_mu < m_tau) (hkin : m_tau < M_P) :
    m_mu ^ 2 * (M_P ^ 2 - m_mu ^ 2) ^ 2 < m_tau ^ 2 * (M_P ^ 2 - m_tau ^ 2) ^ 2 ↔
    m_tau ^ 2 + m_tau * m_mu + m_mu ^ 2 < M_P ^ 2 := by
  have hlin :
      m_tau * (M_P ^ 2 - m_tau ^ 2) - m_mu * (M_P ^ 2 - m_mu ^ 2) =
      (m_tau - m_mu) * (M_P ^ 2 - (m_tau ^ 2 + m_tau * m_mu + m_mu ^ 2)) := by ring
  have hmt : 0 < m_tau := by linarith
  have hdiff : 0 < m_tau - m_mu := by linarith
  have hA : 0 < m_mu * (M_P ^ 2 - m_mu ^ 2) := mul_pos hmu (by nlinarith)
  have hB : 0 < m_tau * (M_P ^ 2 - m_tau ^ 2) := mul_pos hmt (by nlinarith)
  constructor
  · intro hsq
    have hlt : m_mu * (M_P ^ 2 - m_mu ^ 2) < m_tau * (M_P ^ 2 - m_tau ^ 2) := by
      by_contra hle
      push_neg at hle
      have : (m_tau * (M_P ^ 2 - m_tau ^ 2)) ^ 2 ≤ (m_mu * (M_P ^ 2 - m_mu ^ 2)) ^ 2 := by
        nlinarith
      linarith
    have hpos : 0 < (m_tau - m_mu) * (M_P ^ 2 - (m_tau ^ 2 + m_tau * m_mu + m_mu ^ 2)) := by
      linarith
    by_contra hle
    push_neg at hle
    have : (m_tau - m_mu) * (M_P ^ 2 - (m_tau ^ 2 + m_tau * m_mu + m_mu ^ 2)) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hdiff) (sub_nonpos.mpr hle)
    linarith
  · intro hthr
    have hpos : 0 < (m_tau - m_mu) * (M_P ^ 2 - (m_tau ^ 2 + m_tau * m_mu + m_mu ^ 2)) :=
      mul_pos hdiff (by linarith)
    have hlt : m_mu * (M_P ^ 2 - m_mu ^ 2) < m_tau * (M_P ^ 2 - m_tau ^ 2) := by linarith
    have hsq : (m_mu * (M_P ^ 2 - m_mu ^ 2)) ^ 2 < (m_tau * (M_P ^ 2 - m_tau ^ 2)) ^ 2 := by
      nlinarith
    linarith

/-- Concrete `Int` witness instantiating the 6-flavor mass hierarchy
`M_pi < M_K < M_D < M_Ds < M_B < M_Bc` and `M_D^2 > m_tau^2 + m_tau m_mu + m_mu^2`. -/
theorem wave21_concrete_witness :
    (140 : ℤ) < 494 ∧ (494 : ℤ) < 1870 ∧ (1870 : ℤ) < 1968 ∧
    (1968 : ℤ) < 5279 ∧ (5279 : ℤ) < 6274 ∧
    (1777 : ℤ) ^ 2 + 1777 * 106 + 106 ^ 2 < 1870 ^ 2 := by
  decide

end LFUCancellationAndFlavorMonotonicity

end QOU.StandardModel.PseudoscalarLeptonicHelicitySuppressionBridge
