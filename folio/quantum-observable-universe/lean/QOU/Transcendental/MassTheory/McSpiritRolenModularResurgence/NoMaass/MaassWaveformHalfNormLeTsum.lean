import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.NoMaass.MaassWaveformHalfBoundOfHigh

/-!
# There is no Maass waveform with `s = ½` on `SL₂(ℤ)`: `MaassWaveformHalf.norm_le_tsum`

A step of `NoMaass`.

Archimedean step: T2 MaassWaveformHalf.norm_le_tsum
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MeasureTheory
open scoped Real

variable (U : MaassWaveformHalf)

/-- The sum over `n ≠ 0` at height `y ≥ 3/4`. -/
theorem MaassWaveformHalf.norm_le_tsum {b : ℤ → ℝ} (hb : Summable b) {x y : ℝ} (hy : 0 < y)
    (h : ∀ n : ℤ, n ≠ 0 → ‖U.A n‖ * whit n y ≤ b n) (h0 : 0 ≤ b 0) :
    ‖U.u (x + y * I)‖ ≤ ∑' n, b n := by
  rw [← (U.expansion x y hy).tsum_eq]
  refine tsum_of_norm_bounded hb.hasSum fun n => ?_
  split_ifs with hn
  · simpa [hn] using h0
  · have hw : 0 < whit n y := mul_pos (Real.sqrt_pos.2 hy)
      (besselK0_pos (by have := abs_pos.2 (Int.cast_ne_zero (α := ℝ).2 hn); positivity))
    have h1 : ‖exp (2 * π * I * n * x)‖ = 1 := by rw [norm_exp]; simp
    rw [norm_mul, h1, mul_one, norm_mul, norm_real]
    show _ * ‖whit n y‖ ≤ _
    rw [Real.norm_of_nonneg hw.le]
    exact h n hn

end QOU.MassTheory.McSpiritRolenModularResurgence
