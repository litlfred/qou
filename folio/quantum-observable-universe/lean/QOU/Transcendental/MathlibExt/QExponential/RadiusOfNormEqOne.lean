/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.RadiusInvOneSub

/-!
# The `q`-exponential, step 13 of 29: `radius_of_norm_eq_one`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 radius_of_norm_eq_one
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

variable {𝕜 : Type*} [RCLike 𝕜] {q : 𝕜}

/-- **The radius on the unit circle.** -/
theorem radius_of_norm_eq_one (hq1 : ‖q‖ = 1) (hq : ∀ n, q ^ (n + 1) ≠ 1) :
    (FormalMultilinearSeries.ofScalars 𝕜 (coeff q)).radius
      = liminf (fun n : ℕ => ((‖1 - q ^ n‖₊ ^ (1 / (n : ℝ)) : ℝ≥0) : ℝ≥0∞)) atTop
        / (‖1 - q‖₊ : ℝ≥0∞) := by
  have h1 : q ≠ 1 := by simpa using hq 0
  have hco : ∀ n, coeff q n = (1 - q) ^ n * (poch q n)⁻¹ := fun n => by
    have h : (1 - q) ^ n ≠ 0 := pow_ne_zero _ (sub_ne_zero.mpr h1.symm)
    rw [coeff, ← one_sub_pow_mul_factorial, mul_inv, mul_inv_cancel_left₀ h]
  rw [show coeff q = fun n => (1 - q) ^ n * (poch q n)⁻¹ from funext hco,
    radius_scale _ (sub_ne_zero.mpr h1.symm), radius_cSer hq1 hq, radius_inv_one_sub hq]

end MathlibExt.QExponential
