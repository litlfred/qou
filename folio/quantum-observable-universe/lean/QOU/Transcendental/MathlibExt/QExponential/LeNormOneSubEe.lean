/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.NormOneSubEeLe

/-!
# The `q`-exponential, step 22 of 28: `le_norm_one_sub_ee`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 le_norm_one_sub_ee
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

theorem le_norm_one_sub_ee (θ : ℝ) : 4 * |θ - round θ| ≤ ‖1 - ee θ‖ := by
  rw [norm_one_sub_ee θ (round θ)]
  have h1 : |Real.pi * (θ - round θ)| ≤ Real.pi / 2 := by
    rw [abs_mul, abs_of_pos Real.pi_pos]
    have := mul_le_mul_of_nonneg_left (abs_sub_round θ) Real.pi_pos.le
    linarith
  have h2 := Real.mul_abs_le_abs_sin h1
  rw [abs_mul, abs_of_pos Real.pi_pos, ← mul_assoc, div_mul_cancel₀ _ Real.pi_pos.ne'] at h2
  linarith

end MathlibExt.QExponential
