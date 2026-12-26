import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.ThetaCoeffSummable
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.DenBoundInt

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 17 of 61: `kroneckerCoeff_summable`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 kroneckerCoeff_summable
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

/-- The series defining `kroneckerCoeff` converges. -/
theorem kroneckerCoeff_summable (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {A : ℂ} (hA0 : A ≠ 0) (hA : ∀ s : ℤ, 1 - A * q ^ s ≠ 0) (m : ℤ) :
    Summable fun i : ℤ => thetaCoeff q i * (1 - A * q ^ (m - i))⁻¹ := by
  obtain ⟨C, h0, h⟩ := den_bound_int hq0 hq hA0 hA
  have h1 := thetaCoeff_summable hq0 hq (one_ne_zero)
  simp only [one_zpow, mul_one] at h1
  refine Summable.of_norm_bounded (h1.mul_right C) fun i => ?_
  rw [norm_mul]; exact mul_le_mul_of_nonneg_left (h _) (norm_nonneg _)

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
