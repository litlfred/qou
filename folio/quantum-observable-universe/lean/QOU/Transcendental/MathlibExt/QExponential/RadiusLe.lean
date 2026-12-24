/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.RadiusOfDiophantine

/-!
# The `q`-exponential, step 17 of 28: `radius_le`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 radius_le
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

variable {𝕜 : Type*} [RCLike 𝕜] {q : 𝕜}

/-- On the unit circle the radius is at most `‖1 - q‖⁻¹`. -/
theorem radius_le (hq1 : ‖q‖ = 1) (hq : ∀ n, q ^ (n + 1) ≠ 1) :
    (FormalMultilinearSeries.ofScalars 𝕜 (coeff q)).radius ≤ (‖1 - q‖₊ : ℝ≥0∞)⁻¹ := by
  have h3 : Tendsto (fun n : ℕ => (((2 : ℝ≥0) ^ (1 / (n : ℝ)) : ℝ≥0) : ℝ≥0∞)) atTop (𝓝 ((1 : ℝ≥0) : ℝ≥0∞)) := by
    refine ENNReal.tendsto_coe.mpr (NNReal.tendsto_coe.mp ?_)
    simpa only [NNReal.coe_rpow, NNReal.coe_ofNat, NNReal.coe_one] using tendsto_const_root two_pos
  rw [radius_of_norm_eq_one hq1 hq, ← one_div]
  gcongr
  rw [← ENNReal.coe_one, ← h3.liminf_eq]
  refine liminf_le_liminf (Eventually.of_forall fun n => ?_)
  refine ENNReal.coe_le_coe.mpr (NNReal.rpow_le_rpow ?_ (by positivity))
  exact_mod_cast norm_one_sub_pow_le hq1 n

end MathlibExt.QExponential
