import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.NoMaass.MaassWaveformHalfImprove

/-!
# There is no Maass waveform with `s = ½` on `SL₂(ℤ)`: `MaassWaveformHalf.coeff_eq_zero`

A step of `NoMaass`.

Archimedean step: T2 MaassWaveformHalf.coeff_eq_zero
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MeasureTheory
open scoped Real

variable (U : MaassWaveformHalf)

/-- **There is no Maass waveform on `SL₂(ℤ)` with spectral parameter `½`**: every coefficient
`Aₙ`, `n ≠ 0`, is zero. -/
theorem MaassWaveformHalf.coeff_eq_zero {n : ℤ} (hn : n ≠ 0) : U.A n = 0 := by
  obtain ⟨M, hM⟩ := U.bounded
  have h : ∀ k : ℕ, ∀ z ∈ upperHalf, ‖U.u z‖ ≤ (2 / 3 : ℝ) ^ k * M := fun k => by
    induction k with
    | zero => simpa using hM
    | succ k ih => intro z hz; refine (U.improve ih z hz).trans (le_of_eq ?_); rw [pow_succ]; ring
  have h0 : ∀ z ∈ upperHalf, ‖U.u z‖ ≤ 0 := fun z hz => by
    have h1 := (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (2 / 3 : ℝ)) (by norm_num)
      (by norm_num)).mul_const M
    rw [zero_mul] at h1
    exact ge_of_tendsto' h1 fun k => h k z hz
  have hw : 0 < whit n 1 := mul_pos (Real.sqrt_pos.2 one_pos)
    (besselK0_pos (by have := abs_pos.2 (Int.cast_ne_zero (α := ℝ).2 hn); positivity))
  exact norm_le_zero_iff.1 (nonpos_of_mul_nonpos_left (U.coeff_le h0 hn one_pos) hw)

end QOU.MassTheory.McSpiritRolenModularResurgence
