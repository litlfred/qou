import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.AnnulusDen
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.KroneckerTailContinuousAt
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.KroneckerCoeffZeroEq
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.ThetaContinuousAt
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.NormOfRealPos
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.EventuallyNearOne
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.ThetaNearOne

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 34 of 61: `kron_const_limit`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 kron_const_limit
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

/-- `e₀(s) θ(s) → −(q; q)³_∞` as `s → 1⁻`. -/
theorem kron_const_limit (hq0 : q ≠ 0) (hq : ‖q‖ < 1) :
    Tendsto (fun s : ℝ => kroneckerCoeff q (s : ℂ) 0 * jacobiTheta (s : ℂ) q) (𝓝[<] 1) (𝓝 (-(pochInf q q) ^ 3)) := by
  have hP := (MathlibExt.QGamma.differentiable_pochInf hq).continuous
  have hc : ContinuousAt (fun z : ℂ => -z⁻¹ * (pochInf q (q * z) * pochInf q (z⁻¹ * q) * pochInf q q) +
      kroneckerTail q z * jacobiTheta z q) 1 := by
    have i1 : ContinuousAt (fun z : ℂ => z⁻¹) 1 := continuousAt_inv₀ one_ne_zero
    refine (i1.neg.mul (((hP.continuousAt.comp (continuousAt_const.mul continuousAt_id)).mul
      (ContinuousAt.comp (g := pochInf q) (f := fun z : ℂ => z⁻¹ * q) hP.continuousAt (i1.mul continuousAt_const))).mul continuousAt_const)).add ?_
    exact (kroneckerTail_continuousAt hq0 hq norm_one).mul (theta_continuousAt hq0 hq one_ne_zero)
  have ht := hc.tendsto.comp ((Complex.continuous_ofReal.tendsto' 1 1 (by simp)).mono_left nhdsWithin_le_nhds
    : Tendsto (fun s : ℝ => (s : ℂ)) (𝓝[<] 1) (𝓝 1))
  rw [jacobiTheta_one, inv_one, one_mul, mul_one, mul_zero, add_zero] at ht
  rw [show -(pochInf q q) ^ 3 = -1 * (pochInf q q * pochInf q q * pochInf q q) by ring]
  refine ht.congr' ?_
  filter_upwards [eventually_near_one hq] with s hs
  have hs0 : 0 < s := (norm_nonneg _).trans_lt hs.1
  have hs1 : (s : ℂ) ≠ 0 := by exact_mod_cast hs0.ne'
  have hs2 : (s : ℂ) ≠ 1 := by exact_mod_cast hs.2.ne
  have hs3 : ‖q‖ < ‖(s : ℂ)‖ := by rw [norm_ofReal_pos hs0]; exact hs.1
  simp only [Function.comp]
  rw [kroneckerCoeff_zero_eq hq0 hq hs1 (annulus_den hq0 hq hs3 (by rw [norm_ofReal_pos hs0]; exact hs.2.le) hs2), add_mul]
  congr 1
  conv_rhs => rw [theta_near_one hq0 hq hs1]
  rw [inv_mul_cancel_left₀ (sub_ne_zero.2 hs2.symm)]

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
