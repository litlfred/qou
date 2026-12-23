import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.Defs

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 39 of 61: `shear_prod`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 shear_prod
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

/-- A product of two series, over `ℕ` and `ℤ`, summed along the diagonals. -/
theorem shear_prod {u : ℕ → ℂ} {v : ℤ → ℂ} (hu : Summable fun m => ‖u m‖) (hv : Summable fun s => ‖v s‖) :
    (Summable fun k : ℤ => ∑' m : ℕ, u m * v (k + m)) ∧
    ∑' k : ℤ, ∑' m : ℕ, u m * v (k + m) = (∑' m, u m) * ∑' s, v s := by
  have h := summable_mul_of_summable_norm hu hv
  let E : ℤ × ℕ ≃ ℕ × ℤ :=
    { toFun := fun x => (x.2, x.1 + x.2), invFun := fun x => (x.2 - x.1, x.1)
      left_inv := fun x => by simp, right_inv := fun x => by simp }
  have h' : Summable fun x : ℤ × ℕ => u x.2 * v (x.1 + x.2) := E.summable_iff.2 h
  refine ⟨h'.prod, ?_⟩
  rw [tsum_mul_tsum_of_summable_norm hu hv, ← E.tsum_eq]
  exact (Summable.tsum_prod h').symm

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
