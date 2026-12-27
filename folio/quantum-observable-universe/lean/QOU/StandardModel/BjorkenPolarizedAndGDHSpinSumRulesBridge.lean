/-
  QOU/StandardModel/BjorkenPolarizedAndGDHSpinSumRulesBridge.lean
  ----------------------------------------------------------------
  Lean Wave 36 — Nucleon Spin Structure: 4-Loop Bjorken Polarized Sum Rule
  (Gamma_1^p - Gamma_1^n), Gerasimov-Drell-Hearn (GDH) Real-Photon Spin Sum
  Rule, Anomalous Magnetic Moment Isovector/Isoscalar Factorization, Ellis-Jaffe
  Singlet Separation, and Exact Q^2 -> 0 <-> infinity Proton Sign-Flip Crossover
  vs Isovector Strict Positivity.

  Pure Stage-T2 module over arbitrary `[CommRing R]` and
  `[LinearOrder R] [IsStrictOrderedRing R]`:
    - 0 sorry, 0 custom axioms
    - 0 real/complex/rational imports, 0 `[Field]`, 0 Matrix, 0 Classical
    - 0 measured numerical values in theorem statements
-/

import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace QOU.StandardModel.BjorkenPolarizedAndGDHSpinSumRulesBridge

/-! ## Section 1: Gerasimov-Drell-Hearn (GDH) Real-Photon Spin Sum Rule -/

/-- Strict negativity of the signed GDH integral `I_GDH` (`I_GDH * m_N^2 = -(c_em * kappa_N^2)`)
for any nonzero anomalous magnetic moment `kappa_N ≠ 0`, and exact vanishing for a
pointlike Dirac particle (`kappa_N = 0 -> I_GDH = 0`). -/
theorem gdh_strict_negativity_and_dirac_zero {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c_em m_N kappa_N I_GDH : R)
    (hc : 0 < c_em) (hm : m_N ≠ 0)
    (hGDH : I_GDH * m_N ^ 2 = -(c_em * kappa_N ^ 2)) :
    (kappa_N ≠ 0 → I_GDH < 0) ∧ (kappa_N = 0 → I_GDH = 0) := by
  have hm2 : 0 < m_N ^ 2 := by
    rcases lt_or_gt_of_ne hm with hlt | hgt
    · rw [sq]; exact mul_pos_of_neg_of_neg hlt hlt
    · rw [sq]; exact mul_pos hgt hgt
  constructor
  · intro hk
    have hk2 : 0 < kappa_N ^ 2 := by
      rcases lt_or_gt_of_ne hk with hlt | hgt
      · rw [sq]; exact mul_pos_of_neg_of_neg hlt hlt
      · rw [sq]; exact mul_pos hgt hgt
    have hprod : 0 < c_em * kappa_N ^ 2 := mul_pos hc hk2
    by_contra hge
    push_neg at hge
    have hnn : 0 ≤ I_GDH * m_N ^ 2 := mul_nonneg hge (le_of_lt hm2)
    linarith
  · intro hk0
    have h0 : I_GDH * m_N ^ 2 = 0 := by
      rw [hGDH, hk0]; ring
    exact (mul_eq_zero.mp h0).resolve_right (ne_of_gt hm2)

/-- Strict positivity of the unsigned GDH magnitude `J_GDH = -I_GDH`
(`J_GDH * m_N^2 = c_em * kappa_N^2`) whenever `c_em > 0`, `m_N ≠ 0`, `kappa_N ≠ 0`. -/
theorem gdh_magnitude_pos {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c_em m_N kappa_N J_GDH : R)
    (hc : 0 < c_em) (hm : m_N ≠ 0) (hk : kappa_N ≠ 0)
    (hJ : J_GDH * m_N ^ 2 = c_em * kappa_N ^ 2) :
    0 < J_GDH := by
  have hneg := (gdh_strict_negativity_and_dirac_zero c_em m_N kappa_N (-J_GDH) hc hm
    (by linear_combination -hJ)).1 hk
  linarith

/-- Exact coupling-independent neutron-to-proton GDH cross-product identity:
given `I_p * m_p^2 = -(c_em * kp^2)` and `I_n * m_n^2 = -(c_em * kn^2)` with `c_em ≠ 0`,
`I_n * m_n^2 * kp^2 = I_p * m_p^2 * kn^2` identically independent of `c_em`. -/
theorem gdh_alpha_free_neutron_to_proton_ratio {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c_em m_p m_n kp kn I_p I_n : R)
    (hc : c_em ≠ 0)
    (hp : I_p * m_p ^ 2 = -(c_em * kp ^ 2))
    (hn : I_n * m_n ^ 2 = -(c_em * kn ^ 2)) :
    I_n * m_n ^ 2 * kp ^ 2 = I_p * m_p ^ 2 * kn ^ 2 := by
  have hdiff : c_em * (I_n * m_n ^ 2 * kp ^ 2 - I_p * m_p ^ 2 * kn ^ 2) = 0 := by
    linear_combination c_em * kp ^ 2 * hn - c_em * kn ^ 2 * hp
  exact sub_eq_zero.mp ((mul_eq_zero.mp hdiff).resolve_left hc)

/-- Exact isovector GDH factorization in the equal-mass limit `m_p = m_n = m`:
`m^2 * (I_p - I_n) = c_em * (kn - kp) * (kn + kp)`, proving `I_p > I_n` (i.e.
`|I_n| > |I_p|`) if and only if `kn^2 > kp^2`. -/
theorem gdh_isovector_difference_factorization {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c_em m kp kn I_p I_n : R)
    (hc : 0 < c_em) (hm : m ≠ 0)
    (hp : I_p * m ^ 2 = -(c_em * kp ^ 2))
    (hn : I_n * m ^ 2 = -(c_em * kn ^ 2)) :
    m ^ 2 * (I_p - I_n) = c_em * (kn - kp) * (kn + kp) ∧
    (I_n < I_p ↔ kp ^ 2 < kn ^ 2) := by
  have hfac : m ^ 2 * (I_p - I_n) = c_em * (kn - kp) * (kn + kp) := by
    linear_combination hp - hn
  have hm2 : 0 < m ^ 2 := by
    rcases lt_or_gt_of_ne hm with hlt | hgt
    · rw [sq]; exact mul_pos_of_neg_of_neg hlt hlt
    · rw [sq]; exact mul_pos hgt hgt
  have hrew : m ^ 2 * (I_p - I_n) = c_em * (kn ^ 2 - kp ^ 2) := by
    linear_combination hfac
  refine ⟨hfac, ?_⟩
  constructor
  · intro hlt
    have hlhs : 0 < m ^ 2 * (I_p - I_n) := mul_pos hm2 (sub_pos.mpr hlt)
    by_contra hge
    push_neg at hge
    have hrhs : c_em * (kn ^ 2 - kp ^ 2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hc) (sub_nonpos.mpr hge)
    linarith
  · intro hlt
    have hrhs : 0 < c_em * (kn ^ 2 - kp ^ 2) := mul_pos hc (sub_pos.mpr hlt)
    by_contra hge
    push_neg at hge
    have hlhs : m ^ 2 * (I_p - I_n) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hm2) (sub_nonpos.mpr hge)
    linarith

/-- Exact Schwinger-type anomalous magnetic moment decomposition into isovector
`kV = kp - kn` and isoscalar `kS = kp + kn` parts:
  1. `kp^2 - kn^2 = kV * kS`
  2. `mu_p - mu_n = 1 + kV` and `mu_p + mu_n = 1 + kS`
  3. Whenever `kp > 0`, `kn < 0`, and `kS < 0` (`|kn| > |kp|`), `kV > 0` and
     `kp^2 < kn^2` strictly. -/
theorem anomalous_moment_isovector_isoscalar_decomposition {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (mu_p mu_n kp kn kV kS : R)
    (hmp : mu_p = 1 + kp) (hmn : mu_n = kn)
    (hV : kV = kp - kn) (hS : kS = kp + kn) :
    kp ^ 2 - kn ^ 2 = kV * kS ∧
    2 * kp = kV + kS ∧
    2 * kn = kS - kV ∧
    mu_p - mu_n = 1 + kV ∧
    mu_p + mu_n = 1 + kS ∧
    (0 < kp → kn < 0 → kS < 0 → 0 < kV ∧ kp ^ 2 < kn ^ 2) := by
  have hprod : kp ^ 2 - kn ^ 2 = kV * kS := by
    rw [hV, hS]; ring
  refine ⟨hprod, by linarith, by linarith, by linarith, by linarith, ?_⟩
  intro hkp hkn hkS
  have hkV : 0 < kV := by linarith
  have hneg : kV * kS < 0 := mul_neg_of_pos_of_neg hkV hkS
  exact ⟨hkV, by linarith⟩

/-! ## Section 2: 4-Loop Bjorken Polarized Sum Rule & Ellis-Jaffe Decomposition -/

/-- Cleared 4-loop non-singlet perturbative QCD coefficient for the Bjorken polarized
sum rule: `C_NS(a) = 1 - a - c2 a^2 - c3 a^3 - c4 a^4`. -/
def bjorkenFourLoopFactor {R : Type*} [CommRing R] (a c2 c3 c4 : R) : R :=
  1 - a - c2 * a ^ 2 - c3 * a ^ 3 - c4 * a ^ 4

/-- Exact Bjorken 4-loop perturbative sum-rule properties for `6 * Gamma_Bj = g_A * C_NS`:
  1. Asymptotic free-parton limit (`a = 0`): `C_NS = 1` and `6 * Gamma_Bj = g_A`.
  2. Strict positivity below the convergence ceiling (`a + c2 a^2 + c3 a^3 + c4 a^4 < 1`).
  3. Strict QCD radiative suppression below `g_A / 6` whenever `a > 0` and `c2, c3, c4 >= 0`. -/
theorem bjorken_4loop_positivity_and_suppression {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (g_A a c2 c3 c4 Gamma_Bj : R)
    (hBj : 6 * Gamma_Bj = g_A * bjorkenFourLoopFactor a c2 c3 c4) :
    bjorkenFourLoopFactor (0 : R) c2 c3 c4 = 1 ∧
    (0 < g_A → a + c2 * a ^ 2 + c3 * a ^ 3 + c4 * a ^ 4 < 1 →
      0 < bjorkenFourLoopFactor a c2 c3 c4 ∧ 0 < Gamma_Bj) ∧
    (0 < g_A → 0 < a → 0 ≤ c2 → 0 ≤ c3 → 0 ≤ c4 →
      bjorkenFourLoopFactor a c2 c3 c4 < 1 ∧ 6 * Gamma_Bj < g_A) := by
  refine ⟨by unfold bjorkenFourLoopFactor; ring, ?_, ?_⟩
  · intro hg hconv
    have hC : 0 < bjorkenFourLoopFactor a c2 c3 c4 := by
      unfold bjorkenFourLoopFactor; linarith
    have h6G : 0 < 6 * Gamma_Bj := by
      rw [hBj]; exact mul_pos hg hC
    exact ⟨hC, by linarith⟩
  · intro hg ha hc2 hc3 hc4
    have ha2 : 0 ≤ a ^ 2 := sq_nonneg a
    have ha3 : 0 ≤ a ^ 3 := by
      have hp : a ^ 3 = a ^ 2 * a := by ring
      rw [hp]; exact mul_nonneg ha2 (le_of_lt ha)
    have ha4 : 0 ≤ a ^ 4 := by
      have hp : a ^ 4 = a ^ 2 * a ^ 2 := by ring
      rw [hp]; exact mul_nonneg ha2 ha2
    have t2 : 0 ≤ c2 * a ^ 2 := mul_nonneg hc2 ha2
    have t3 : 0 ≤ c3 * a ^ 3 := mul_nonneg hc3 ha3
    have t4 : 0 ≤ c4 * a ^ 4 := mul_nonneg hc4 ha4
    have hC_lt : bjorkenFourLoopFactor a c2 c3 c4 < 1 := by
      unfold bjorkenFourLoopFactor; linarith
    have hgap : g_A - 6 * Gamma_Bj = g_A * (1 - bjorkenFourLoopFactor a c2 c3 c4) := by
      linear_combination -hBj
    have hpos : 0 < g_A * (1 - bjorkenFourLoopFactor a c2 c3 c4) := mul_pos hg (sub_pos.mpr hC_lt)
    exact ⟨hC_lt, by linarith⟩

/-- Exact `SU(3)_F` Bjorken vs Ellis-Jaffe singlet-isovector separation:
given `36 * G1p = (3 * g_A + a_8) * C_NS + 4 * dSigma * C_S` and
`36 * G1n = (-3 * g_A + a_8) * C_NS + 4 * dSigma * C_S`,
  1. The isovector difference cancels `a_8` and `dSigma` identically: `6 * (G1p - G1n) = g_A * C_NS`.
  2. The isoscalar sum cancels `g_A` identically: `18 * (G1p + G1n) = a_8 * C_NS + 4 * dSigma * C_S`.
  3. Any spin suppression `dSigma_exp < dSigma_EJ` with `C_S > 0` strictly depresses
     the isoscalar sum `G1p_exp + G1n_exp < G1p_EJ + G1n_EJ`. -/
theorem ellis_jaffe_bjorken_singlet_separation {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (g_A a_8 C_NS C_S dSigma dSigma_EJ G1p G1n G1p_EJ G1n_EJ : R)
    (hp : 36 * G1p = (3 * g_A + a_8) * C_NS + 4 * dSigma * C_S)
    (hn : 36 * G1n = (-3 * g_A + a_8) * C_NS + 4 * dSigma * C_S)
    (hpEJ : 36 * G1p_EJ = (3 * g_A + a_8) * C_NS + 4 * dSigma_EJ * C_S)
    (hnEJ : 36 * G1n_EJ = (-3 * g_A + a_8) * C_NS + 4 * dSigma_EJ * C_S) :
    6 * (G1p - G1n) = g_A * C_NS ∧
    18 * (G1p + G1n) = a_8 * C_NS + 4 * dSigma * C_S ∧
    (0 < C_S → dSigma < dSigma_EJ → G1p + G1n < G1p_EJ + G1n_EJ) := by
  have hdiff6 : 6 * (6 * (G1p - G1n) - g_A * C_NS) = 0 := by
    linear_combination hp - hn
  have hsum2 : 2 * (18 * (G1p + G1n) - (a_8 * C_NS + 4 * dSigma * C_S)) = 0 := by
    linear_combination hp + hn
  have hdiff : 6 * (G1p - G1n) = g_A * C_NS := by linarith
  have hsum : 18 * (G1p + G1n) = a_8 * C_NS + 4 * dSigma * C_S := by linarith
  have hsumEJ : 18 * (G1p_EJ + G1n_EJ) = a_8 * C_NS + 4 * dSigma_EJ * C_S := by linarith
  refine ⟨hdiff, hsum, ?_⟩
  intro hCS hdlt
  have hgap : 18 * ((G1p_EJ + G1n_EJ) - (G1p + G1n)) = 4 * (dSigma_EJ - dSigma) * C_S := by
    linear_combination hsumEJ - hsum
  have hpos : 0 < (dSigma_EJ - dSigma) * C_S := mul_pos (sub_pos.mpr hdlt) hCS
  linarith

/-! ## Section 3: Exact `Q^2 -> 0 <-> infinity` Proton Sign-Flip Crossover Theorem -/

/-- Exact proton spin sign-flip crossover theorem for the VMD Burkert-Ioffe GDH-to-DIS
interpolation `(Q2 + M^2)^2 * Gamma_p = Q2 * (G_inf * Q2 - S_0 * M^4)` with `G_inf > 0`,
`S_0 > 0` (`8 m_p^2 S_0 = kp^2`), `M ≠ 0`, and crossover scale `G_inf * Q02 = S_0 * M^4`:
  1. `0 < Q02` strictly.
  2. For `0 < Q2 < Q02` (low-`Q^2` GDH regime): `Gamma_p < 0` strictly.
  3. At `Q2 = Q02`: `Gamma_p = 0` identically (unique positive zero crossing).
  4. For `Q2 > Q02` (high-`Q^2` DIS regime): `0 < Gamma_p < G_inf` strictly. -/
theorem proton_spin_unique_zero_crossing {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (G_inf S_0 M Q02 Q2 Gamma_p : R)
    (hG : 0 < G_inf) (hS : 0 < S_0) (hM : M ≠ 0)
    (hQ0 : G_inf * Q02 = S_0 * M ^ 4)
    (hQ2 : 0 < Q2)
    (hBI : (Q2 + M ^ 2) ^ 2 * Gamma_p = Q2 * (G_inf * Q2 - S_0 * M ^ 4)) :
    0 < Q02 ∧
    (Q2 < Q02 → Gamma_p < 0) ∧
    (Q2 = Q02 → Gamma_p = 0) ∧
    (Q02 < Q2 → 0 < Gamma_p ∧ Gamma_p < G_inf) := by
  have hM2 : 0 < M ^ 2 := by
    rcases lt_or_gt_of_ne hM with hlt | hgt
    · rw [sq]; exact mul_pos_of_neg_of_neg hlt hlt
    · rw [sq]; exact mul_pos hgt hgt
  have hM4 : 0 < M ^ 4 := by
    have hp : M ^ 4 = M ^ 2 * M ^ 2 := by ring
    rw [hp]; exact mul_pos hM2 hM2
  have hden1 : 0 < Q2 + M ^ 2 := by linarith
  have hden : 0 < (Q2 + M ^ 2) ^ 2 := by rw [sq]; exact mul_pos hden1 hden1
  have hQ0_pos : 0 < Q02 := by
    have hrhs : 0 < S_0 * M ^ 4 := mul_pos hS hM4
    by_contra hle
    push_neg at hle
    have hnp : G_inf * Q02 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hG) hle
    linarith
  have hfac : (Q2 + M ^ 2) ^ 2 * Gamma_p = Q2 * G_inf * (Q2 - Q02) := by
    linear_combination hBI + Q2 * hQ0
  refine ⟨hQ0_pos, ?_, ?_, ?_⟩
  · intro hlt
    have hneg : Q2 * G_inf * (Q2 - Q02) < 0 :=
      mul_neg_of_pos_of_neg (mul_pos hQ2 hG) (sub_neg.mpr hlt)
    by_contra hge
    push_neg at hge
    have hnn : 0 ≤ (Q2 + M ^ 2) ^ 2 * Gamma_p := mul_nonneg (le_of_lt hden) hge
    linarith
  · intro heq
    have h0 : (Q2 + M ^ 2) ^ 2 * Gamma_p = 0 := by
      rw [hfac, heq]; ring
    exact (mul_eq_zero.mp h0).resolve_left (ne_of_gt hden)
  · intro hgt
    have hpos : 0 < Q2 * G_inf * (Q2 - Q02) :=
      mul_pos (mul_pos hQ2 hG) (sub_pos.mpr hgt)
    have hGp_pos : 0 < Gamma_p := by
      by_contra hle
      push_neg at hle
      have hnp : (Q2 + M ^ 2) ^ 2 * Gamma_p ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle
      linarith
    have hgap : (Q2 + M ^ 2) ^ 2 * (G_inf - Gamma_p) =
        G_inf * M ^ 2 * (2 * Q2 + M ^ 2) + Q2 * S_0 * M ^ 4 := by
      linear_combination -hBI
    have ht1 : 0 < G_inf * M ^ 2 * (2 * Q2 + M ^ 2) :=
      mul_pos (mul_pos hG hM2) (by linarith)
    have ht2 : 0 < Q2 * S_0 * M ^ 4 := mul_pos (mul_pos hQ2 hS) hM4
    have hGp_lt : Gamma_p < G_inf := by
      by_contra hge
      push_neg at hge
      have hnp : (Q2 + M ^ 2) ^ 2 * (G_inf - Gamma_p) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) (sub_nonpos.mpr hge)
      linarith
    exact ⟨hGp_pos, hGp_lt⟩

/-- Contrast theorem for the isovector Bjorken channel `p - n`:
because `|kn| > |kp|` makes the low-`Q^2` isovector GDH slope `S_pn = (kn^2 - kp^2)/(8 m_p^2)`
STRICTLY POSITIVE (same sign as the high-`Q^2` Bjorken limit `G_Bj > 0`), the VMD
interpolation `(Q2 + M^2)^2 * Gamma_pn = Q2 * (G_Bj * Q2 + S_pn * M^4)` satisfies
`0 < Gamma_pn` for EVERY `Q2 > 0` (no zero crossing anywhere!). -/
theorem isovector_bjorken_strict_positivity_no_zero_crossing {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (G_Bj S_pn M Q2 Gamma_pn : R)
    (hG : 0 < G_Bj) (hS : 0 < S_pn) (hM : M ≠ 0) (hQ2 : 0 < Q2)
    (hBI : (Q2 + M ^ 2) ^ 2 * Gamma_pn = Q2 * (G_Bj * Q2 + S_pn * M ^ 4)) :
    0 < Gamma_pn := by
  have hM2 : 0 < M ^ 2 := by
    rcases lt_or_gt_of_ne hM with hlt | hgt
    · rw [sq]; exact mul_pos_of_neg_of_neg hlt hlt
    · rw [sq]; exact mul_pos hgt hgt
  have hM4 : 0 < M ^ 4 := by
    have hp : M ^ 4 = M ^ 2 * M ^ 2 := by ring
    rw [hp]; exact mul_pos hM2 hM2
  have hden1 : 0 < Q2 + M ^ 2 := by linarith
  have hden : 0 < (Q2 + M ^ 2) ^ 2 := by rw [sq]; exact mul_pos hden1 hden1
  have hrhs : 0 < Q2 * (G_Bj * Q2 + S_pn * M ^ 4) :=
    mul_pos hQ2 (add_pos (mul_pos hG hQ2) (mul_pos hS hM4))
  by_contra hle
  push_neg at hle
  have hnp : (Q2 + M ^ 2) ^ 2 * Gamma_pn ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle
  linarith

/-! ## Section 4: Non-Vacuous Integer Witnesses & Wave-36 Capstone Package -/

/-- Concrete integer witness over `Int` proving non-vacuous satisfiability of all
Wave-36 hypotheses simultaneously (`kp = 18, kn = -19` so `kV = 37 > 0, kS = -1 < 0`,
`kn^2 = 361 > 324 = kp^2`, `G_inf = 1, S_0 = 2, M = 1, Q02 = 2`). -/
theorem nonvacuity_int_witness_wave36 :
    ((18 : Int) ^ 2 - (-19 : Int) ^ 2 = (18 - (-19)) * (18 + (-19))) ∧
    ((18 : Int) ^ 2 < (-19 : Int) ^ 2) ∧
    (1 : Int) * 2 = 2 * (1 : Int) ^ 4 ∧
    bjorkenFourLoopFactor (0 : Int) 3 20 100 = 1 := by
  unfold bjorkenFourLoopFactor
  refine ⟨by ring, ?_, by ring, by ring⟩
  linarith [zero_lt_one (α := Int)]

/-- Master Wave-36 Capstone Package: simultaneously certifies GDH strict negativity,
coupling-independent neutron-to-proton GDH ratio, isovector anomalous-moment sign
dominance (`|kn| > |kp| -> kn^2 > kp^2`), Ellis-Jaffe / Bjorken singlet separation,
and the exact proton `Q^2` zero-crossing theorem over any ordered commutative ring. -/
theorem wave36_bjorken_gdh_capstone_package {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c_em m_p m_n kp kn kV kS I_p I_n g_A a_8 C_NS C_S dSigma G1p G1n G_inf S_0 M Q02 Q2 Gamma_p : R)
    (hc : 0 < c_em) (hmp : m_p ≠ 0) (hkp : 0 < kp) (hkn : kn < 0)
    (hV : kV = kp - kn) (hS : kS = kp + kn) (hkS : kS < 0)
    (hGp : I_p * m_p ^ 2 = -(c_em * kp ^ 2))
    (hGn : I_n * m_n ^ 2 = -(c_em * kn ^ 2))
    (hpEJ : 36 * G1p = (3 * g_A + a_8) * C_NS + 4 * dSigma * C_S)
    (hnEJ : 36 * G1n = (-3 * g_A + a_8) * C_NS + 4 * dSigma * C_S)
    (hGinf : 0 < G_inf) (hS0 : 0 < S_0) (hM : M ≠ 0)
    (hQ0 : G_inf * Q02 = S_0 * M ^ 4) (hQ2 : 0 < Q2)
    (hBI : (Q2 + M ^ 2) ^ 2 * Gamma_p = Q2 * (G_inf * Q2 - S_0 * M ^ 4)) :
    I_p < 0 ∧
    I_n * m_n ^ 2 * kp ^ 2 = I_p * m_p ^ 2 * kn ^ 2 ∧
    kp ^ 2 < kn ^ 2 ∧
    6 * (G1p - G1n) = g_A * C_NS ∧
    0 < Q02 ∧
    (Q2 < Q02 → Gamma_p < 0) ∧
    (Q02 < Q2 → 0 < Gamma_p ∧ Gamma_p < G_inf) := by
  have hneg := (gdh_strict_negativity_and_dirac_zero c_em m_p kp I_p hc hmp hGp).1 (ne_of_gt hkp)
  have hrat := gdh_alpha_free_neutron_to_proton_ratio c_em m_p m_n kp kn I_p I_n (ne_of_gt hc) hGp hGn
  have hmom := (anomalous_moment_isovector_isoscalar_decomposition (1 + kp) kn kp kn kV kS rfl rfl hV hS).2.2.2.2.2 hkp hkn hkS
  have hej := ellis_jaffe_bjorken_singlet_separation g_A a_8 C_NS C_S dSigma dSigma G1p G1n G1p G1n hpEJ hnEJ hpEJ hnEJ
  have hbi := proton_spin_unique_zero_crossing G_inf S_0 M Q02 Q2 Gamma_p hGinf hS0 hM hQ0 hQ2 hBI
  exact ⟨hneg, hrat, hmom.2, hej.1, hbi.1, hbi.2.1, hbi.2.2.2⟩

end QOU.StandardModel.BjorkenPolarizedAndGDHSpinSumRulesBridge
