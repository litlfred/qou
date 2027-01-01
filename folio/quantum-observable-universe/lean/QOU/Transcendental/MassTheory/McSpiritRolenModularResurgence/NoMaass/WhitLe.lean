import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.NoMaass.BesselK0Le

/-!
# There is no Maass waveform with `s = ½` on `SL₂(ℤ)`: `whit_le`

A step of `NoMaass`.

Archimedean step: T2 whit_le
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MeasureTheory
open scoped Real

/-- The weight `√y K₀(2π|n|y)`. -/
noncomputable def whit (n : ℤ) (y : ℝ) : ℝ := Real.sqrt y * besselK0 (2 * π * |(n : ℝ)| * y)

theorem whit_le {n : ℤ} (hn : n ≠ 0) {y₀ y : ℝ} (h0 : 0 < y₀) (h : y₀ ≤ y) :
    whit n y ≤ Real.exp ((y / y₀ - 1) / 2 - 2 * π * |(n : ℝ)| * (y - y₀)) * whit n y₀ := by
  have hn' : 0 < |(n : ℝ)| := abs_pos.2 (by exact_mod_cast hn)
  have hpi := Real.pi_pos
  have h1 := besselK0_le (x := 2 * π * |(n : ℝ)| * y₀) (y := 2 * π * |(n : ℝ)| * y)
    (by positivity) (mul_le_mul_of_nonneg_left h (by positivity))
  have h2 : Real.sqrt y ≤ Real.exp ((y / y₀ - 1) / 2) * Real.sqrt y₀ := by
    rw [Real.sqrt_le_left (mul_nonneg (Real.exp_pos _).le (Real.sqrt_nonneg _)), mul_pow,
      Real.sq_sqrt h0.le, ← Real.exp_nat_mul]
    have h3 := Real.add_one_le_exp (y / y₀ - 1)
    rw [sub_add_cancel, div_le_iff₀ h0] at h3
    refine h3.trans (le_of_eq ?_)
    congr 2; push_cast; ring
  rw [whit, whit]
  calc _ ≤ (Real.exp ((y / y₀ - 1) / 2) * Real.sqrt y₀) *
        (Real.exp (-(2 * π * |(n : ℝ)| * y - 2 * π * |(n : ℝ)| * y₀)) *
          besselK0 (2 * π * |(n : ℝ)| * y₀)) :=
        mul_le_mul h2 h1 (besselK0_pos (by nlinarith [mul_pos hpi hn'])).le
          (mul_nonneg (Real.exp_pos _).le (Real.sqrt_nonneg _))
    _ = _ := by rw [Real.exp_sub, Real.exp_neg, mul_sub]; ring

end QOU.MassTheory.McSpiritRolenModularResurgence
