/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.NormEe

/-!
# The `q`-exponential, step 19 of 28: `ee_pow`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 ee_pow
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

theorem ee_pow (θ : ℝ) (n : ℕ) : ee θ ^ n = ee (n * θ) := by
  rw [ee, ee, ← Complex.exp_nat_mul]
  congr 1
  push_cast
  ring

end MathlibExt.QExponential
