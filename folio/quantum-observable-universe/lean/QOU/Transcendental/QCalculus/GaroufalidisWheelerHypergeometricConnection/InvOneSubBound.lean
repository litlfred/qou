import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.BoundedOfTendsto

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 7 of 61: `inv_one_sub_bound`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 inv_one_sub_bound
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection

open Finset Filter Topology
open MathlibExt.QEulerSeries QOU.QCalculus.QPartialFractions
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_one qPochInf)
open QOU.Core.QGammaTower (cPoch)
open QOU.Core.QPochhammerThetaTerm (tri tri_sub_one)
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_ne_zero)
open QOU.QCalculus.GaroufalidisWheelerConnection (differentiable_e pochInf_eq_zero theta_diff
  theta_product theta_shift)
open QOU.QCalculus.GaroufalidisWheelerHypergeometric

variable {q : ℂ}

/-- The factors `1/(1 − A q^m x)` are bounded in `m`. -/
theorem inv_one_sub_bound {hq : ‖q‖ < 1} (A x : ℂ) (_h : ∀ m : ℕ, 1 - A * q ^ m * x ≠ 0) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ m : ℕ, ‖(1 - A * q ^ m * x)⁻¹‖ ≤ C := by
  have h1 : Tendsto (fun m : ℕ => (1 - A * q ^ m * x)⁻¹) atTop (𝓝 (1 - A * 0 * x)⁻¹) :=
    ((((tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq).const_mul A).mul_const x).const_sub 1).inv₀ (by simp)
  obtain ⟨C, hC⟩ := bounded_of_tendsto h1
  exact ⟨C, (norm_nonneg _).trans (hC 0), hC⟩

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
