/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.QExponentialFormal
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Analytic.RadiusLiminf
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Topology.Instances.Irrational
import Mathlib.Analysis.Complex.Exponential

/-!
# The `q`-exponential, step 1 of 29: `coeff_ratio`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 coeff_ratio
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]

/-- The coefficients of the `q`-exponential. -/
noncomputable def coeff (q : 𝕜) (n : ℕ) : 𝕜 := (factorial q n)⁻¹

theorem coeff_ratio {q : 𝕜} (h : ∀ n, factorial q n ≠ 0) (n : ℕ) :
    ‖coeff q (n + 1)‖ / ‖coeff q n‖ = ‖bracket q (n + 1)‖⁻¹ := by
  have h1 : ‖factorial q n‖ ≠ 0 := norm_ne_zero_iff.mpr (h n)
  rw [coeff, coeff, factorial_succ, mul_inv, norm_mul, norm_inv, norm_inv, mul_div_right_comm,
    div_self (inv_ne_zero h1), one_mul]

end MathlibExt.QExponential
