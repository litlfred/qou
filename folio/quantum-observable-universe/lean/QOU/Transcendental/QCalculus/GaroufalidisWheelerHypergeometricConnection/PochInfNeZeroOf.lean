import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.Defs

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 1 of 61: `pochInf_ne_zero_of`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 pochInf_ne_zero_of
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

/-- The infinite `q`-Pochhammer symbol is nonzero when none of its factors vanishes. -/
theorem pochInf_ne_zero_of {q y : ℂ} (hq : ‖q‖ < 1) (h : ∀ n : ℕ, 1 - y * q ^ n ≠ 0) : pochInf q y ≠ 0 := by
  intro h0
  obtain ⟨n, hn⟩ := QOU.QCalculus.GaroufalidisWheelerConnection.pochInf_eq_zero hq h0
  exact h n (by rw [hn, sub_self])

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
