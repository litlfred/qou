/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.RadiusLe

/-!
# The `q`-exponential, step 18 of 29: `norm_ee`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 norm_ee
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

/-- `e^{2 π i θ}`. -/
noncomputable def ee (θ : ℝ) : ℂ := Complex.exp ((2 * Real.pi * θ : ℝ) * Complex.I)

theorem norm_ee (θ : ℝ) : ‖ee θ‖ = 1 := Complex.norm_exp_ofReal_mul_I _

end MathlibExt.QExponential
