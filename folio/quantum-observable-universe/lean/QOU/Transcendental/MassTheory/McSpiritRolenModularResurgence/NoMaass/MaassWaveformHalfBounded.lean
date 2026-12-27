import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.NoMaass.MaassWaveformHalfNormLeTsum

/-!
# There is no Maass waveform with `s = ½` on `SL₂(ℤ)`: `MaassWaveformHalf.bounded`

A step of `NoMaass`.

Archimedean step: T2 MaassWaveformHalf.bounded
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MeasureTheory
open scoped Real

variable (U : MaassWaveformHalf)

theorem MaassWaveformHalf.bounded : ∃ M : ℝ, ∀ z ∈ upperHalf, ‖U.u z‖ ≤ M := by
  have hs := (U.expansion 0 (3 / 4) (by norm_num)).summable.norm
  refine ⟨_, U.bound_of_high fun x y hy => U.norm_le_tsum hs (by linarith) (fun n hn => ?_)
    (norm_nonneg _)⟩
  have hw : 0 < whit n (3 / 4) := mul_pos (Real.sqrt_pos.2 (by norm_num))
    (besselK0_pos (by have := abs_pos.2 (Int.cast_ne_zero (α := ℝ).2 hn); positivity))
  rw [if_neg hn, norm_mul, norm_mul, norm_real]
  show _ ≤ _ * ‖whit n (3 / 4)‖ * _
  rw [Real.norm_of_nonneg hw.le]
  simp only [ofReal_zero, mul_zero, exp_zero, norm_one, mul_one]
  refine mul_le_mul_of_nonneg_left ((whit_le hn (by norm_num) hy).trans ?_) (norm_nonneg _)
  refine mul_le_of_le_one_left hw.le (Real.exp_le_one_iff.2 ?_)
  have h1 : (1 : ℝ) ≤ |(n : ℝ)| := by exact_mod_cast Int.one_le_abs hn
  have h2 : 6 * 1 ≤ 2 * π * |(n : ℝ)| := by
    have := Real.pi_gt_three; nlinarith
  nlinarith

end QOU.MassTheory.McSpiritRolenModularResurgence
