/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.RadiusOfDiophantineAngle

/-!
# The `q`-exponential, step 24 of 29: `ee_pow_ne_one`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 ee_pow_ne_one
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

theorem ee_pow_ne_one {θ : ℝ} (hθ : Irrational θ) (n : ℕ) : ee θ ^ (n + 1) ≠ 1 := fun h => by
  have h1 := le_norm_one_sub_ee ((n + 1 : ℕ) * θ)
  rw [← ee_pow, h, sub_self, norm_zero] at h1
  have h2 : ((n + 1 : ℕ) : ℝ) * θ = (round (((n + 1 : ℕ) : ℝ) * θ) : ℤ) :=
    sub_eq_zero.mp (abs_eq_zero.mp (le_antisymm (by linarith) (abs_nonneg _)))
  exact (hθ.natCast_mul n.succ_ne_zero).ne_int _ h2

end MathlibExt.QExponential
