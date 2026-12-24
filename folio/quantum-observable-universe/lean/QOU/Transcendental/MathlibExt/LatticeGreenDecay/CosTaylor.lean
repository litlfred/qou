import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Complex.Trigonometric

/-!
# `cos_taylor`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 cos_taylor
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real

variable {ι : Type*} [Fintype ι]

theorem cos_taylor (z : ℂ) : ‖1 - Complex.cos z - z ^ 2 / 2‖ ≤ ‖z‖ ^ 4 * exp ‖z‖ := by
  have h1 := Complex.norm_exp_sub_sum_le_norm_mul_exp (z * Complex.I) 4
  have h2 := Complex.norm_exp_sub_sum_le_norm_mul_exp (-z * Complex.I) 4
  simp only [norm_mul, norm_neg, Complex.norm_I, mul_one] at h1 h2
  have e : 1 - Complex.cos z - z ^ 2 / 2
      = -((Complex.exp (z * Complex.I) - ∑ m ∈ Finset.range 4, (z * Complex.I) ^ m / m.factorial)
        + (Complex.exp (-z * Complex.I)
          - ∑ m ∈ Finset.range 4, (-z * Complex.I) ^ m / m.factorial)) / 2 := by
    rw [Complex.cos]
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
    push_cast
    linear_combination (-(z ^ 2 / 2)) * Complex.I_sq
  rw [e, norm_div, norm_neg]
  have := norm_add_le (Complex.exp (z * Complex.I)
      - ∑ m ∈ Finset.range 4, (z * Complex.I) ^ m / m.factorial)
    (Complex.exp (-z * Complex.I) - ∑ m ∈ Finset.range 4, (-z * Complex.I) ^ m / m.factorial)
  rw [Complex.norm_ofNat]
  linarith

end LatticeGreenDecay
