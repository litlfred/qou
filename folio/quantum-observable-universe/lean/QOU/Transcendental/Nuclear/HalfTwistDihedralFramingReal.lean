import QOU.Nuclear.HalfTwistDihedralFramingAndPionSphereLadder
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Real.Pi.Bounds

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Archimedean `ℝ` Identities for `TF-CG` Dihedral Half-Twist Shares & `K2` Pion-Sphere Ladder Scale

Archimedean step: T3 `halfTwistDihedral_and_pionSphereK2_real_package`

Bean `qou-ac2t` (Stage-`T5` single-theorem Archimedean companion to
`QOU.Nuclear.HalfTwistDihedralFramingAndPionSphereLadder`, keeping `transcendental-per-theorem`
debt `= 0`).

Certifies over `ℝ`, symbolically in `q` and in the masses:
1. The cleared five-class `TF-CG` share identity `(q² + 1) · s_k(q) = (√q)^(6 − k)` for
   `s_k(q) = (√q)^(4 − k) / (q + q⁻¹)`, every `q > 0` and `0 ≤ k ≤ 4`.
2. The `K2` pion-sphere cube law `512 · (a_K2 · m_N)³ = 3 π² · m_π⁶` and the exact three-scale
   link `2048 · π² · a_K2³ = 6561 · a_K1³` with the `K1` `(3 / 2) λ̄_π`-FCC scale.

Evaluation at `q₀` and at measured masses (`s_0(q₀) ≈ 0.6127`, `s_4(q₀) ≈ 0.4973 < 1/2`,
`a_K2 ≈ 8.02 MeV`, `a_K1 ≈ 11.67 MeV`) lives in the block's "Evaluation at q₀" paragraph, not
in Lean (owner card 2026-12-11, "Extend the Dec 7 rule to all"; the windowed enclosures are
archived in fsh-guts, `retired-lean/q0-windows-2026-12-11/`).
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
Certifies the real `HalfTwistRibbonDatum ℝ` cleared five-class `TF-CG` share identity and the
`K2` vs `K1` Pauli-ladder cube law and cube ratio, symbolic in `q` and the masses. -/
theorem halfTwistDihedral_and_pionSphereK2_real_package :
    (∀ q > (0 : ℝ), ∀ k : ℕ, k ≤ 4 →
      (q ^ 2 + 1) * tfcgShareReal q k = (Real.sqrt q) ^ (6 - k)) ∧
    (∀ m_pi m_N : ℝ, m_N ≠ 0 → m_pi ≠ 0 →
      512 * (k2PionSphereScale m_pi m_N * m_N) ^ 3 = 3 * Real.pi ^ 2 * m_pi ^ 6 ∧
      2048 * Real.pi ^ 2 * (k2PionSphereScale m_pi m_N) ^ 3 =
        6561 * (k1FccLadderScale m_pi m_N) ^ 3) := by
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
  exact ⟨hpoly, hscales⟩

end QOU.Transcendental.Nuclear.HalfTwistDihedralFramingReal
