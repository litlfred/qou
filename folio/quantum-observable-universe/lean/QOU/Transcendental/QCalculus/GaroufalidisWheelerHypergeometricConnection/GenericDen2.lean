import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.Defs

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 4 of 61: `Generic.den2`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 Generic.den2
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

/-- The denominators `(a_i/a_j; q)_m`, `i ≠ j`, have no zero factor. -/
theorem Generic.den2 (G : Generic q a b) {i j : ι} (hij : i ≠ j) (n : ℕ) : 1 - a i / a j * q ^ n ≠ 0 := by
  intro h
  have h1 := sub_eq_zero.1 h
  rw [div_mul_eq_mul_div, eq_div_iff (G.a0 j), one_mul] at h1
  exact hij (G.inj i j n 0 (by rw [pow_zero, mul_one, h1])).1

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
