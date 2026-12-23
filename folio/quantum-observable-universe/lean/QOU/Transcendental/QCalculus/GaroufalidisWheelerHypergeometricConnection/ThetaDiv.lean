import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.Defs

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 47 of 61: `theta_div`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 theta_div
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

/-- `θ(q⁻¹ y) = −y θ(y)` -/
theorem theta_div {τ : ℂ} (hτ : ‖e τ‖ < 1) {y : ℂ} (hy : y ≠ 0) :
    jacobiTheta ((e τ)⁻¹ * y) (e τ) = -y * jacobiTheta y (e τ) := by
  have := jacobiTheta_div_q hy (e_ne_zero τ) hτ
  linear_combination this

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
