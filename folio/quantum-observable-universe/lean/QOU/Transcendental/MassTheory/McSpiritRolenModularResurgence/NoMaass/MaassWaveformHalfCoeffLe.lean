import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.NoMaass.NormCoeffLe

/-!
# There is no Maass waveform with `s = ½` on `SL₂(ℤ)`: `MaassWaveformHalf.coeff_le`

A step of `NoMaass`.

Archimedean step: T2 MaassWaveformHalf.coeff_le
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MeasureTheory
open scoped Real

variable (U : MaassWaveformHalf)

theorem MaassWaveformHalf.coeff_le {M : ℝ} (hM : ∀ z ∈ upperHalf, ‖U.u z‖ ≤ M) {n : ℤ}
    (hn : n ≠ 0) {y : ℝ} (hy : 0 < y) : ‖U.A n‖ * whit n y ≤ M := by
  have h := norm_coeff_le (F := fun x => U.u (x + y * I)) (M := M)
    (c := fun n : ℤ => if n = 0 then 0 else U.A n * (whit n y : ℝ)) (fun x => by
      refine (U.expansion x y hy).congr_fun fun n => ?_
      split_ifs with h0 <;> simp [whit, h0]) (fun x => hM _ (by simpa [upperHalf] using hy)) n
  have hw : 0 < whit n y := mul_pos (Real.sqrt_pos.2 hy)
    (besselK0_pos (by have := abs_pos.2 (Int.cast_ne_zero (α := ℝ).2 hn); positivity))
  rwa [if_neg hn, norm_mul, norm_real, Real.norm_of_nonneg hw.le] at h

end QOU.MassTheory.McSpiritRolenModularResurgence
