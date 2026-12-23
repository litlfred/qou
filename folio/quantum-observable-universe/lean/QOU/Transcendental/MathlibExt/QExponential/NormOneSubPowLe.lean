/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.TendstoConstRoot

/-!
# The `q`-exponential, step 15 of 29: `norm_one_sub_pow_le`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 norm_one_sub_pow_le
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

variable {𝕜 : Type*} [RCLike 𝕜] {q : 𝕜}

theorem norm_one_sub_pow_le (hq1 : ‖q‖ = 1) (n : ℕ) : ‖1 - q ^ n‖ ≤ 2 := by
  refine (norm_sub_le _ _).trans (le_of_eq ?_)
  rw [norm_one, norm_pow, hq1, one_pow]; norm_num

end MathlibExt.QExponential
