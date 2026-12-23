/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.RadiusCSer

/-!
# The `q`-exponential, step 10 of 29: `radius_scale_le`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 radius_scale_le
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

variable {𝕜 : Type*} [RCLike 𝕜] {q : 𝕜}

theorem radius_scale_le (c : ℕ → 𝕜) {s : 𝕜} (hs : s ≠ 0) :
    (FormalMultilinearSeries.ofScalars 𝕜 c).radius
      ≤ (FormalMultilinearSeries.ofScalars 𝕜 fun n => s ^ n * c n).radius * (‖s‖₊ : ℝ≥0∞) := by
  refine ENNReal.le_of_forall_nnreal_lt fun r hr => ?_
  obtain ⟨C, -, h1⟩ := FormalMultilinearSeries.norm_mul_pow_le_of_lt_radius _ hr
  have hs0 : ‖s‖₊ ≠ 0 := nnnorm_ne_zero_iff.mpr hs
  have h2 : ((r / ‖s‖₊ : ℝ≥0) : ℝ≥0∞) ≤ (FormalMultilinearSeries.ofScalars 𝕜 fun n => s ^ n * c n).radius := by
    refine FormalMultilinearSeries.le_radius_of_bound _ C fun n => ?_
    refine le_trans (le_of_eq ?_) (h1 n)
    rw [norm_ofScalars, norm_ofScalars, norm_mul, norm_pow, NNReal.coe_div, coe_nnnorm, div_pow]
    have : ‖s‖ ^ n ≠ 0 := pow_ne_zero _ (norm_ne_zero_iff.mpr hs)
    calc _ = (‖s‖ ^ n * (‖s‖ ^ n)⁻¹) * (‖c n‖ * (r : ℝ) ^ n) := by rw [div_eq_mul_inv]; ring
      _ = _ := by rw [mul_inv_cancel₀ this, one_mul]
  calc (r : ℝ≥0∞) = ((r / ‖s‖₊ : ℝ≥0) : ℝ≥0∞) * (‖s‖₊ : ℝ≥0∞) := by
        rw [← ENNReal.coe_mul, div_mul_cancel₀ _ hs0]
    _ ≤ _ := by gcongr

end MathlibExt.QExponential
