import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.Defs

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 49 of 61: `fSol_eq`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 fSol_eq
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

variable {n : ℕ} (z : ℂ) (p : Param n) (τ : ℂ)

/-- The solution `f` at `t = 0` in terms of `seriesAtZero` with the parameters of column `j`. -/
theorem fSol_eq (j : Fin (n + 1)) : fSol j z p τ =
    Bconst j p τ * jacobiTheta ((e τ)⁻¹ * b τ p j * e z) (e τ) / jacobiTheta (e z) (e τ) *
      seriesAtZero (e τ) (columnA p τ j) (columnB p τ j) (e z) := by
  have b_ne : ∀ (p : Param n) (τ : ℂ) (i : Fin (n + 1)), b τ p i ≠ 0 := fun _ τ i =>
    Fin.cases (e_ne_zero τ) (fun _ => e_ne_zero _) i
  unfold fSol
  simp only
  congr 1
  unfold phi seriesAtZero
  refine tsum_congr fun k => ?_
  rw [Fin.prod_univ_succAbove (fun i => cPoch (e τ) (columnB p τ j i) k) j, mul_comm (cPoch _ _ _)]
  rw [show columnB p τ j j = e τ from mul_div_cancel_right₀ _ (b_ne p τ j)]
  rfl

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
