import QOU.FluidDynamics.EquatorialPolarKineticAndSimplicialHodge
import QOU.Transcendental.Nuclear.FccPauliKineticSymReal
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# Archimedean `ℝ` Companion for Equatorial Polar Diffusivity Ratio (`ν_{q₀} / ν_1`) & Pion-Sphere Fermi Slope

Archimedean step: T3 `equatorialPolarViscosity_and_pionSphere_real_package`

Lives **inside** `QOU/Transcendental/FluidDynamics/` (`outside boundary: 0` preserved, single
Archimedean statement `debt: 0`): evaluates over `ℝ` the equatorial polar scalar diffusivity ratio
`ν_q / ν_1 = ((q + q⁻¹)(ln q)²) / (2 q (1 - q⁻¹)²)` and bare pion-sphere Fermi kinetic symmetry
slope `a_kin^sphere(m_π, m_N) = (1 / 6)(9π / 8)^{2/3} (m_π² / m_N)` (`Theorem 1.1(3)` and
`Theorem 1.2(2)` of `qou-5p1k`):

* Certifies `1.004536 < ν_{q₀} / ν_1 < 1.004538` across the proton-pinned interval
  `1.10997858 ≤ q₀ ≤ 1.10997859` (`ν_{q₀} / ν_1 = 1.0045367377...`, `+0.4537%`).
* Certifies `512 · (a_kin^sphere · m_N)³ = 3 π² · m_π⁶`, the zero-fit cube-ratio identity
  `9 · (a_sym^kin,FCC)³ = 4 π² · (a_kin^sphere)³`, and rational enclosures
  `8.028 < a_kin^sphere(m_π, m_p) < 8.029 MeV` and `8.023 < a_kin^sphere(m_π, m_N) < 8.024 MeV`.

-- Ref: [podles1987]
-- Ref: [woronowicz1987]
-/

set_option autoImplicit false

namespace QOU.Transcendental.FluidDynamics.EquatorialPolarViscosityRatioReal

open QOU.Nuclear.Level3ATwoRowIsobaricParabola
open QOU.Transcendental.Nuclear.FccPauliKineticSymReal

/-- Equatorial polar scalar diffusivity / quantum-pressure viscosity ratio
`ν_q / ν_1 = ((q + q⁻¹)(ln q)²) / (2 q (1 - q⁻¹)²)` (`Theorem 1.1(3)`). -/
noncomputable def equatorialPolarViscosityRatio (q : ℝ) : ℝ :=
  ((q + q⁻¹) * (Real.log q) ^ 2) / (2 * q * (1 - q⁻¹) ^ 2)

/-- Zero-fit bare pion-sphere Fermi kinetic symmetry slope
`a_kin^sphere(m_π, m_N) = (1 / 6) · (9π / 8)^{2/3} · (m_π² / m_N)` (`r_0 = λ̄_π`, `Theorem 1.2(2)`). -/
noncomputable def pionSphereKineticSymSlope (m_pi m_N : ℝ) : ℝ :=
  (1 / 6 : ℝ) * (((9 * Real.pi) / 8) ^ ((2 : ℝ) / 3)) * (m_pi ^ 2 / m_N)

/-- **Single Archimedean `ℝ` Realisation & Certified Enclosures (`T3`):**
1. Cleared diffusivity lock `2 q (1 - q⁻¹)² · (ν_q / ν_1) = (q + q⁻¹) (ln q)²` for `q ≠ 0, q ≠ 1`;
2. Cleared pion-sphere cube law `512 · (a_kin^sphere(m_π, m_N) · m_N)³ = 3 π² · m_π⁶` and
   `Λ_FCC`-to-sphere cube ratio `9 · (a_sym^kin,FCC(m_π, m_N))³ = 4 π² · (a_kin^sphere(m_π, m_N))³`
   for `m_N ≠ 0`;
3. Rational enclosure `1.004536 < ν_{q₀} / ν_1 < 1.004538` on `1.10997858 ≤ q₀ ≤ 1.10997859`;
4. Rational enclosures `8.028 < a_kin^sphere(m_π, m_p) < 8.029 MeV` and
   `8.023 < a_kin^sphere(m_π, m_N) < 8.024 MeV` at `m_π = 139.57039 MeV`. -/
theorem equatorialPolarViscosity_and_pionSphere_real_package
    {q₀ m_p m_N : ℝ}
    (hq_lo : (110997858 : ℝ) / 100000000 ≤ q₀)
    (hq_hi : q₀ ≤ (110997859 : ℝ) / 100000000)
    (hp_lo : (938272088 : ℝ) / 1000000 ≤ m_p)
    (hp_hi : m_p ≤ (938272090 : ℝ) / 1000000)
    (hN_lo : (938918000 : ℝ) / 1000000 ≤ m_N)
    (hN_hi : m_N ≤ (938919000 : ℝ) / 1000000) :
    (∀ q : ℝ, q ≠ 0 → q ≠ 1 →
      2 * q * (1 - q⁻¹) ^ 2 * equatorialPolarViscosityRatio q =
        (q + q⁻¹) * (Real.log q) ^ 2) ∧
      (∀ m_pi m_B : ℝ, m_B ≠ 0 →
        512 * (pionSphereKineticSymSlope m_pi m_B * m_B) ^ 3 = 3 * Real.pi ^ 2 * m_pi ^ 6 ∧
          9 * (fccPauliKineticSymSlope m_pi m_B) ^ 3 =
            4 * Real.pi ^ 2 * (pionSphereKineticSymSlope m_pi m_B) ^ 3) ∧
      ((1004536 : ℝ) / 1000000 < equatorialPolarViscosityRatio q₀ ∧
        equatorialPolarViscosityRatio q₀ < (1004538 : ℝ) / 1000000) ∧
      (let m_pi : ℝ := (13957039 : ℝ) / 100000
       (8028 : ℝ) / 1000 < pionSphereKineticSymSlope m_pi m_p ∧
         pionSphereKineticSymSlope m_pi m_p < (8029 : ℝ) / 1000 ∧
         (8023 : ℝ) / 1000 < pionSphereKineticSymSlope m_pi m_N ∧
         pionSphereKineticSymSlope m_pi m_N < (8024 : ℝ) / 1000) := by
  have hlock_all :
      ∀ q : ℝ, q ≠ 0 → q ≠ 1 →
        2 * q * (1 - q⁻¹) ^ 2 * equatorialPolarViscosityRatio q =
          (q + q⁻¹) * (Real.log q) ^ 2 := by
    intro q hq0 hq1
    have hden : 2 * q * (1 - q⁻¹) ^ 2 ≠ 0 := by
      have h1 : 1 - q⁻¹ ≠ 0 := by
        intro hzero
        have hinv : q⁻¹ = 1 := by linarith
        have : q = 1 := by
          calc q = q * 1 := by ring
            _ = q * q⁻¹ := by rw [← hinv]
            _ = 1 := mul_inv_cancel₀ hq0
        exact hq1 this
      exact mul_ne_zero (mul_ne_zero (by norm_num) hq0) (pow_ne_zero 2 h1)
    unfold equatorialPolarViscosityRatio
    exact mul_div_cancel₀ _ hden
  have hsphere_all :
      ∀ m_pi m_B : ℝ, m_B ≠ 0 →
        512 * (pionSphereKineticSymSlope m_pi m_B * m_B) ^ 3 = 3 * Real.pi ^ 2 * m_pi ^ 6 ∧
          9 * (fccPauliKineticSymSlope m_pi m_B) ^ 3 =
            4 * Real.pi ^ 2 * (pionSphereKineticSymSlope m_pi m_B) ^ 3 := by
    intro m_pi m_B hmB
    have hbase_s : (0 : ℝ) ≤ (9 * Real.pi) / 8 := by
      have := Real.pi_pos
      positivity
    have hrpow_s : ((((9 * Real.pi) / 8) ^ ((2 : ℝ) / 3)) ^ (3 : ℕ)) =
        ((9 * Real.pi) / 8) ^ (2 : ℕ) := by
      rw [← Real.rpow_natCast (((9 * Real.pi) / 8) ^ ((2 : ℝ) / 3)) 3,
        ← Real.rpow_mul hbase_s]
      have h2 : ((2 : ℝ) / 3) * ((3 : ℕ) : ℝ) = ((2 : ℕ) : ℝ) := by norm_num
      rw [h2, Real.rpow_natCast]
    have hsimp_s : pionSphereKineticSymSlope m_pi m_B * m_B =
        (1 / 6 : ℝ) * (((9 * Real.pi) / 8) ^ ((2 : ℝ) / 3)) * m_pi ^ 2 := by
      unfold pionSphereKineticSymSlope
      field_simp [hmB]
    have hcube_s : 512 * (pionSphereKineticSymSlope m_pi m_B * m_B) ^ 3 =
        3 * Real.pi ^ 2 * m_pi ^ 6 := by
      rw [hsimp_s, mul_pow, mul_pow, hrpow_s]
      ring
    have hbase_f : (0 : ℝ) ≤ (3 * Real.pi ^ 2) / 4 := by positivity
    have hrpow_f : ((((3 * Real.pi ^ 2) / 4) ^ ((2 : ℝ) / 3)) ^ (3 : ℕ)) =
        ((3 * Real.pi ^ 2) / 4) ^ (2 : ℕ) := by
      rw [← Real.rpow_natCast (((3 * Real.pi ^ 2) / 4) ^ ((2 : ℝ) / 3)) 3,
        ← Real.rpow_mul hbase_f]
      have h2 : ((2 : ℝ) / 3) * ((3 : ℕ) : ℝ) = ((2 : ℕ) : ℝ) := by norm_num
      rw [h2, Real.rpow_natCast]
    have hsimp_f : fccPauliKineticSymSlope m_pi m_B * m_B =
        (1 / 6 : ℝ) * (((3 * Real.pi ^ 2) / 4) ^ ((2 : ℝ) / 3)) * m_pi ^ 2 := by
      unfold fccPauliKineticSymSlope
      field_simp [hmB]
    have hcube_f : 384 * (fccPauliKineticSymSlope m_pi m_B * m_B) ^ 3 =
        Real.pi ^ 4 * m_pi ^ 6 := by
      rw [hsimp_f, mul_pow, mul_pow, hrpow_f]
      ring
    refine ⟨hcube_s, ?_⟩
    have hmB3 : m_B ^ 3 ≠ 0 := pow_ne_zero 3 hmB
    apply mul_right_cancel₀ hmB3
    apply mul_left_cancel₀ (by norm_num : (128 : ℝ) ≠ 0)
    calc 128 * (9 * (fccPauliKineticSymSlope m_pi m_B) ^ 3 * m_B ^ 3)
        = 3 * (384 * (fccPauliKineticSymSlope m_pi m_B * m_B) ^ 3) := by ring
      _ = 3 * (Real.pi ^ 4 * m_pi ^ 6) := by rw [hcube_f]
      _ = Real.pi ^ 2 * (3 * Real.pi ^ 2 * m_pi ^ 6) := by ring
      _ = Real.pi ^ 2 * (512 * (pionSphereKineticSymSlope m_pi m_B * m_B) ^ 3) := by rw [← hcube_s]
      _ = 128 * (4 * Real.pi ^ 2 * (pionSphereKineticSymSlope m_pi m_B) ^ 3 * m_B ^ 3) := by ring
  refine ⟨hlock_all, hsphere_all, ?_, ?_⟩
  · -- Enclosure 1.004536 < equatorialPolarViscosityRatio q₀ < 1.004538
    have hq_pos : (0 : ℝ) < q₀ := by linarith
    have hq_gt1 : (1 : ℝ) < q₀ := by linarith
    set u_lo : ℝ := (10434070 : ℝ) / 100000000
    set u_hi : ℝ := (10434075 : ℝ) / 100000000
    -- Upper bound on Real.log q₀ via sum_le_exp_of_nonneg at n = 6:
    have hsum_hi := Real.sum_le_exp_of_nonneg (show (0 : ℝ) ≤ u_hi by positivity) 6
    have hq_lt_exp : q₀ < Real.exp u_hi := by
      have hnum_hi : ((110997859 : ℝ) / 100000000) <
          ∑ i ∈ Finset.range 6, u_hi ^ i / (i.factorial : ℝ) := by
        simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
        norm_num [u_hi]
      exact lt_of_le_of_lt hq_hi (lt_of_lt_of_le hnum_hi hsum_hi)
    have hlog_hi : Real.log q₀ < u_hi := (Real.log_lt_iff_lt_exp hq_pos).mpr hq_lt_exp
    -- Lower bound on Real.log q₀ via Real.exp_bound at n = 6:
    have hexp_bd := Real.exp_bound (x := u_lo)
      (by rw [abs_of_nonneg (by positivity)]; norm_num [u_lo]) (n := 6) (by decide)
    have hexp_lt_q : Real.exp u_lo < q₀ := by
      have habs := (abs_le.mp hexp_bd).2
      have hle_exp :
          Real.exp u_lo ≤
            (∑ m ∈ Finset.range 6, u_lo ^ m / (m.factorial : ℝ)) +
              |u_lo| ^ 6 * ((Nat.succ 6 : ℝ) / ((Nat.factorial 6 : ℝ) * (6 : ℝ))) := by
        linarith
      have hnum_lo :
          (∑ m ∈ Finset.range 6, u_lo ^ m / (m.factorial : ℝ)) +
            |u_lo| ^ 6 * ((Nat.succ 6 : ℝ) / ((Nat.factorial 6 : ℝ) * (6 : ℝ))) <
          (110997858 : ℝ) / 100000000 := by
        rw [abs_of_nonneg (show (0 : ℝ) ≤ u_lo by positivity)]
        simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial, Nat.succ_eq_add_one]
        norm_num [u_lo]
      exact lt_of_le_of_lt hle_exp (lt_of_lt_of_le hnum_lo hq_lo)
    have hlog_lo : u_lo < Real.log q₀ := (Real.lt_log_iff_exp_lt hq_pos).mpr hexp_lt_q
    have hlog_pos : (0 : ℝ) < Real.log q₀ := lt_trans (by positivity) hlog_lo
    have hlog_sq_lo : u_lo ^ 2 < (Real.log q₀) ^ 2 :=
      pow_lt_pow_left₀ hlog_lo (by positivity) (by decide)
    have hlog_sq_hi : (Real.log q₀) ^ 2 < u_hi ^ 2 :=
      pow_lt_pow_left₀ hlog_hi hlog_pos.le (by decide)
    -- Rewrite equatorialPolarViscosityRatio q₀ = ((q₀² + 1) * (log q₀)²) / (2 * (q₀ - 1)²)
    have hqm1_pos : (0 : ℝ) < q₀ - 1 := by linarith
    have hden_pos : (0 : ℝ) < 2 * (q₀ - 1) ^ 2 := by positivity
    have hrew : equatorialPolarViscosityRatio q₀ =
        ((q₀ ^ 2 + 1) * (Real.log q₀) ^ 2) / (2 * (q₀ - 1) ^ 2) := by
      unfold equatorialPolarViscosityRatio
      have hq_ne : q₀ ≠ 0 := hq_pos.ne'
      have hqm1_ne : q₀ - 1 ≠ 0 := hqm1_pos.ne'
      have h1_ne : 1 - q₀⁻¹ ≠ 0 := by
        intro hz
        have : q₀⁻¹ = 1 := by linarith
        have : q₀ = 1 := by
          calc q₀ = q₀ * 1 := by ring
            _ = q₀ * q₀⁻¹ := by rw [← this]
            _ = 1 := mul_inv_cancel₀ hq_ne
        linarith
      field_simp [hq_ne, hqm1_ne, h1_ne]
    rw [hrew]
    have hq2_lo : ((110997858 : ℝ) / 100000000) ^ 2 ≤ q₀ ^ 2 :=
      pow_le_pow_left₀ (by positivity) hq_lo 2
    have hq2_hi : q₀ ^ 2 ≤ ((110997859 : ℝ) / 100000000) ^ 2 :=
      pow_le_pow_left₀ hq_pos.le hq_hi 2
    have hqm1_hi : (q₀ - 1) ^ 2 ≤ ((10997859 : ℝ) / 100000000) ^ 2 :=
      pow_le_pow_left₀ (by linarith) (by linarith) 2
    have hqm1_lo : ((10997858 : ℝ) / 100000000) ^ 2 ≤ (q₀ - 1) ^ 2 :=
      pow_le_pow_left₀ (by positivity) (by linarith) 2
    constructor
    · rw [lt_div_iff₀ hden_pos]
      have h1 : ((1004536 : ℝ) / 1000000) * (2 * (q₀ - 1) ^ 2) ≤
          ((1004536 : ℝ) / 1000000) * (2 * ((10997859 : ℝ) / 100000000) ^ 2) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hqm1_hi (by positivity)) (by positivity)
      have h2 : ((1004536 : ℝ) / 1000000) * (2 * ((10997859 : ℝ) / 100000000) ^ 2) <
          (((110997858 : ℝ) / 100000000) ^ 2 + 1) * u_lo ^ 2 := by
        norm_num [u_lo]
      have h3 : (((110997858 : ℝ) / 100000000) ^ 2 + 1) * u_lo ^ 2 <
          (q₀ ^ 2 + 1) * (Real.log q₀) ^ 2 := by
        calc (((110997858 : ℝ) / 100000000) ^ 2 + 1) * u_lo ^ 2
            ≤ (q₀ ^ 2 + 1) * u_lo ^ 2 :=
              mul_le_mul_of_nonneg_right (add_le_add_right hq2_lo 1) (by positivity)
          _ < (q₀ ^ 2 + 1) * (Real.log q₀) ^ 2 :=
              mul_lt_mul_of_pos_left hlog_sq_lo (by positivity)
      exact lt_of_le_of_lt h1 (lt_trans h2 h3)
    · rw [div_lt_iff₀ hden_pos]
      have h1 : (q₀ ^ 2 + 1) * (Real.log q₀) ^ 2 <
          (((110997859 : ℝ) / 100000000) ^ 2 + 1) * u_hi ^ 2 := by
        calc (q₀ ^ 2 + 1) * (Real.log q₀) ^ 2
            < (q₀ ^ 2 + 1) * u_hi ^ 2 :=
              mul_lt_mul_of_pos_left hlog_sq_hi (by positivity)
          _ ≤ (((110997859 : ℝ) / 100000000) ^ 2 + 1) * u_hi ^ 2 :=
              mul_le_mul_of_nonneg_right (add_le_add_right hq2_hi 1) (by positivity)
      have h2 : (((110997859 : ℝ) / 100000000) ^ 2 + 1) * u_hi ^ 2 <
          ((1004538 : ℝ) / 1000000) * (2 * ((10997858 : ℝ) / 100000000) ^ 2) := by
        norm_num [u_hi]
      have h3 : ((1004538 : ℝ) / 1000000) * (2 * ((10997858 : ℝ) / 100000000) ^ 2) ≤
          ((1004538 : ℝ) / 1000000) * (2 * (q₀ - 1) ^ 2) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hqm1_lo (by positivity)) (by positivity)
      exact lt_of_lt_of_le (lt_trans h1 h2) h3
  · -- Enclosures on pionSphereKineticSymSlope at m_p and m_N
    dsimp only
    set m_pi : ℝ := (13957039 : ℝ) / 100000
    have hpi_lo : (3141592 : ℝ) / 1000000 < Real.pi := by linarith [Real.pi_gt_d6]
    have hpi_hi : Real.pi < (3141593 : ℝ) / 1000000 := by linarith [Real.pi_lt_d6]
    have hpi_pos : (0 : ℝ) < Real.pi := Real.pi_pos
    have hpi2_lo : ((3141592 : ℝ) / 1000000) ^ 2 < Real.pi ^ 2 :=
      pow_lt_pow_left₀ hpi_lo (by positivity) (by decide)
    have hpi2_hi : Real.pi ^ 2 < ((3141593 : ℝ) / 1000000) ^ 2 :=
      pow_lt_pow_left₀ hpi_hi hpi_pos.le (by decide)
    have hp_pos : (0 : ℝ) < m_p := by linarith
    have hN_pos : (0 : ℝ) < m_N := by linarith
    have hcube_p := (hsphere_all m_pi m_p hp_pos.ne').1
    have hcube_N := (hsphere_all m_pi m_N hN_pos.ne').1
    have has_p_nn : 0 ≤ pionSphereKineticSymSlope m_pi m_p := by
      unfold pionSphereKineticSymSlope; positivity
    have has_N_nn : 0 ≤ pionSphereKineticSymSlope m_pi m_N := by
      unfold pionSphereKineticSymSlope; positivity
    refine ⟨?_, ?_, ?_, ?_⟩
    · apply lt_of_cube_lt_nonneg has_p_nn
      have hmp3 : m_p ^ 3 ≤ ((938272090 : ℝ) / 1000000) ^ 3 :=
        pow_le_pow_left₀ hp_pos.le hp_hi 3
      have h1 : 512 * (((8028 : ℝ) / 1000) ^ 3 * m_p ^ 3) ≤
          512 * (((8028 : ℝ) / 1000) ^ 3 * ((938272090 : ℝ) / 1000000) ^ 3) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hmp3 (by positivity)) (by positivity)
      have h2 : 512 * (((8028 : ℝ) / 1000) ^ 3 * ((938272090 : ℝ) / 1000000) ^ 3) <
          3 * ((3141592 : ℝ) / 1000000) ^ 2 * m_pi ^ 6 := by norm_num [m_pi]
      have h3 : 3 * ((3141592 : ℝ) / 1000000) ^ 2 * m_pi ^ 6 < 3 * Real.pi ^ 2 * m_pi ^ 6 :=
        mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_left hpi2_lo (by positivity)) (by positivity)
      have h4 : 512 * (((8028 : ℝ) / 1000) ^ 3 * m_p ^ 3) <
          512 * ((pionSphereKineticSymSlope m_pi m_p) ^ 3 * m_p ^ 3) := by
        calc 512 * (((8028 : ℝ) / 1000) ^ 3 * m_p ^ 3)
            < 3 * Real.pi ^ 2 * m_pi ^ 6 := lt_of_le_of_lt h1 (lt_trans h2 h3)
          _ = 512 * (pionSphereKineticSymSlope m_pi m_p * m_p) ^ 3 := hcube_p.symm
          _ = 512 * ((pionSphereKineticSymSlope m_pi m_p) ^ 3 * m_p ^ 3) := by ring
      exact lt_of_mul_lt_mul_right (lt_of_mul_lt_mul_left h4 (by positivity)) (by positivity)
    · apply lt_of_cube_lt_nonneg (by positivity)
      have hmp3 : ((938272088 : ℝ) / 1000000) ^ 3 ≤ m_p ^ 3 :=
        pow_le_pow_left₀ (by positivity) hp_lo 3
      have h1 : 3 * Real.pi ^ 2 * m_pi ^ 6 < 3 * ((3141593 : ℝ) / 1000000) ^ 2 * m_pi ^ 6 :=
        mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_left hpi2_hi (by positivity)) (by positivity)
      have h2 : 3 * ((3141593 : ℝ) / 1000000) ^ 2 * m_pi ^ 6 <
          512 * (((8029 : ℝ) / 1000) ^ 3 * ((938272088 : ℝ) / 1000000) ^ 3) := by norm_num [m_pi]
      have h3 : 512 * (((8029 : ℝ) / 1000) ^ 3 * ((938272088 : ℝ) / 1000000) ^ 3) ≤
          512 * (((8029 : ℝ) / 1000) ^ 3 * m_p ^ 3) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hmp3 (by positivity)) (by positivity)
      have h4 : 512 * ((pionSphereKineticSymSlope m_pi m_p) ^ 3 * m_p ^ 3) <
          512 * (((8029 : ℝ) / 1000) ^ 3 * m_p ^ 3) := by
        calc 512 * ((pionSphereKineticSymSlope m_pi m_p) ^ 3 * m_p ^ 3)
            = 512 * (pionSphereKineticSymSlope m_pi m_p * m_p) ^ 3 := by ring
          _ = 3 * Real.pi ^ 2 * m_pi ^ 6 := hcube_p
          _ < 512 * (((8029 : ℝ) / 1000) ^ 3 * m_p ^ 3) := lt_of_lt_of_le (lt_trans h1 h2) h3
      exact lt_of_mul_lt_mul_right (lt_of_mul_lt_mul_left h4 (by positivity)) (by positivity)
    · apply lt_of_cube_lt_nonneg has_N_nn
      have hmN3 : m_N ^ 3 ≤ ((938919000 : ℝ) / 1000000) ^ 3 :=
        pow_le_pow_left₀ hN_pos.le hN_hi 3
      have h1 : 512 * (((8023 : ℝ) / 1000) ^ 3 * m_N ^ 3) ≤
          512 * (((8023 : ℝ) / 1000) ^ 3 * ((938919000 : ℝ) / 1000000) ^ 3) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hmN3 (by positivity)) (by positivity)
      have h2 : 512 * (((8023 : ℝ) / 1000) ^ 3 * ((938919000 : ℝ) / 1000000) ^ 3) <
          3 * ((3141592 : ℝ) / 1000000) ^ 2 * m_pi ^ 6 := by norm_num [m_pi]
      have h3 : 3 * ((3141592 : ℝ) / 1000000) ^ 2 * m_pi ^ 6 < 3 * Real.pi ^ 2 * m_pi ^ 6 :=
        mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_left hpi2_lo (by positivity)) (by positivity)
      have h4 : 512 * (((8023 : ℝ) / 1000) ^ 3 * m_N ^ 3) <
          512 * ((pionSphereKineticSymSlope m_pi m_N) ^ 3 * m_N ^ 3) := by
        calc 512 * (((8023 : ℝ) / 1000) ^ 3 * m_N ^ 3)
            < 3 * Real.pi ^ 2 * m_pi ^ 6 := lt_of_le_of_lt h1 (lt_trans h2 h3)
          _ = 512 * (pionSphereKineticSymSlope m_pi m_N * m_N) ^ 3 := hcube_N.symm
          _ = 512 * ((pionSphereKineticSymSlope m_pi m_N) ^ 3 * m_N ^ 3) := by ring
      exact lt_of_mul_lt_mul_right (lt_of_mul_lt_mul_left h4 (by positivity)) (by positivity)
    · apply lt_of_cube_lt_nonneg (by positivity)
      have hmN3 : ((938918000 : ℝ) / 1000000) ^ 3 ≤ m_N ^ 3 :=
        pow_le_pow_left₀ (by positivity) hN_lo 3
      have h1 : 3 * Real.pi ^ 2 * m_pi ^ 6 < 3 * ((3141593 : ℝ) / 1000000) ^ 2 * m_pi ^ 6 :=
        mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_left hpi2_hi (by positivity)) (by positivity)
      have h2 : 3 * ((3141593 : ℝ) / 1000000) ^ 2 * m_pi ^ 6 <
          512 * (((8024 : ℝ) / 1000) ^ 3 * ((938918000 : ℝ) / 1000000) ^ 3) := by norm_num [m_pi]
      have h3 : 512 * (((8024 : ℝ) / 1000) ^ 3 * ((938918000 : ℝ) / 1000000) ^ 3) ≤
          512 * (((8024 : ℝ) / 1000) ^ 3 * m_N ^ 3) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hmN3 (by positivity)) (by positivity)
      have h4 : 512 * ((pionSphereKineticSymSlope m_pi m_N) ^ 3 * m_N ^ 3) <
          512 * (((8024 : ℝ) / 1000) ^ 3 * m_N ^ 3) := by
        calc 512 * ((pionSphereKineticSymSlope m_pi m_N) ^ 3 * m_N ^ 3)
            = 512 * (pionSphereKineticSymSlope m_pi m_N * m_N) ^ 3 := by ring
          _ = 3 * Real.pi ^ 2 * m_pi ^ 6 := hcube_N
          _ < 512 * (((8024 : ℝ) / 1000) ^ 3 * m_N ^ 3) := lt_of_lt_of_le (lt_trans h1 h2) h3
      exact lt_of_mul_lt_mul_right (lt_of_mul_lt_mul_left h4 (by positivity)) (by positivity)

end QOU.Transcendental.FluidDynamics.EquatorialPolarViscosityRatioReal
