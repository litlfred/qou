import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.Defs

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 29 of 61: `theta_zero`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 theta_zero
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

/-- The zeros of the theta function are the powers of `q`. -/
theorem theta_zero (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {t : ℂ} (ht : t ≠ 0) (h : jacobiTheta t q = 0) :
    ∃ n : ℤ, t = q ^ n := by
  rw [theta_product hq0 hq ht] at h
  rcases mul_eq_zero.1 h with h | h
  · rcases mul_eq_zero.1 h with h | h
    · obtain ⟨n, hn⟩ := pochInf_eq_zero hq h
      refine ⟨-((n : ℤ) + 1), ?_⟩
      rw [zpow_neg]
      refine eq_inv_of_mul_eq_one_left ?_
      rw [zpow_add_one₀ hq0, zpow_natCast]; linear_combination hn
    · obtain ⟨n, hn⟩ := pochInf_eq_zero hq h
      refine ⟨n, ?_⟩
      rw [zpow_natCast]
      have := mul_inv_cancel₀ ht
      linear_combination -t * hn + q ^ n * this
  · exact absurd h (pochInf_ne_zero hq hq)

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
