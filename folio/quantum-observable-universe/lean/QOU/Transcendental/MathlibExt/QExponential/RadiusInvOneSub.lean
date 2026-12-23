/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.RadiusScale

/-!
# The `q`-exponential, step 12 of 29: `radius_inv_one_sub`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 radius_inv_one_sub
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

variable {𝕜 : Type*} [RCLike 𝕜] {q : 𝕜}

theorem radius_inv_one_sub (hq : ∀ n, q ^ (n + 1) ≠ 1) :
    (FormalMultilinearSeries.ofScalars 𝕜 fun n => (1 - q ^ n)⁻¹).radius
      = liminf (fun n : ℕ => ((‖1 - q ^ n‖₊ ^ (1 / (n : ℝ)) : ℝ≥0) : ℝ≥0∞)) atTop := by
  rw [FormalMultilinearSeries.radius_eq_liminf]
  congr 1
  funext n
  have h : ‖FormalMultilinearSeries.ofScalars 𝕜 (fun n => (1 - q ^ n)⁻¹) n‖₊ = ‖1 - q ^ n‖₊⁻¹ := by
    rw [← nnnorm_inv]; exact NNReal.eq (norm_ofScalars _ n)
  have h1 : ‖1 - q ^ n‖₊ ^ (1 / (n : ℝ)) ≠ 0 := by
    cases n with
    | zero => simp
    | succ n =>
      exact (NNReal.rpow_pos (nnnorm_pos.mpr (sub_ne_zero.mpr (hq n).symm))).ne'
  rw [h, NNReal.inv_rpow, ENNReal.coe_inv h1, one_div, inv_inv]

end MathlibExt.QExponential
