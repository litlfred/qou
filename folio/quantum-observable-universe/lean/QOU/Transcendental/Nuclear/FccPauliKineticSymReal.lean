import QOU.Nuclear.Level3ATwoRowIsobaricParabola
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# Archimedean `ℝ` Companion for `FccPauliKineticSym` (`π^{4/3}` Weyl Kinetic Symmetry Slope)

Archimedean step: T3 `fccPauliKineticSym_real_package`

Lives **inside** `QOU/Transcendental/Nuclear/` (`outside boundary: 0` preserved, single Archimedean
statement `debt: 0`): evaluates the cleared Weyl Fermi kinetic symmetry law
(`Level3ATwoRowIsobaricParabola.fccPauliKineticSym_cube_cleared`) and `Λ_FCC` Wigner–Seitz cell
radius over `ℝ` using `CAL-2` (`m_p`) and `CAL-3` (`m_{π±}`) alone (rational saturation density
`ρ_0 = 1 / (2 λ̄_π³) ∈ (0.17692, 0.17693) fm⁻³` lives over `ℚ` in
`Level3ATwoRowIsobaricParabola.fccSaturationDensityQ_enclosures`):

* `fccWignerSeitzRadius λ̄_π = (3 / (2π))^{1/3} · λ̄_π`, satisfying
  `2π · r_0³ = 3 λ̄_π³` (`(4π/3) r_0³ = 2 λ̄_π³ = 1 / ρ_0`) and rational enclosure
  `1.1050 < r_0 < 1.1051 fm` at `λ̄_π = 197.3269804152 / 139.57039 fm`.
* `fccPauliKineticSymSlope m_π m_p = (1 / 6) · (3π² / 4)^{2/3} · (m_π² / m_p)`, satisfying
  `384 · (a_sym^kin · m_p)³ = π⁴ · m_π⁶` and rational enclosure
  `13.142 < a_sym^kin < 13.143 MeV` at `(m_π, m_p) = (139.57039, 938.27208943)`.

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

/-- **Single Archimedean `ℝ` Realisation & Certified Rational Enclosures (`T3`):**
1. For every `λ̄_π : ℝ`, `2π · (fccWignerSeitzRadius λ̄_π)³ = 3 λ̄_π³`;
2. For every `m_π, m_p : ℝ` with `m_p ≠ 0`, `384 · (fccPauliKineticSymSlope m_π m_p · m_p)³ = π⁴ · m_π⁶`;
3. At `m_π = 139.57039 MeV`, `938.272088 ≤ m_p ≤ 938.272090 MeV`, and
   `λ̄_π = 197.3269804152 / 139.57039 fm`,
   `13.142 < a_sym^kin(m_π, m_p) < 13.143 MeV` and `1.1050 < r_0 < 1.1051 fm`. -/
theorem fccPauliKineticSym_real_package
    {m_p : ℝ} (hp_lo : (938272088 : ℝ) / 1000000 ≤ m_p)
    (hp_hi : m_p ≤ (938272090 : ℝ) / 1000000) :
    (∀ lam_pi : ℝ, 2 * Real.pi * (fccWignerSeitzRadius lam_pi) ^ 3 = 3 * lam_pi ^ 3) ∧
      (∀ m_pi m_p' : ℝ, m_p' ≠ 0 →
        384 * (fccPauliKineticSymSlope m_pi m_p' * m_p') ^ 3 = Real.pi ^ 4 * m_pi ^ 6) ∧
      (let m_pi : ℝ := (13957039 : ℝ) / 100000
       let lam_pi : ℝ := ((1973269804152 : ℝ) / 10000000000) / m_pi
       (13142 : ℝ) / 1000 < fccPauliKineticSymSlope m_pi m_p ∧
         fccPauliKineticSymSlope m_pi m_p < (13143 : ℝ) / 1000 ∧
         (11050 : ℝ) / 10000 < fccWignerSeitzRadius lam_pi ∧
         fccWignerSeitzRadius lam_pi < (11051 : ℝ) / 10000) := by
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
  refine ⟨hcube_r0_all, hcube_kin_all, ?_⟩
  dsimp only
  set m_pi : ℝ := (13957039 : ℝ) / 100000
  set lam_pi : ℝ := ((1973269804152 : ℝ) / 10000000000) / m_pi
  have hpi_lo : (3141592 : ℝ) / 1000000 < Real.pi := by linarith [Real.pi_gt_d6]
  have hpi_hi : Real.pi < (3141593 : ℝ) / 1000000 := by linarith [Real.pi_lt_d6]
  have hpi_pos : (0 : ℝ) < Real.pi := Real.pi_pos
  have hp_pos : (0 : ℝ) < m_p := by linarith
  have hakin_nonneg : 0 ≤ fccPauliKineticSymSlope m_pi m_p := by
    unfold fccPauliKineticSymSlope
    positivity
  have hr0_nonneg : 0 ≤ fccWignerSeitzRadius lam_pi := by
    unfold fccWignerSeitzRadius
    positivity
  have hpi4_lo : ((3141592 : ℝ) / 1000000) ^ 4 < Real.pi ^ 4 :=
    pow_lt_pow_left₀ hpi_lo (by positivity) (by decide)
  have hpi4_hi : Real.pi ^ 4 < ((3141593 : ℝ) / 1000000) ^ 4 :=
    pow_lt_pow_left₀ hpi_hi hpi_pos.le (by decide)
  have hcube_kin := hcube_kin_all m_pi m_p hp_pos.ne'
  have hcube_r0 := hcube_r0_all lam_pi
  refine ⟨?_, ?_, ?_, ?_⟩
  · apply lt_of_cube_lt_nonneg hakin_nonneg
    have hmp3 : m_p ^ 3 ≤ ((938272090 : ℝ) / 1000000) ^ 3 :=
      pow_le_pow_left₀ hp_pos.le hp_hi 3
    have hstep1 : 384 * (((13142 : ℝ) / 1000) * m_p) ^ 3 ≤
        384 * (((13142 : ℝ) / 1000) * ((938272090 : ℝ) / 1000000)) ^ 3 := by
      have : (((13142 : ℝ) / 1000) * m_p) ^ 3 = ((13142 : ℝ) / 1000) ^ 3 * m_p ^ 3 := by ring
      have : (((13142 : ℝ) / 1000) * ((938272090 : ℝ) / 1000000)) ^ 3 =
          ((13142 : ℝ) / 1000) ^ 3 * ((938272090 : ℝ) / 1000000) ^ 3 := by ring
      nlinarith
    have hstep2 : 384 * (((13142 : ℝ) / 1000) * ((938272090 : ℝ) / 1000000)) ^ 3 <
        ((3141592 : ℝ) / 1000000) ^ 4 * m_pi ^ 6 := by
      norm_num [m_pi]
    have hstep3 : ((3141592 : ℝ) / 1000000) ^ 4 * m_pi ^ 6 < Real.pi ^ 4 * m_pi ^ 6 :=
      mul_lt_mul_of_pos_right hpi4_lo (by positivity)
    have hlt_prod : 384 * (((13142 : ℝ) / 1000) ^ 3 * m_p ^ 3) <
        384 * ((fccPauliKineticSymSlope m_pi m_p) ^ 3 * m_p ^ 3) := by
      calc 384 * (((13142 : ℝ) / 1000) ^ 3 * m_p ^ 3)
          = 384 * (((13142 : ℝ) / 1000) * m_p) ^ 3 := by ring
        _ < Real.pi ^ 4 * m_pi ^ 6 := lt_of_le_of_lt hstep1 (lt_trans hstep2 hstep3)
        _ = 384 * (fccPauliKineticSymSlope m_pi m_p * m_p) ^ 3 := hcube_kin.symm
        _ = 384 * ((fccPauliKineticSymSlope m_pi m_p) ^ 3 * m_p ^ 3) := by ring
    have hmp3_pos : (0 : ℝ) < 384 * m_p ^ 3 := by positivity
    nlinarith
  · apply lt_of_cube_lt_nonneg (by positivity)
    have hmp3 : ((938272088 : ℝ) / 1000000) ^ 3 ≤ m_p ^ 3 :=
      pow_le_pow_left₀ (by positivity) hp_lo 3
    have hstep1 : Real.pi ^ 4 * m_pi ^ 6 < ((3141593 : ℝ) / 1000000) ^ 4 * m_pi ^ 6 :=
      mul_lt_mul_of_pos_right hpi4_hi (by positivity)
    have hstep2 : ((3141593 : ℝ) / 1000000) ^ 4 * m_pi ^ 6 <
        384 * (((13143 : ℝ) / 1000) * ((938272088 : ℝ) / 1000000)) ^ 3 := by
      norm_num [m_pi]
    have hstep3 : 384 * (((13143 : ℝ) / 1000) * ((938272088 : ℝ) / 1000000)) ^ 3 ≤
        384 * (((13143 : ℝ) / 1000) * m_p) ^ 3 := by
      have : (((13143 : ℝ) / 1000) * ((938272088 : ℝ) / 1000000)) ^ 3 =
          ((13143 : ℝ) / 1000) ^ 3 * ((938272088 : ℝ) / 1000000) ^ 3 := by ring
      have : (((13143 : ℝ) / 1000) * m_p) ^ 3 = ((13143 : ℝ) / 1000) ^ 3 * m_p ^ 3 := by ring
      nlinarith
    have hlt_prod : 384 * ((fccPauliKineticSymSlope m_pi m_p) ^ 3 * m_p ^ 3) <
        384 * (((13143 : ℝ) / 1000) ^ 3 * m_p ^ 3) := by
      calc 384 * ((fccPauliKineticSymSlope m_pi m_p) ^ 3 * m_p ^ 3)
          = 384 * (fccPauliKineticSymSlope m_pi m_p * m_p) ^ 3 := by ring
        _ = Real.pi ^ 4 * m_pi ^ 6 := hcube_kin
        _ < 384 * (((13143 : ℝ) / 1000) * m_p) ^ 3 := lt_of_lt_of_le (lt_trans hstep1 hstep2) hstep3
        _ = 384 * (((13143 : ℝ) / 1000) ^ 3 * m_p ^ 3) := by ring
    have hmp3_pos : (0 : ℝ) < 384 * m_p ^ 3 := by positivity
    nlinarith
  · apply lt_of_cube_lt_nonneg hr0_nonneg
    have hnum : 2 * ((3141593 : ℝ) / 1000000) * ((11050 : ℝ) / 10000) ^ 3 < 3 * lam_pi ^ 3 := by
      norm_num [lam_pi, m_pi]
    have hpi_mul : 2 * Real.pi * ((11050 : ℝ) / 10000) ^ 3 <
        2 * ((3141593 : ℝ) / 1000000) * ((11050 : ℝ) / 10000) ^ 3 := by nlinarith
    have hlt : (2 * Real.pi) * (((11050 : ℝ) / 10000) ^ 3) <
        (2 * Real.pi) * ((fccWignerSeitzRadius lam_pi) ^ 3) := by
      have h1 := lt_trans hpi_mul hnum
      rw [← hcube_r0] at h1
      exact h1
    exact (mul_lt_mul_iff_right₀ (by positivity)).mp hlt
  · apply lt_of_cube_lt_nonneg (by positivity)
    have hnum : 3 * lam_pi ^ 3 < 2 * ((3141592 : ℝ) / 1000000) * ((11051 : ℝ) / 10000) ^ 3 := by
      norm_num [lam_pi, m_pi]
    have hpi_mul : 2 * ((3141592 : ℝ) / 1000000) * ((11051 : ℝ) / 10000) ^ 3 <
        2 * Real.pi * ((11051 : ℝ) / 10000) ^ 3 := by nlinarith
    have hlt : (2 * Real.pi) * ((fccWignerSeitzRadius lam_pi) ^ 3) <
        (2 * Real.pi) * (((11051 : ℝ) / 10000) ^ 3) := by
      have h1 := lt_trans hnum hpi_mul
      rw [← hcube_r0] at h1
      exact h1
    exact (mul_lt_mul_iff_right₀ (by positivity)).mp hlt

end QOU.Transcendental.Nuclear.FccPauliKineticSymReal
