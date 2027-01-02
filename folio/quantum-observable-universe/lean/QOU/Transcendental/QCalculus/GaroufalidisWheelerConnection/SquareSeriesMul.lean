import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.KernelSeriesDifferentiable
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.KernelSeriesZero
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.KernelSeriesEq
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.FeUnique
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SquareSeriesContinuousAt
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SquareSeriesEq

/-!
# `GaroufalidisWheelerConnection`, step 32 of 111: `squareSeries_mul`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 squareSeries_mul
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

variable {r : ℂ}

/-- The Borel transform times `(r²ξ²; r⁴)_∞` is the entire function `kernelSeries`: both sides solve the same `q`-difference equation and agree at the origin. -/
theorem squareSeries_mul (hr0 : r ≠ 0) (hr : ‖r‖ < 1) {ξ : ℂ} (hξ : ‖ξ‖ < 1) :
    squareSeries r ξ * pochInf (r ^ 4) (r ^ 2 * ξ ^ 2) = kernelSeries r ξ := by
  have hq := norm_pow_four_lt hr
  refine fe_unique hr0 hr (f := fun ξ => squareSeries r ξ * pochInf (r ^ 4) (r ^ 2 * ξ ^ 2)) (g := kernelSeries r) hξ
    (fun ξ hξ => ?_) (fun ξ _ => kernelSeries_eq hr0 hr ξ) ?_ (kernelSeries_differentiable hr0 hr 0).continuousAt ?_
  · have h := squareSeries_eq hr0 hr hξ
    have p1 := pochInf_shift hq (r ^ 2 * ξ ^ 2)
    have p2 := pochInf_shift hq (r ^ 6 * ξ ^ 2)
    rw [show r ^ 2 * ξ ^ 2 * r ^ 4 = r ^ 6 * ξ ^ 2 by ring] at p1
    try dsimp only
    rw [show r ^ 2 * (r ^ 4 * ξ) ^ 2 = r ^ 6 * ξ ^ 2 * r ^ 4 by ring,
      show r ^ 2 * (r ^ 2 * ξ) ^ 2 = r ^ 6 * ξ ^ 2 by ring, p1]
    linear_combination pochInf (r ^ 4) (r ^ 6 * ξ ^ 2) * h + squareSeries r (r ^ 4 * ξ) * p2
  · refine (squareSeries_continuousAt hr0 hr).mul ?_
    exact ((MathlibExt.QGamma.differentiable_pochInf hq).continuous.comp (by fun_prop)).continuousAt
  · have : squareSeries r 0 = 1 := by
      unfold squareSeries
      rw [tsum_eq_single 0 (fun k hk => by simp [hk])]
      simp [squareCoeff, convCoeff, qPoch]
    simp [this, kernelSeries_zero, pochInf]

end QOU.QCalculus.GaroufalidisWheelerConnection
