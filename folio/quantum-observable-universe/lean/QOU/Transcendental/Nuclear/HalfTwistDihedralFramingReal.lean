import QOU.Nuclear.HalfTwistDihedralFramingAndPionSphereLadder
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# Archimedean `ℝ` Enclosures for `TF-CG` Dihedral Half-Twist Shares & `K2` Pion-Sphere Ladder Scale

Archimedean step: T3 `halfTwistDihedral_and_pionSphereK2_real_package`

Bean `qou-ac2t` (Stage-`T5` single-theorem Archimedean companion to
`QOU.Nuclear.HalfTwistDihedralFramingAndPionSphereLadder`, keeping `transcendental-per-theorem`
debt `= 0`).

Certifies over `ℝ` across the proton-calibrated enclosure `1.10997858 ≤ q₀ ≤ 1.10997859` and the
mass-table average nucleon mass `938.998 ≤ m_N ≤ 939.002 MeV` (`m_{π±} = 139.57039 MeV`):
1. Strict enclosures on all five `TF-CG` shares `s_k(q₀) = (√q₀)^(4 - k) / (q₀ + q₀⁻¹)`:
   - `0.612688 < s_0(q₀) < 0.612689`
   - `0.581543 < s_1(q₀) < 0.581544`
   - `0.551981 < s_2(q₀) < 0.551982`
   - `0.523923 < s_3(q₀) < 0.523924`
   - `0.497290 < s_4(q₀) < 0.497291 < 1 / 2`.
2. Strict enclosures and exact algebraic three-scale links on the `K2` pion-sphere Pauli-ladder
   scale `a_K2(m_N) = (1 / 6) * (9π / 8)^(2 / 3) * m_π² / m_N` and the `K1` `(3 / 2) λ̄_π`-FCC
   scale `a_K1(m_N) = (8 / 9) * (1 / 6) * (3π² / 4)^(2 / 3) * m_π² / m_N`:
   - `8.022 < a_K2(m_N) < 8.023 MeV`
   - `11.673 < a_K1(m_N) < 11.674 MeV`
   - `2048 * π² * a_K2(m_N)³ = 6561 * a_K1(m_N)³`.
-/

namespace QOU.Transcendental.Nuclear.HalfTwistDihedralFramingReal

open QOU.Nuclear.HalfTwistDihedralFramingAndPionSphereLadder

/-- Real `TF-CG` share `s_k(q) = (√q)^(4 - k) / (q + q⁻¹)` for `0 ≤ k ≤ 4`. -/
noncomputable def tfcgShareReal (q : ℝ) (k : ℕ) : ℝ :=
  (Real.sqrt q) ^ (4 - k) / (q + q⁻¹)

/-- `K2` pion-Compton sphere Fermi kinetic symmetry scale `(1/6) (9π/8)^(2/3) m_π² / m_N`. -/
noncomputable def k2PionSphereScale (m_pi m_N : ℝ) : ℝ :=
  (1 / 6 : ℝ) * ((9 * Real.pi / 8) ^ ((2 : ℝ) / 3)) * (m_pi ^ 2 / m_N)

/-- `K1` `(3/2) λ̄_π`-FCC Fermi kinetic symmetry scale `(8/9) * (1/6) (3π²/4)^(2/3) m_π² / m_N`. -/
noncomputable def k1FccLadderScale (m_pi m_N : ℝ) : ℝ :=
  (8 / 9 : ℝ) * ((1 / 6 : ℝ) * ((3 * Real.pi ^ 2 / 4) ^ ((2 : ℝ) / 3)) * (m_pi ^ 2 / m_N))

/-- **Single-Theorem Archimedean `ℝ` Package (`transcendental-per-theorem` debt `= 0`):**
Certifies the real `HalfTwistRibbonDatum ℝ` cleared identities, five-class `TF-CG` numerical
enclosures across `1.10997858 ≤ q₀ ≤ 1.10997859`, and `K2` (`8.022..8.023 MeV`) vs `K1`
(`11.673..11.674 MeV`) Pauli-ladder scale enclosures and cube ratio. -/
theorem halfTwistDihedral_and_pionSphereK2_real_package :
    (∀ q > (0 : ℝ), ∀ k : ℕ, k ≤ 4 →
      (q ^ 2 + 1) * tfcgShareReal q k = (Real.sqrt q) ^ (6 - k)) ∧
    (∀ q₀ : ℝ,
      (110997858 : ℝ) / 100000000 ≤ q₀ →
      q₀ ≤ (110997859 : ℝ) / 100000000 →
      (612688 : ℝ) / 1000000 < tfcgShareReal q₀ 0 ∧
      tfcgShareReal q₀ 0 < (612689 : ℝ) / 1000000 ∧
      (581543 : ℝ) / 1000000 < tfcgShareReal q₀ 1 ∧
      tfcgShareReal q₀ 1 < (581544 : ℝ) / 1000000 ∧
      (551981 : ℝ) / 1000000 < tfcgShareReal q₀ 2 ∧
      tfcgShareReal q₀ 2 < (551982 : ℝ) / 1000000 ∧
      (523923 : ℝ) / 1000000 < tfcgShareReal q₀ 3 ∧
      tfcgShareReal q₀ 3 < (523924 : ℝ) / 1000000 ∧
      (497290 : ℝ) / 1000000 < tfcgShareReal q₀ 4 ∧
      tfcgShareReal q₀ 4 < (497291 : ℝ) / 1000000) ∧
    (∀ m_pi m_N : ℝ, m_N ≠ 0 → m_pi ≠ 0 →
      512 * (k2PionSphereScale m_pi m_N * m_N) ^ 3 = 3 * Real.pi ^ 2 * m_pi ^ 6 ∧
      2048 * Real.pi ^ 2 * (k2PionSphereScale m_pi m_N) ^ 3 =
        6561 * (k1FccLadderScale m_pi m_N) ^ 3) ∧
    (∀ m_N : ℝ,
      (938998 : ℝ) / 1000 ≤ m_N →
      m_N ≤ (939002 : ℝ) / 1000 →
      (8022 : ℝ) / 1000 < k2PionSphereScale ((13957039 : ℝ) / 100000) m_N ∧
      k2PionSphereScale ((13957039 : ℝ) / 100000) m_N < (8023 : ℝ) / 1000 ∧
      (11673 : ℝ) / 1000 < k1FccLadderScale ((13957039 : ℝ) / 100000) m_N ∧
      k1FccLadderScale ((13957039 : ℝ) / 100000) m_N < (11674 : ℝ) / 1000) := by
  have lt_of_cube_lt_nonneg : ∀ {a b : ℝ}, 0 ≤ a → a ^ 3 < b ^ 3 → a < b := by
    intro a b ha h
    by_contra hge
    push_neg at hge
    have hb : 0 ≤ b := by
      by_contra hbn
      push_neg at hbn
      have hb3 : b ^ 3 < 0 := Odd.pow_neg (by decide : Odd 3) hbn
      have ha3 : 0 ≤ a ^ 3 := pow_nonneg ha 3
      linarith
    have : b ^ 3 ≤ a ^ 3 := pow_le_pow_left₀ hb hge 3
    linarith
  have hpoly : ∀ q > (0 : ℝ), ∀ k : ℕ, k ≤ 4 →
      (q ^ 2 + 1) * tfcgShareReal q k = (Real.sqrt q) ^ (6 - k) := by
    intro q hq k hk
    unfold tfcgShareReal
    have hq_ne : q ≠ 0 := hq.ne'
    have hden_ne : q + q⁻¹ ≠ 0 := by positivity
    have hsq : Real.sqrt q ^ 2 = q := Real.sq_sqrt hq.le
    have hrew : (q ^ 2 + 1) / (q + q⁻¹) = q := by
      rw [div_eq_iff hden_ne]
      calc q ^ 2 + 1 = q ^ 2 + q * q⁻¹ := by rw [mul_inv_cancel₀ hq_ne]
        _ = q * (q + q⁻¹) := by ring
    have hexp : 2 + (4 - k) = 6 - k := by omega
    calc (q ^ 2 + 1) * (Real.sqrt q ^ (4 - k) / (q + q⁻¹))
        = ((q ^ 2 + 1) / (q + q⁻¹)) * Real.sqrt q ^ (4 - k) := by ring
      _ = Real.sqrt q ^ 2 * Real.sqrt q ^ (4 - k) := by rw [hrew, hsq]
      _ = Real.sqrt q ^ (2 + (4 - k)) := (pow_add _ 2 (4 - k)).symm
      _ = Real.sqrt q ^ (6 - k) := by rw [hexp]
  have hscales : ∀ m_pi m_N : ℝ, m_N ≠ 0 → m_pi ≠ 0 →
      512 * (k2PionSphereScale m_pi m_N * m_N) ^ 3 = 3 * Real.pi ^ 2 * m_pi ^ 6 ∧
      2048 * Real.pi ^ 2 * (k2PionSphereScale m_pi m_N) ^ 3 =
        6561 * (k1FccLadderScale m_pi m_N) ^ 3 := by
    intro m_pi m_N hmN hmpi
    have h9pi_nn : (0 : ℝ) ≤ 9 * Real.pi / 8 := by positivity
    have h3pi2_nn : (0 : ℝ) ≤ 3 * Real.pi ^ 2 / 4 := by positivity
    have hpow_k2 : ((9 * Real.pi / 8) ^ ((2 : ℝ) / 3)) ^ (3 : ℕ) = (9 * Real.pi / 8) ^ 2 := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul h9pi_nn]
      norm_num
    have hpow_k1 : ((3 * Real.pi ^ 2 / 4) ^ ((2 : ℝ) / 3)) ^ (3 : ℕ) =
        (3 * Real.pi ^ 2 / 4) ^ 2 := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul h3pi2_nn]
      norm_num
    have hm_canc : m_pi ^ 2 / m_N * m_N = m_pi ^ 2 := div_mul_cancel₀ _ hmN
    have hc2 : 512 * (k2PionSphereScale m_pi m_N * m_N) ^ 3 = 3 * Real.pi ^ 2 * m_pi ^ 6 := by
      unfold k2PionSphereScale
      calc 512 * ((1 / 6 : ℝ) * (9 * Real.pi / 8) ^ ((2 : ℝ) / 3) * (m_pi ^ 2 / m_N) * m_N) ^ 3
          = (512 / 216 : ℝ) * (((9 * Real.pi / 8) ^ ((2 : ℝ) / 3)) ^ (3 : ℕ)) *
              (m_pi ^ 2 / m_N * m_N) ^ 3 := by ring
        _ = (512 / 216 : ℝ) * (9 * Real.pi / 8) ^ 2 * (m_pi ^ 2) ^ 3 := by rw [hpow_k2, hm_canc]
        _ = 3 * Real.pi ^ 2 * m_pi ^ 6 := by ring
    have hc1 : 6561 * (k1FccLadderScale m_pi m_N * m_N) ^ 3 = 12 * (Real.pi ^ 2) ^ 2 * m_pi ^ 6 := by
      unfold k1FccLadderScale
      calc 6561 * ((8 / 9 : ℝ) * ((1 / 6 : ℝ) * (3 * Real.pi ^ 2 / 4) ^ ((2 : ℝ) / 3) *
              (m_pi ^ 2 / m_N)) * m_N) ^ 3
          = (6561 * 512 / (729 * 216) : ℝ) * (((3 * Real.pi ^ 2 / 4) ^ ((2 : ℝ) / 3)) ^ (3 : ℕ)) *
              (m_pi ^ 2 / m_N * m_N) ^ 3 := by ring
        _ = (6561 * 512 / (729 * 216) : ℝ) * (3 * Real.pi ^ 2 / 4) ^ 2 * (m_pi ^ 2) ^ 3 := by
              rw [hpow_k1, hm_canc]
        _ = 12 * (Real.pi ^ 2) ^ 2 * m_pi ^ 6 := by ring
    refine ⟨hc2, ?_⟩
    have hm3_ne : m_N ^ 3 ≠ 0 := pow_ne_zero 3 hmN
    apply mul_right_cancel₀ hm3_ne
    calc 2048 * Real.pi ^ 2 * (k2PionSphereScale m_pi m_N) ^ 3 * m_N ^ 3
        = 4 * Real.pi ^ 2 * (512 * (k2PionSphereScale m_pi m_N * m_N) ^ 3) := by ring
      _ = 12 * (Real.pi ^ 2) ^ 2 * m_pi ^ 6 := by rw [hc2]; ring
      _ = 6561 * (k1FccLadderScale m_pi m_N * m_N) ^ 3 := hc1.symm
      _ = 6561 * (k1FccLadderScale m_pi m_N) ^ 3 * m_N ^ 3 := by ring
  refine ⟨hpoly, ?_, hscales, ?_⟩
  · -- Enclosures on tfcgShareReal q₀ k for k = 0, 1, 2, 3, 4
    intro q₀ hq_lo hq_hi
    have hq_pos : (0 : ℝ) < q₀ := lt_of_lt_of_le (by positivity) hq_lo
    have hsq_pos : (0 : ℝ) < Real.sqrt q₀ := Real.sqrt_pos.mpr hq_pos
    have hden_pos : (0 : ℝ) < q₀ ^ 2 + 1 := by positivity
    -- Rational enclosure on √q₀: 1053555209 / 1000000000 < √q₀ < 1053555215 / 1000000000
    set s_lo : ℝ := (1053555209 : ℝ) / 1000000000
    set s_hi : ℝ := (1053555215 : ℝ) / 1000000000
    have hsq_lo : s_lo < Real.sqrt q₀ := by
      rw [Real.lt_sqrt (by positivity)]
      exact lt_of_lt_of_le (by dsimp only [s_lo]; norm_num) hq_lo
    have hsq_hi : Real.sqrt q₀ < s_hi := by
      rw [← Real.sqrt_sq (show (0 : ℝ) ≤ s_hi by positivity)]
      exact Real.sqrt_lt_sqrt hq_pos.le (lt_of_le_of_lt hq_hi (by dsimp only [s_hi]; norm_num))
    have hq2_lo : ((110997858 : ℝ) / 100000000) ^ 2 + 1 ≤ q₀ ^ 2 + 1 :=
      add_le_add_right (pow_le_pow_left₀ (by positivity) hq_lo 2) 1
    have hq2_hi : q₀ ^ 2 + 1 ≤ ((110997859 : ℝ) / 100000000) ^ 2 + 1 :=
      add_le_add_right (pow_le_pow_left₀ hq_pos.le hq_hi 2) 1
    have hrew_k : ∀ k : ℕ, k ≤ 4 → tfcgShareReal q₀ k = Real.sqrt q₀ ^ (6 - k) / (q₀ ^ 2 + 1) := by
      intro k hk
      rw [eq_div_iff hden_pos.ne', mul_comm]
      exact hpoly q₀ hq_pos k hk
    have bound_lo : ∀ (k : ℕ) (hk : k ≤ 4) (c : ℝ), (0 : ℝ) ≤ c →
        c * (((110997859 : ℝ) / 100000000) ^ 2 + 1) < s_lo ^ (6 - k) →
        c < tfcgShareReal q₀ k := by
      intro k hk c hc hnum
      rw [hrew_k k hk, lt_div_iff₀ hden_pos]
      have h1 : c * (q₀ ^ 2 + 1) ≤ c * (((110997859 : ℝ) / 100000000) ^ 2 + 1) :=
        mul_le_mul_of_nonneg_left hq2_hi hc
      have h3 : s_lo ^ (6 - k) < Real.sqrt q₀ ^ (6 - k) :=
        pow_lt_pow_left₀ hsq_lo (by positivity) (by omega)
      exact lt_of_le_of_lt h1 (lt_trans hnum h3)
    have bound_hi : ∀ (k : ℕ) (hk : k ≤ 4) (c : ℝ), (0 : ℝ) ≤ c →
        s_hi ^ (6 - k) < c * (((110997858 : ℝ) / 100000000) ^ 2 + 1) →
        tfcgShareReal q₀ k < c := by
      intro k hk c hc hnum
      rw [hrew_k k hk, div_lt_iff₀ hden_pos]
      have h1 : Real.sqrt q₀ ^ (6 - k) < s_hi ^ (6 - k) :=
        pow_lt_pow_left₀ hsq_hi hsq_pos.le (by omega)
      have h3 : c * (((110997858 : ℝ) / 100000000) ^ 2 + 1) ≤ c * (q₀ ^ 2 + 1) :=
        mul_le_mul_of_nonneg_left hq2_lo hc
      exact lt_of_lt_of_le (lt_trans h1 hnum) h3
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact bound_lo 0 (by decide) _ (by positivity) (by dsimp only [s_lo]; norm_num)
    · exact bound_hi 0 (by decide) _ (by positivity) (by dsimp only [s_hi]; norm_num)
    · exact bound_lo 1 (by decide) _ (by positivity) (by dsimp only [s_lo]; norm_num)
    · exact bound_hi 1 (by decide) _ (by positivity) (by dsimp only [s_hi]; norm_num)
    · exact bound_lo 2 (by decide) _ (by positivity) (by dsimp only [s_lo]; norm_num)
    · exact bound_hi 2 (by decide) _ (by positivity) (by dsimp only [s_hi]; norm_num)
    · exact bound_lo 3 (by decide) _ (by positivity) (by dsimp only [s_lo]; norm_num)
    · exact bound_hi 3 (by decide) _ (by positivity) (by dsimp only [s_hi]; norm_num)
    · exact bound_lo 4 (by decide) _ (by positivity) (by dsimp only [s_lo]; norm_num)
    · exact bound_hi 4 (by decide) _ (by positivity) (by dsimp only [s_hi]; norm_num)
  · -- Enclosures on k2PionSphereScale and k1FccLadderScale
    intro m_N hN_lo hN_hi
    set m_pi : ℝ := (13957039 : ℝ) / 100000
    have hN_pos : (0 : ℝ) < m_N := lt_of_lt_of_le (by positivity) hN_lo
    have hmpi_ne : m_pi ≠ 0 := by dsimp only [m_pi]; norm_num
    have hpi_lo : (3141592 : ℝ) / 1000000 < Real.pi := by linarith [Real.pi_gt_d6]
    have hpi_hi : Real.pi < (3141593 : ℝ) / 1000000 := by linarith [Real.pi_lt_d6]
    have hpi_pos : (0 : ℝ) < Real.pi := Real.pi_pos
    have hpi2_lo : ((3141592 : ℝ) / 1000000) ^ 2 < Real.pi ^ 2 :=
      pow_lt_pow_left₀ hpi_lo (by positivity) (by decide)
    have hpi2_hi : Real.pi ^ 2 < ((3141593 : ℝ) / 1000000) ^ 2 :=
      pow_lt_pow_left₀ hpi_hi hpi_pos.le (by decide)
    have hpi4_lo : ((3141592 : ℝ) / 1000000) ^ 4 < (Real.pi ^ 2) ^ 2 := by
      have : ((3141592 : ℝ) / 1000000) ^ 4 = (((3141592 : ℝ) / 1000000) ^ 2) ^ 2 := by ring
      rw [this]
      exact pow_lt_pow_left₀ hpi2_lo (by positivity) (by decide)
    have hpi4_hi : (Real.pi ^ 2) ^ 2 < ((3141593 : ℝ) / 1000000) ^ 4 := by
      have : ((3141593 : ℝ) / 1000000) ^ 4 = (((3141593 : ℝ) / 1000000) ^ 2) ^ 2 := by ring
      rw [this]
      exact pow_lt_pow_left₀ hpi2_hi (by positivity) (by decide)
    have hsc := hscales m_pi m_N hN_pos.ne' hmpi_ne
    have hcube_k2 := hsc.1
    have hcube_k1 : 6561 * (k1FccLadderScale m_pi m_N * m_N) ^ 3 =
        12 * (Real.pi ^ 2) ^ 2 * m_pi ^ 6 := by
      calc 6561 * (k1FccLadderScale m_pi m_N * m_N) ^ 3
          = 6561 * (k1FccLadderScale m_pi m_N) ^ 3 * m_N ^ 3 := by ring
        _ = 2048 * Real.pi ^ 2 * (k2PionSphereScale m_pi m_N) ^ 3 * m_N ^ 3 := by rw [← hsc.2]
        _ = 4 * Real.pi ^ 2 * (512 * (k2PionSphereScale m_pi m_N * m_N) ^ 3) := by ring
        _ = 12 * (Real.pi ^ 2) ^ 2 * m_pi ^ 6 := by rw [hcube_k2]; ring
    have hk2_nn : (0 : ℝ) ≤ k2PionSphereScale m_pi m_N := by unfold k2PionSphereScale; positivity
    have hk1_nn : (0 : ℝ) ≤ k1FccLadderScale m_pi m_N := by unfold k1FccLadderScale; positivity
    have hmN3_lo : ((938998 : ℝ) / 1000) ^ 3 ≤ m_N ^ 3 :=
      pow_le_pow_left₀ (by positivity) hN_lo 3
    have hmN3_hi : m_N ^ 3 ≤ ((939002 : ℝ) / 1000) ^ 3 :=
      pow_le_pow_left₀ hN_pos.le hN_hi 3
    refine ⟨?_, ?_, ?_, ?_⟩
    · apply lt_of_cube_lt_nonneg (by positivity)
      have h1 : 512 * (((8022 : ℝ) / 1000) ^ 3 * m_N ^ 3) ≤
          512 * (((8022 : ℝ) / 1000) ^ 3 * ((939002 : ℝ) / 1000) ^ 3) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hmN3_hi (by positivity)) (by positivity)
      have h2 : 512 * (((8022 : ℝ) / 1000) ^ 3 * ((939002 : ℝ) / 1000) ^ 3) <
          3 * ((3141592 : ℝ) / 1000000) ^ 2 * m_pi ^ 6 := by dsimp only [m_pi]; norm_num
      have h3 : 3 * ((3141592 : ℝ) / 1000000) ^ 2 * m_pi ^ 6 < 3 * Real.pi ^ 2 * m_pi ^ 6 :=
        mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_left hpi2_lo (by positivity)) (by positivity)
      have h4 : 512 * (((8022 : ℝ) / 1000) ^ 3 * m_N ^ 3) <
          512 * ((k2PionSphereScale m_pi m_N) ^ 3 * m_N ^ 3) := by
        calc 512 * (((8022 : ℝ) / 1000) ^ 3 * m_N ^ 3)
            < 3 * Real.pi ^ 2 * m_pi ^ 6 := lt_of_le_of_lt h1 (lt_trans h2 h3)
          _ = 512 * (k2PionSphereScale m_pi m_N * m_N) ^ 3 := hcube_k2.symm
          _ = 512 * ((k2PionSphereScale m_pi m_N) ^ 3 * m_N ^ 3) := by ring
      exact lt_of_mul_lt_mul_right (lt_of_mul_lt_mul_left h4 (by positivity)) (by positivity)
    · apply lt_of_cube_lt_nonneg hk2_nn
      have h1 : 3 * Real.pi ^ 2 * m_pi ^ 6 < 3 * ((3141593 : ℝ) / 1000000) ^ 2 * m_pi ^ 6 :=
        mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_left hpi2_hi (by positivity)) (by positivity)
      have h2 : 3 * ((3141593 : ℝ) / 1000000) ^ 2 * m_pi ^ 6 <
          512 * (((8023 : ℝ) / 1000) ^ 3 * ((938998 : ℝ) / 1000) ^ 3) := by dsimp only [m_pi]; norm_num
      have h3 : 512 * (((8023 : ℝ) / 1000) ^ 3 * ((938998 : ℝ) / 1000) ^ 3) ≤
          512 * (((8023 : ℝ) / 1000) ^ 3 * m_N ^ 3) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hmN3_lo (by positivity)) (by positivity)
      have h4 : 512 * ((k2PionSphereScale m_pi m_N) ^ 3 * m_N ^ 3) <
          512 * (((8023 : ℝ) / 1000) ^ 3 * m_N ^ 3) := by
        calc 512 * ((k2PionSphereScale m_pi m_N) ^ 3 * m_N ^ 3)
            = 512 * (k2PionSphereScale m_pi m_N * m_N) ^ 3 := by ring
          _ = 3 * Real.pi ^ 2 * m_pi ^ 6 := hcube_k2
          _ < 512 * (((8023 : ℝ) / 1000) ^ 3 * m_N ^ 3) := lt_of_lt_of_le (lt_trans h1 h2) h3
      exact lt_of_mul_lt_mul_right (lt_of_mul_lt_mul_left h4 (by positivity)) (by positivity)
    · apply lt_of_cube_lt_nonneg (by positivity)
      have h1 : 6561 * (((11673 : ℝ) / 1000) ^ 3 * m_N ^ 3) ≤
          6561 * (((11673 : ℝ) / 1000) ^ 3 * ((939002 : ℝ) / 1000) ^ 3) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hmN3_hi (by positivity)) (by positivity)
      have h2 : 6561 * (((11673 : ℝ) / 1000) ^ 3 * ((939002 : ℝ) / 1000) ^ 3) <
          12 * ((3141592 : ℝ) / 1000000) ^ 4 * m_pi ^ 6 := by dsimp only [m_pi]; norm_num
      have h3 : 12 * ((3141592 : ℝ) / 1000000) ^ 4 * m_pi ^ 6 <
          12 * (Real.pi ^ 2) ^ 2 * m_pi ^ 6 :=
        mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_left hpi4_lo (by positivity)) (by positivity)
      have h4 : 6561 * (((11673 : ℝ) / 1000) ^ 3 * m_N ^ 3) <
          6561 * ((k1FccLadderScale m_pi m_N) ^ 3 * m_N ^ 3) := by
        calc 6561 * (((11673 : ℝ) / 1000) ^ 3 * m_N ^ 3)
            < 12 * (Real.pi ^ 2) ^ 2 * m_pi ^ 6 := lt_of_le_of_lt h1 (lt_trans h2 h3)
          _ = 6561 * (k1FccLadderScale m_pi m_N * m_N) ^ 3 := hcube_k1.symm
          _ = 6561 * ((k1FccLadderScale m_pi m_N) ^ 3 * m_N ^ 3) := by ring
      exact lt_of_mul_lt_mul_right (lt_of_mul_lt_mul_left h4 (by positivity)) (by positivity)
    · apply lt_of_cube_lt_nonneg hk1_nn
      have h1 : 12 * (Real.pi ^ 2) ^ 2 * m_pi ^ 6 <
          12 * ((3141593 : ℝ) / 1000000) ^ 4 * m_pi ^ 6 :=
        mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_left hpi4_hi (by positivity)) (by positivity)
      have h2 : 12 * ((3141593 : ℝ) / 1000000) ^ 4 * m_pi ^ 6 <
          6561 * (((11674 : ℝ) / 1000) ^ 3 * ((938998 : ℝ) / 1000) ^ 3) := by dsimp only [m_pi]; norm_num
      have h3 : 6561 * (((11674 : ℝ) / 1000) ^ 3 * ((938998 : ℝ) / 1000) ^ 3) ≤
          6561 * (((11674 : ℝ) / 1000) ^ 3 * m_N ^ 3) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hmN3_lo (by positivity)) (by positivity)
      have h4 : 6561 * ((k1FccLadderScale m_pi m_N) ^ 3 * m_N ^ 3) <
          6561 * (((11674 : ℝ) / 1000) ^ 3 * m_N ^ 3) := by
        calc 6561 * ((k1FccLadderScale m_pi m_N) ^ 3 * m_N ^ 3)
            = 6561 * (k1FccLadderScale m_pi m_N * m_N) ^ 3 := by ring
          _ = 12 * (Real.pi ^ 2) ^ 2 * m_pi ^ 6 := hcube_k1
          _ < 6561 * (((11674 : ℝ) / 1000) ^ 3 * m_N ^ 3) := lt_of_lt_of_le (lt_trans h1 h2) h3
      exact lt_of_mul_lt_mul_right (lt_of_mul_lt_mul_left h4 (by positivity)) (by positivity)

end QOU.Transcendental.Nuclear.HalfTwistDihedralFramingReal
