/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta

/-!
# `gamma_identity`

Part of the proof of Watson's integral for the face-centred cubic lattice. The overview is in
`QOU/Transcendental/MathlibExt/WatsonFCC.lean`.

Archimedean step: T3 `gamma_identity`
-/

set_option autoImplicit false

namespace MathlibExt.WatsonFCC

open MeasureTheory Real Set ENNReal

/-- The Gamma factors combine to Watson's closed form, by Euler's reflection formula at `1/3` and
`1/6` and Legendre's duplication formula at `1/6`. -/
theorem gamma_identity :
    (2 * π)⁻¹ ^ 3 * (6 * π * (√3 * (π / 3 * (Real.Gamma (1 / 3) * Real.Gamma (1 / 6)
          / (Real.Gamma (2 / 3) * Real.Gamma (5 / 6))))))
      = 9 * Real.Gamma (1 / 3) ^ 6 / ((2 : ℝ) ^ ((14 : ℝ) / 3) * π ^ 4) := by
  have hpi := pi_pos
  have g13 : 0 < Real.Gamma (1 / 3) := Real.Gamma_pos_of_pos (by norm_num)
  have g16 : 0 < Real.Gamma (1 / 6) := Real.Gamma_pos_of_pos (by norm_num)
  have h3 : √3 ^ 2 = 3 := sq_sqrt (by norm_num)
  have h3p : 0 < √3 := by positivity
  have hsp : √π ^ 2 = π := sq_sqrt hpi.le
  have r1 : Real.Gamma (2 / 3) = 2 * π / (√3 * Real.Gamma (1 / 3)) := by
    have := Real.Gamma_mul_Gamma_one_sub (1 / 3)
    rw [show π * (1 / 3) = π / 3 by ring, sin_pi_div_three,
      show (1 : ℝ) - 1 / 3 = 2 / 3 by norm_num] at this
    rw [_root_.eq_div_iff (by positivity)]
    calc _ = √3 * (Real.Gamma (1 / 3) * Real.Gamma (2 / 3)) := by ring
      _ = _ := by rw [this]; field_simp
  have r2 : Real.Gamma (5 / 6) = 2 * π / Real.Gamma (1 / 6) := by
    have := Real.Gamma_mul_Gamma_one_sub (1 / 6)
    rw [show π * (1 / 6) = π / 6 by ring, sin_pi_div_six,
      show (1 : ℝ) - 1 / 6 = 5 / 6 by norm_num] at this
    rw [_root_.eq_div_iff g16.ne', mul_comm, this]
    field_simp
  have r3 : Real.Gamma (1 / 6) * Real.Gamma (2 / 3)
      = Real.Gamma (1 / 3) * 2 ^ ((2 : ℝ) / 3) * √π := by
    have := Real.Gamma_mul_Gamma_add_half (1 / 6)
    norm_num at this ⊢
    linarith
  have r4 : Real.Gamma (1 / 6) = 2 ^ ((2 : ℝ) / 3) * √π * √3 * Real.Gamma (1 / 3) ^ 2
      / (2 * π) := by
    rw [r1] at r3
    field_simp at r3 ⊢
    linarith
  have h2 : (2 : ℝ) ^ ((14 : ℝ) / 3) * ((2 : ℝ) ^ ((2 : ℝ) / 3)) ^ 2 = 64 := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num), ← Real.rpow_add (by norm_num)]
    norm_num
  have hp : (0 : ℝ) < 2 ^ ((14 : ℝ) / 3) := by positivity
  have lhs : (2 * π)⁻¹ ^ 3 * (6 * π * (√3 * (π / 3 * (Real.Gamma (1 / 3) * Real.Gamma (1 / 6)
          / (Real.Gamma (2 / 3) * Real.Gamma (5 / 6))))))
      = √3 ^ 2 * Real.Gamma (1 / 3) ^ 2 * Real.Gamma (1 / 6) ^ 2 / (16 * π ^ 3) := by
    rw [r1, r2]
    field_simp
    ring
  rw [lhs, r4]
  have e : √3 ^ 2 * Real.Gamma (1 / 3) ^ 2 *
      (2 ^ ((2 : ℝ) / 3) * √π * √3 * Real.Gamma (1 / 3) ^ 2 / (2 * π)) ^ 2 / (16 * π ^ 3)
      = (√3 ^ 2) ^ 2 * √π ^ 2 * (2 ^ ((2 : ℝ) / 3)) ^ 2 * Real.Gamma (1 / 3) ^ 6
        / (64 * π ^ 5) := by
    field_simp
    ring
  rw [e, h3, hsp, ← h2]
  field_simp
  ring

end MathlibExt.WatsonFCC
