import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.KronConstOpen

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 36 of 61: `kron_const_closed`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 kron_const_closed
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

/-- `e₀(A) θ(A) = −(q; q)³_∞` for `|q| < |A| ≤ 1`, `A ≠ 1`. -/
theorem kron_const_closed (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {A : ℂ} (h1 : ‖q‖ < ‖A‖) (h2 : ‖A‖ ≤ 1) (hA : A ≠ 1) :
    kroneckerCoeff q A 0 * jacobiTheta A q = -(pochInf q q) ^ 3 := by
  rcases h2.lt_or_eq with h | h
  · exact kron_const_open hq0 hq h1 h
  have hA0 : A ≠ 0 := norm_pos_iff.1 ((norm_nonneg _).trans_lt h1)
  have hc : ContinuousAt (fun z : ℂ => ((1 - z)⁻¹ + kroneckerTail q z) * jacobiTheta z q) A :=
    (((continuousAt_const.sub continuousAt_id).inv₀ (sub_ne_zero.2 hA.symm)).add (kroneckerTail_continuousAt hq0 hq h)).mul
      (theta_continuousAt hq0 hq hA0)
  have ht := hc.tendsto.comp (((Complex.continuous_ofReal.mul continuous_const).tendsto' 1 A (by simp)).mono_left nhdsWithin_le_nhds
    : Tendsto (fun s : ℝ => (s : ℂ) * A) (𝓝[<] 1) (𝓝 A))
  rw [kroneckerCoeff_zero_eq hq0 hq hA0 (annulus_den hq0 hq h1 h2 hA)]
  refine tendsto_nhds_unique ht (tendsto_const_nhds.congr' ?_)
  filter_upwards [eventually_near_one hq] with s hs
  have hs0 : 0 < s := (norm_nonneg _).trans_lt hs.1
  have n1 : ‖(s : ℂ) * A‖ = s := by rw [norm_mul, norm_ofReal_pos hs0, h, mul_one]
  have n2 : (s : ℂ) * A ≠ 1 := fun e => by rw [e, norm_one] at n1; exact hs.2.ne n1.symm
  have n3 : (s : ℂ) * A ≠ 0 := mul_ne_zero (by exact_mod_cast hs0.ne') hA0
  simp only [Function.comp, Pi.mul_apply]
  rw [← kroneckerCoeff_zero_eq hq0 hq n3 (annulus_den hq0 hq (by rw [n1]; exact hs.1) (by rw [n1]; exact hs.2.le) n2)]
  exact (kron_const_open hq0 hq (by rw [n1]; exact hs.1) (by rw [n1]; exact hs.2)).symm

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
