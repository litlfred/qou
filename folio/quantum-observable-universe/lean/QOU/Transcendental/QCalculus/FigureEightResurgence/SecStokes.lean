import QOU.Transcendental.QCalculus.FigureEightResurgence.StateStokes
import QOU.Transcendental.QCalculus.FigureEightResurgence.CsqSpec

/-!
# The Stokes relation for the Borel sums

One step of the chain in `FigureEightResurgence.lean`.

With `L` and `U` the Borel sums on the left and on the upper right, `L = β U + iγ e^{iV/(πt)} L(−it)` at `it`.

Archimedean step: T3 sec_stokes
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The Stokes relation for the Borel sums on the positive imaginary axis.** -/
theorem sec_stokes {G : ℂ → ℂ → ℂ} (hG : IsState G) {t : ℝ} (t0 : 0 < t) :
    secL G (t * I) = stDiag (Real.exp (-(2 * Real.pi / t)) : ℂ) * secU G (t * I) +
      stOff (Real.exp (-(2 * Real.pi / t)) : ℂ) * (I * (exp (I * (2 * volR : ℝ) * (t : ℂ)⁻¹) * secL G (t * -I))) := by
  have tc : (t : ℂ) ≠ 0 := by exact_mod_cast t0.ne'
  have z1 : (t : ℂ) * I ≠ 0 := mul_ne_zero tc I_ne_zero
  obtain ⟨-, sq, re, -, im, -⟩ := csq_spec z1 (by simp)
  obtain ⟨-, -, -, -, -, -, -, -, u⟩ := csq_spec (neg_ne_zero.2 z1) (by simp)
  obtain ⟨b, hb⟩ : ∃ b, b = csq (t * I) := ⟨_, rfl⟩
  have bi : 0 < b.im := by rw [hb]; exact im (by simpa using t0)
  rw [← hb] at sq re
  have e1 : csq (-(t * I)) = -(I * b) := u _ (by simpa using bi) (by linear_combination b ^ 2 * I_sq - sq)
  have ek : e (-1 / b ^ 2) = (Real.exp (-(2 * Real.pi / t)) : ℂ) := by
    rw [sq, e, ofReal_exp]; congr 1; push_cast; field_simp
  have h := state_stokes hG re bi
  rw [ek] at h
  have eV : exp (-(volR / (t * I))) = exp (I * (2 * volR : ℝ) * (t : ℂ)⁻¹) * exp (-(volR / (t * -I))) := by
    rw [← Complex.exp_add]; congr 1; push_cast; field_simp; linear_combination (-2 * volR : ℂ) * I_sq
  rw [secL, secL, secU, e1, ← hb, show -((t : ℂ) * -I) = t * I by ring, ← hb, h]
  linear_combination stOff (Real.exp (-(2 * Real.pi / t)) : ℂ) * (I * J0 G b) * eV


end QOU.QCalculus.FigureEightResurgence
