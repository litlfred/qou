import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 19 of 111: `kernelSeries_zero`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 kernelSeries_zero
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

/-- `kernelSeries` is 1 at the origin. -/
theorem kernelSeries_zero : kernelSeries r 0 = 1 := by
  have c_zero : ∀ {q : ℂ}, cCoef q 0 = 1 := by simp [cCoef, qPochFin]
  unfold kernelSeries
  rw [tsum_eq_single 0 (fun k hk => by simp [hk])]
  simp [kernelCoeff, c_zero]

end QOU.QCalculus.GaroufalidisWheelerConnection
