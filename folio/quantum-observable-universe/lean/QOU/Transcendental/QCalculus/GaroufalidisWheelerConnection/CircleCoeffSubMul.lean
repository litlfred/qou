import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 5 of 111: `circleCoeff_sub_mul`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T3 circleCoeff_sub_mul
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

/-- The Fourier coefficient is linear. -/
theorem circleCoeff_sub_mul {g k : ℂ → ℂ} (hg : Continuous g) (hk : Continuous k) (C : ℂ) (n : ℤ) :
    circleCoeff (fun u => g u - C * k u) n = circleCoeff g n - C * circleCoeff k n := by
  have de : Continuous fun u => e (-n * u) := by unfold e; fun_prop
  unfold circleCoeff
  rw [← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_sub]
  · exact intervalIntegral.integral_congr fun x _ => by ring
  · exact ((de.mul hg).comp Complex.continuous_ofReal).intervalIntegrable _ _
  · exact ((continuous_const.mul (de.mul hk)).comp Complex.continuous_ofReal).intervalIntegrable _ _

end QOU.QCalculus.GaroufalidisWheelerConnection
