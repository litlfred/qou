import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 33 of 109: `Bser_eq`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 Bser_eq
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

/-- The series `Bser` of the paper, in the fourth root of `q`. -/
theorem Bser_eq (τ ξ : ℂ) : Bser τ ξ = squareSeries (e (τ / 4)) ξ := by
  have Bcoef_eq : ∀ (τ : ℂ) (k : ℕ), Bcoef τ k = squareCoeff (e (τ / 4)) k :=
    borel_coeff_eq_convolution eChar
  unfold Bser squareSeries; exact tsum_congr fun k => by rw [Bcoef_eq]

end QOU.QCalculus.GaroufalidisWheelerConnection
