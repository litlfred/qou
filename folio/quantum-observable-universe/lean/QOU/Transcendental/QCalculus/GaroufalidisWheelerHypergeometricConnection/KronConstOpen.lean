import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.KronConstEq
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.KronConstLimit

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 35 of 61: `kron_const_open`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 kron_const_open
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

/-- `e₀(t) θ(t) = −(q; q)³_∞` for `|q| < |t| < 1`. -/
theorem kron_const_open (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {t : ℂ} (h1 : ‖q‖ < ‖t‖) (h2 : ‖t‖ < 1) :
    kroneckerCoeff q t 0 * jacobiTheta t q = -(pochInf q q) ^ 3 := by
  refine tendsto_nhds_unique (tendsto_const_nhds.congr' ?_) (kron_const_limit hq0 hq)
  have h : ∀ᶠ s : ℝ in 𝓝[<] 1, ‖q‖ < s * ‖t‖ := by
    have : Tendsto (fun s : ℝ => s * ‖t‖) (𝓝[<] 1) (𝓝 (1 * ‖t‖)) :=
      (tendsto_id.mono_left nhdsWithin_le_nhds).mul_const _
    exact this.eventually (lt_mem_nhds (by rwa [one_mul]))
  filter_upwards [eventually_near_one hq, h] with s hs h
  have hs0 : 0 < s := (norm_nonneg _).trans_lt hs.1
  refine (kron_const_eq hq0 hq (by rw [norm_ofReal_pos hs0]; exact hs.1) (by rw [norm_ofReal_pos hs0]; exact hs.2) h1 h2 fun e => ?_).symm
  rw [← e, norm_mul, norm_ofReal_pos hs0] at h; exact lt_irrefl _ h

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
