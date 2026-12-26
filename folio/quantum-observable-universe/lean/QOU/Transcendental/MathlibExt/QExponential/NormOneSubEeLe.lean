/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.NormOneSubEe

/-!
# The `q`-exponential, step 21 of 28: `norm_one_sub_ee_le`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 norm_one_sub_ee_le
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

theorem norm_one_sub_ee_le (θ : ℝ) (m : ℤ) : ‖1 - ee θ‖ ≤ 2 * Real.pi * |θ - m| := by
  rw [norm_one_sub_ee θ m, mul_assoc, ← abs_of_pos Real.pi_pos, ← abs_mul, abs_of_pos Real.pi_pos]
  exact mul_le_mul_of_nonneg_left Real.abs_sin_le_abs two_pos.le

end MathlibExt.QExponential
