import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.Defs

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 3 of 61: `Generic.den1`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 Generic.den1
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

variable {ι : Type*} {q : ℂ} {a b : ι → ℂ}

/-- The denominators `(q a_j/a_i; q)_m` have no zero factor. -/
theorem Generic.den1 (G : Generic q a b) (i j : ι) (n : ℕ) : 1 - q * a j / a i * q ^ n ≠ 0 := by
  intro h
  have h1 := sub_eq_zero.1 h
  rw [div_mul_eq_mul_div, eq_div_iff (G.a0 i), one_mul] at h1
  have := (G.inj i j 0 (n + 1) (by rw [pow_zero, mul_one, h1]; ring)).2
  omega

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
