import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.Defs

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 28 of 61: `theta_continuousAt`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 theta_continuousAt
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

/-- The theta function is continuous away from `0`. -/
theorem theta_continuousAt (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {A : ℂ} (hA : A ≠ 0) :
    ContinuousAt (fun z => jacobiTheta z q) A := by
  have hP := (MathlibExt.QGamma.differentiable_pochInf hq).continuous
  have h : ContinuousAt (fun z : ℂ => pochInf q (q * z) * pochInf q z⁻¹ * pochInf q q) A :=
    ((hP.continuousAt.comp (continuousAt_const.mul continuousAt_id)).mul
      (hP.continuousAt.comp (continuousAt_inv₀ hA))).mul continuousAt_const
  refine h.congr ?_
  filter_upwards [isOpen_ne.mem_nhds hA] with z hz
  exact (theta_product hq0 hq hz).symm

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
