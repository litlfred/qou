import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 34 of 109: `norm_e_lt`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 norm_e_lt
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution

/-- `‖e(τ/4)‖ < 1` on the upper half plane. -/
theorem norm_e_lt {τ : ℂ} (hτ : 0 < τ.im) : ‖e (τ / 4)‖ < 1 := by
  unfold QOU.QCalculus.GaroufalidisWheelerSlash.e
  rw [Complex.norm_exp, Real.exp_lt_one_iff]
  have : (2 * (Real.pi : ℂ) * Complex.I * (τ / 4)).re = -(Real.pi / 2 * τ.im) := by
    simp [Complex.mul_re, Complex.mul_im]; ring
  rw [this]; have := Real.pi_pos; nlinarith [mul_pos (half_pos this) hτ]

end QOU.QCalculus.GaroufalidisWheelerConnection
