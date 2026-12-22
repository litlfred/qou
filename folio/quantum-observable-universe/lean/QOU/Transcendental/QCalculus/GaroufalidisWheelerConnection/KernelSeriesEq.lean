import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.KernelSeriesSummable
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.TsumTwo
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.KernelCoeffRec
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.KernelCoeffRecOne

/-!
# `GaroufalidisWheelerConnection`, step 23 of 109: `kernelSeries_eq`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 kernelSeries_eq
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

/-- The `q`-difference equation of `kernelSeries`. -/
theorem kernelSeries_eq (hr0 : r ≠ 0) (hr : ‖r‖ < 1) (ξ : ℂ) :
    kernelSeries r ξ = (1 - r ^ 6 * ξ ^ 2) * kernelSeries r (r ^ 4 * ξ) - 2 * r ^ 2 * ξ * kernelSeries r (r ^ 2 * ξ) := by
  have h0 := kernelSeries_summable hr0 hr ξ
  have h4 := kernelSeries_summable hr0 hr (r ^ 4 * ξ)
  have h2 := kernelSeries_summable hr0 hr (r ^ 2 * ξ)
  have e0 : kernelSeries r ξ = kernelCoeff r 0 + kernelCoeff r 1 * ξ + ∑' k, kernelCoeff r (k + 2) * ξ ^ (k + 2) := by
    unfold kernelSeries; rw [tsum_two h0]; simp
  have e1 : kernelSeries r (r ^ 4 * ξ) = kernelCoeff r 0 + kernelCoeff r 1 * (r ^ 4 * ξ) +
      ∑' k, kernelCoeff r (k + 2) * (r ^ 4 * ξ) ^ (k + 2) := by
    unfold kernelSeries; rw [tsum_two h4]; simp
  have e2 : kernelSeries r (r ^ 2 * ξ) = kernelCoeff r 0 + ∑' k, kernelCoeff r (k + 1) * (r ^ 2 * ξ) ^ (k + 1) := by
    unfold kernelSeries; rw [h2.tsum_eq_zero_add]; simp
  have g0 := (summable_nat_add_iff 2).2 h0
  have g4 := (summable_nat_add_iff 2).2 h4
  have g2 := (summable_nat_add_iff 1).2 h2
  have e3 : (∑' k, kernelCoeff r (k + 2) * ξ ^ (k + 2)) - ∑' k, kernelCoeff r (k + 2) * (r ^ 4 * ξ) ^ (k + 2) =
      -(r ^ 6 * ξ ^ 2) * kernelSeries r (r ^ 4 * ξ) -
        2 * r ^ 2 * ξ * ∑' k, kernelCoeff r (k + 1) * (r ^ 2 * ξ) ^ (k + 1) := by
    rw [show kernelSeries r (r ^ 4 * ξ) = ∑' k, kernelCoeff r k * (r ^ 4 * ξ) ^ k from rfl]
    rw [← g0.tsum_sub g4, ← tsum_mul_left, ← tsum_mul_left,
      ← (h4.mul_left _).tsum_sub (g2.mul_left _)]
    refine tsum_congr fun k => ?_
    have := kernelCoeff_rec hr k
    simp only [mul_pow, ← pow_mul]
    linear_combination ξ ^ (k + 2) * this
  have e5 := kernelCoeff_rec_one hr
  generalize kernelSeries r ξ = A0 at *
  generalize kernelSeries r (r ^ 4 * ξ) = A1 at *
  generalize kernelSeries r (r ^ 2 * ξ) = A2 at *
  generalize (∑' k, kernelCoeff r (k + 2) * ξ ^ (k + 2)) = S0 at *
  generalize (∑' k, kernelCoeff r (k + 2) * (r ^ 4 * ξ) ^ (k + 2)) = S1 at *
  generalize (∑' k, kernelCoeff r (k + 1) * (r ^ 2 * ξ) ^ (k + 1)) = S2 at *
  linear_combination e0 - e1 + e3 + ξ * e5 + 2 * r ^ 2 * ξ * e2

end QOU.QCalculus.GaroufalidisWheelerConnection
