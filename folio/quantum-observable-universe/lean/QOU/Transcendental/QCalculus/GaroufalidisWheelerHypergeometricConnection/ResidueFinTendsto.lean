import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.PochInfNeZeroOf
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.GenericDen2
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.OneSubQPowNeZero

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 8 of 61: `residueFin_tendsto`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 residueFin_tendsto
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

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {q : ℂ} {a b : ι → ℂ}

/-- The finite residue factors converge to the residue constants. -/
theorem residueFin_tendsto (G : Generic q a b) (j : ι) : Tendsto (residueFin q a b j) atTop (𝓝 (residueConst q a b j)) := by
  refine (tendsto_finset_prod _ fun i _ => tendsto_cPoch G.q1 _).div
    ((tendsto_finset_prod _ fun i _ => tendsto_cPoch G.q1 _).mul ((tendsto_cPoch G.q1 _).comp (tendsto_sub_atTop_nat 1))) ?_
  exact mul_ne_zero (prod_ne_zero_iff.2 fun i hi => pochInf_ne_zero_of G.q1 (G.den2 (mem_erase.1 hi).1)) (pochInf_ne_zero_of G.q1 (one_sub_q_pow_ne_zero G.q1))

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
