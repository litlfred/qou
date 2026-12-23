/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.RadiusOfOneLt

/-!
# The `q`-exponential, step 6 of 29: `radius_of_lt_one`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 radius_of_lt_one
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]

/-- **For `‖q‖ < 1` the radius is `‖1 - q‖⁻¹`.** -/
theorem radius_of_lt_one {q : 𝕜} (hq : ‖q‖ < 1) :
    (FormalMultilinearSeries.ofScalars 𝕜 (coeff q)).radius = ((‖1 - q‖₊⁻¹ : ℝ≥0) : ℝ≥0∞) := by
  have h := factorial_ne_zero (pow_ne_one_of_lt_one hq)
  have h1 : (1 : 𝕜) - q ≠ 0 := fun h => by
    rw [← sub_eq_zero.mp h, norm_one] at hq
    exact lt_irrefl _ hq
  refine FormalMultilinearSeries.ofScalars_radius_eq_inv_of_tendsto 𝕜 _ (nnnorm_ne_zero_iff.mpr h1) ?_
  simp only [Nat.succ_eq_add_one, coeff_ratio h]
  have h2 : Tendsto (fun n => bracket q (n + 1)) atTop (𝓝 (1 - q)⁻¹) := by
    have h3 : Tendsto (fun n : ℕ => (1 - q)⁻¹ * (1 - q ^ (n + 1))) atTop (𝓝 ((1 - q)⁻¹ * (1 - 0))) :=
      ((tendsto_const_nhds.sub ((tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq).comp
        (tendsto_add_atTop_nat 1))).const_mul _)
    rw [sub_zero, mul_one] at h3
    refine h3.congr fun n => ?_
    rw [← one_sub_mul_bracket, inv_mul_cancel_left₀ h1]
  have h4 := h2.norm.inv₀ (norm_ne_zero_iff.mpr (inv_ne_zero h1))
  rwa [norm_inv, inv_inv] at h4

end MathlibExt.QExponential
