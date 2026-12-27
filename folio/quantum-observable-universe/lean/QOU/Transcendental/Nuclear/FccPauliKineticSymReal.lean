import QOU.Nuclear.Level3ATwoRowIsobaricParabola
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# Archimedean `ℝ` Companion for `FccPauliKineticSym` (`π^{4/3}` Weyl Kinetic Symmetry Slope)

Archimedean step: T3 `fccPauliKineticSym_real_package`

Lives **inside** `QOU/Transcendental/Nuclear/` (`outside boundary: 0` preserved, single Archimedean
statement `debt: 0`): evaluates the cleared Weyl Fermi kinetic symmetry law
(`Level3ATwoRowIsobaricParabola.fccPauliKineticSym_cube_cleared`) and the `Λ_FCC` Wigner–Seitz cell
radius over `ℝ`, for every value of the masses:

* `fccWignerSeitzRadius λ̄_π = (3 / (2π))^{1/3} · λ̄_π`, satisfying
  `2π · r_0³ = 3 λ̄_π³` (`(4π/3) r_0³ = 2 λ̄_π³ = 1 / ρ_0`).
* `fccPauliKineticSymSlope m_π m_p = (1 / 6) · (3π² / 4)^{2/3} · (m_π² / m_p)`, satisfying
  `384 · (a_sym^kin · m_p)³ = π⁴ · m_π⁶`.

At the calibration masses `CAL-2` and `CAL-3` these read `r_0 ≈ 1.105 fm` and
`a_sym^kin ≈ 13.14 MeV`. That is an evaluation, not part of the theorem.

-- Ref: [cook-dallacasa1987]
-/

set_option autoImplicit false

namespace QOU.Transcendental.Nuclear.FccPauliKineticSymReal

open QOU.Nuclear.Level3ATwoRowIsobaricParabola

/-- Zero-fit `Λ_FCC` Wigner–Seitz nucleon radius `r_0 = (3 / (2π))^{1/3} · λ̄_π`
at grid spacing `a_grid = λ̄_π` (`ρ_0 = 1 / (2 λ̄_π³)`). -/
noncomputable def fccWignerSeitzRadius (lam_pi : ℝ) : ℝ :=
  ((3 : ℝ) / (2 * Real.pi)) ^ ((1 : ℝ) / 3) * lam_pi

/-- Zero-fit Weyl Fermi kinetic symmetry slope
`a_sym^kin(m_π, m_p) = (1 / 6) · (3π² / 4)^{2/3} · (m_π² / m_p)` (`CAL-2` `m_p` + `CAL-3` `m_π`). -/
noncomputable def fccPauliKineticSymSlope (m_pi m_p : ℝ) : ℝ :=
  (1 / 6 : ℝ) * (((3 * Real.pi ^ 2) / 4) ^ ((2 : ℝ) / 3)) * (m_pi ^ 2 / m_p)

/-- **Single Archimedean `ℝ` Realisation (`T3`):**
1. For every `λ̄_π : ℝ`, `2π · (fccWignerSeitzRadius λ̄_π)³ = 3 λ̄_π³`;
2. For every `m_π, m_p : ℝ` with `m_p ≠ 0`, `384 · (fccPauliKineticSymSlope m_π m_p · m_p)³ = π⁴ · m_π⁶`.

The values at the calibration masses are evaluated in prose. -/
theorem fccPauliKineticSym_real_package :
    (∀ lam_pi : ℝ, 2 * Real.pi * (fccWignerSeitzRadius lam_pi) ^ 3 = 3 * lam_pi ^ 3) ∧
      (∀ m_pi m_p' : ℝ, m_p' ≠ 0 →
        384 * (fccPauliKineticSymSlope m_pi m_p' * m_p') ^ 3 = Real.pi ^ 4 * m_pi ^ 6) := by
  have hcube_r0_all :
      ∀ lam_pi : ℝ, 2 * Real.pi * (fccWignerSeitzRadius lam_pi) ^ 3 = 3 * lam_pi ^ 3 := by
    intro lam_pi
    have hpi : (0 : ℝ) < Real.pi := Real.pi_pos
    have hbase : (0 : ℝ) ≤ (3 : ℝ) / (2 * Real.pi) := by positivity
    have hrpow : (((3 : ℝ) / (2 * Real.pi)) ^ ((1 : ℝ) / 3)) ^ (3 : ℕ) =
        (3 : ℝ) / (2 * Real.pi) := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul hbase]
      norm_num
    unfold fccWignerSeitzRadius
    rw [mul_pow, hrpow]
    field_simp [hpi.ne']
  have hcube_kin_all :
      ∀ m_pi m_p' : ℝ, m_p' ≠ 0 →
        384 * (fccPauliKineticSymSlope m_pi m_p' * m_p') ^ 3 = Real.pi ^ 4 * m_pi ^ 6 := by
    intro m_pi m_p' hp'
    have hbase : (0 : ℝ) ≤ (3 * Real.pi ^ 2) / 4 := by positivity
    have hrpow : ((((3 * Real.pi ^ 2) / 4) ^ ((2 : ℝ) / 3)) ^ (3 : ℕ)) =
        ((3 * Real.pi ^ 2) / 4) ^ (2 : ℕ) := by
      rw [← Real.rpow_natCast (((3 * Real.pi ^ 2) / 4) ^ ((2 : ℝ) / 3)) 3,
        ← Real.rpow_mul hbase]
      have h2 : ((2 : ℝ) / 3) * ((3 : ℕ) : ℝ) = ((2 : ℕ) : ℝ) := by norm_num
      rw [h2, Real.rpow_natCast]
    have hsimp : fccPauliKineticSymSlope m_pi m_p' * m_p' =
        (1 / 6 : ℝ) * (((3 * Real.pi ^ 2) / 4) ^ ((2 : ℝ) / 3)) * m_pi ^ 2 := by
      unfold fccPauliKineticSymSlope
      field_simp [hp']
    rw [hsimp, mul_pow, mul_pow, hrpow]
    ring
  exact ⟨hcube_r0_all, hcube_kin_all⟩

end QOU.Transcendental.Nuclear.FccPauliKineticSymReal
