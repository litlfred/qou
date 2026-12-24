import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 38 of 111: `theta2_eq`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 theta2_eq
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

/-- The theta function at the base `r²` as a series in `r`. -/
theorem theta2_eq (x : ℂ) : jacobiTheta x (r ^ 2) = ∑' k : ℤ, (-1) ^ k * r ^ (k ^ 2 + k) * x ^ k := by
  unfold jacobiTheta jacobiThetaTerm; simp only [sq_zpow_tri]

end QOU.QCalculus.GaroufalidisWheelerConnection
