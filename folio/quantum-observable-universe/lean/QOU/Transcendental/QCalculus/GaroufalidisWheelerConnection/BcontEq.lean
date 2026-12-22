import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.BfuelEq

/-!
# `GaroufalidisWheelerConnection`, step 36 of 111: `Bcont_eq`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 Bcont_eq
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

/-- The continued Borel transform is `kernelSeries r ξ / (r²ξ²; r⁴)_∞`, with `r = e(τ/4)`. -/
theorem Bcont_eq {τ : ℂ} (hτ : 0 < τ.im) {ξ : ℂ}
    (h0 : pochInf (e (τ / 4) ^ 4) (e (τ / 4) ^ 2 * ξ ^ 2) ≠ 0) :
    Bcont τ ξ = kernelSeries (e (τ / 4)) ξ / pochInf (e (τ / 4) ^ 4) (e (τ / 4) ^ 2 * ξ ^ 2) := by
  refine Tendsto.limUnder_eq (tendsto_const_nhds.congr' ?_)
  have hr := norm_e_lt hτ
  have ht : Tendsto (fun n : ℕ => ‖ξ‖ * ‖e (τ / 4)‖ ^ (2 * n)) atTop (𝓝 0) := by
    have := (tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity)
      (pow_lt_one₀ (norm_nonneg _) hr two_ne_zero)).const_mul ‖ξ‖
    simpa [pow_mul] using this
  filter_upwards [ht.eventually (gt_mem_nhds one_pos)] with n hn
  exact (Bfuel_eq hτ n ξ hn h0).symm

end QOU.QCalculus.GaroufalidisWheelerConnection
