/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.PowNeOneOfOneLt

/-!
# The `q`-exponential, step 3 of 29: `pow_ne_one_of_lt_one`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 pow_ne_one_of_lt_one
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]

theorem pow_ne_one_of_lt_one {q : 𝕜} (hq : ‖q‖ < 1) (n : ℕ) : q ^ (n + 1) ≠ 1 := fun h => by
  have := pow_lt_one₀ (norm_nonneg q) hq n.succ_ne_zero
  rw [← norm_pow, h, norm_one] at this
  exact lt_irrefl _ this

end MathlibExt.QExponential
