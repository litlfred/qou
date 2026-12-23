import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.Defs

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 20 of 61: `tsum_int_shear`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 tsum_int_shear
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

/-- a double series over `ℤ × ℤ`, summed along `i + k = m` -/
theorem tsum_int_shear {f : ℤ × ℤ → ℂ} (hf : Summable f) : ∑' x, f x = ∑' m : ℤ, ∑' i : ℤ, f (i, m - i) := by
  let E : ℤ × ℤ ≃ ℤ × ℤ :=
    { toFun := fun x => (x.2, x.1 - x.2), invFun := fun x => (x.1 + x.2, x.1)
      left_inv := fun x => by simp, right_inv := fun x => by simp }
  rw [← E.tsum_eq]
  exact Summable.tsum_prod (f := fun x => f (E x)) (E.summable_iff.2 hf)

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
