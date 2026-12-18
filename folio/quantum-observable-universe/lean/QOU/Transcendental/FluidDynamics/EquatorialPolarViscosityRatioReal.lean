import QOU.FluidDynamics.EquatorialPolarKineticAndSimplicialHodge
import QOU.Transcendental.Nuclear.FccPauliKineticSymReal
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Real.Pi.Bounds

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Archimedean `ℝ` Companion for Equatorial Polar Diffusivity Ratio (`ν_{q₀} / ν_1`) & Pion-Sphere Fermi Slope

Archimedean step: T3 `equatorialPolarViscosity_and_pionSphere_real_package`

Lives **inside** `QOU/Transcendental/FluidDynamics/` (`outside boundary: 0` preserved, single
Archimedean statement `debt: 0`): evaluates over `ℝ` the equatorial polar scalar diffusivity ratio
`ν_q / ν_1 = ((q + q⁻¹)(ln q)²) / (2 q (1 - q⁻¹)²)` and bare pion-sphere Fermi kinetic symmetry
slope `a_kin^sphere(m_π, m_N) = (1 / 6)(9π / 8)^{2/3} (m_π² / m_N)` (`Theorem 1.1(3)` and
`Theorem 1.2(2)` of `qou-5p1k`):

* Certifies the cleared diffusivity lock `2 q (1 − q⁻¹)² · ν_q/ν_1 = (q + q⁻¹)(ln q)²`
  for every `q ≠ 0, 1` (symbolic in `q`).
* Certifies `512 · (a_kin^sphere · m_N)³ = 3 π² · m_π⁶` and the zero-fit cube-ratio identity
  `9 · (a_sym^kin,FCC)³ = 4 π² · (a_kin^sphere)³` (symbolic in the masses).

Evaluation at `q₀` and at measured masses (`ν_{q₀}/ν_1 ≈ 1.004537`, `a_kin^sphere ≈ 8.03 MeV`)
lives in the block's "Evaluation at q₀" paragraph, not in Lean (owner card 2026-12-11,
"Extend the Dec 7 rule to all"; the windowed enclosures are archived in fsh-guts,
`retired-lean/q0-windows-2026-12-11/`).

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

/-- **Single Archimedean `ℝ` Realisation (`T3`):**
1. Cleared diffusivity lock `2 q (1 - q⁻¹)² · (ν_q / ν_1) = (q + q⁻¹) (ln q)²` for `q ≠ 0, q ≠ 1`;
2. Cleared pion-sphere cube law `512 · (a_kin^sphere(m_π, m_N) · m_N)³ = 3 π² · m_π⁶` and
   `Λ_FCC`-to-sphere cube ratio `9 · (a_sym^kin,FCC(m_π, m_N))³ = 4 π² · (a_kin^sphere(m_π, m_N))³`
   for `m_N ≠ 0`. -/
theorem equatorialPolarViscosity_and_pionSphere_real_package :
    (∀ q : ℝ, q ≠ 0 → q ≠ 1 →
      2 * q * (1 - q⁻¹) ^ 2 * equatorialPolarViscosityRatio q =
        (q + q⁻¹) * (Real.log q) ^ 2) ∧
      (∀ m_pi m_B : ℝ, m_B ≠ 0 →
        512 * (pionSphereKineticSymSlope m_pi m_B * m_B) ^ 3 = 3 * Real.pi ^ 2 * m_pi ^ 6 ∧
          9 * (fccPauliKineticSymSlope m_pi m_B) ^ 3 =
            4 * Real.pi ^ 2 * (pionSphereKineticSymSlope m_pi m_B) ^ 3) := by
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
  exact ⟨hlock_all, hsphere_all⟩

end QOU.Transcendental.FluidDynamics.EquatorialPolarViscosityRatioReal
