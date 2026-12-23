/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.RadiusScaleLe

/-!
# The `q`-exponential, step 11 of 29: `radius_scale`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 radius_scale
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

variable {𝕜 : Type*} [RCLike 𝕜] {q : 𝕜}

theorem radius_scale (c : ℕ → 𝕜) {s : 𝕜} (hs : s ≠ 0) :
    (FormalMultilinearSeries.ofScalars 𝕜 fun n => s ^ n * c n).radius
      = (FormalMultilinearSeries.ofScalars 𝕜 c).radius / (‖s‖₊ : ℝ≥0∞) := by
  have hs0 : (‖s‖₊ : ℝ≥0∞) ≠ 0 := by simpa using hs
  refine le_antisymm ?_ (ENNReal.div_le_of_le_mul (radius_scale_le c hs))
  have h1 := radius_scale_le (fun n => s ^ n * c n) (inv_ne_zero hs)
  have h2 : (fun n => s⁻¹ ^ n * (s ^ n * c n)) = c := by
    funext n
    rw [← mul_assoc, ← mul_pow, inv_mul_cancel₀ hs, one_pow, one_mul]
  rwa [h2, nnnorm_inv, ENNReal.coe_inv (by simpa using hs), ← div_eq_mul_inv] at h1

end MathlibExt.QExponential
