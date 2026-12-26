import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.PochInfNeZeroOf
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.BoundedOfTendsto

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 45 of 61: `coeffAtZero_bound`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 coeffAtZero_bound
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

variable {ι : Type*} [Fintype ι] {q : ℂ} {a b : ι → ℂ}

/-- The coefficients of the series at `t = 0` are bounded. -/
theorem coeffAtZero_bound (hq : ‖q‖ < 1) (hb : ∀ i (n : ℕ), 1 - b i * q ^ n ≠ 0) :
    ∃ C : ℝ, ∀ k : ℕ, ‖(∏ i, cPoch q (a i) k) / (∏ i, cPoch q (b i) k)‖ ≤ C :=
  bounded_of_tendsto ((tendsto_finset_prod _ fun _ _ => tendsto_cPoch hq _).div
    (tendsto_finset_prod _ fun _ _ => tendsto_cPoch hq _) (prod_ne_zero_iff.2 fun i _ => pochInf_ne_zero_of hq (hb i)))

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
