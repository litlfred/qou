import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.Defs

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 5 of 61: `one_sub_q_pow_ne_zero`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 one_sub_q_pow_ne_zero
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

/-- No factor of `(q; q)_∞` vanishes for `|q| < 1`. -/
theorem one_sub_q_pow_ne_zero (hq : ‖q‖ < 1) (n : ℕ) : 1 - q * q ^ n ≠ 0 := by
  intro h
  have h1 := congrArg norm (sub_eq_zero.1 h)
  rw [norm_one, ← pow_succ', norm_pow] at h1
  exact absurd h1.symm (pow_lt_one₀ (norm_nonneg _) hq (by omega)).ne

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
