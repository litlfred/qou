import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 20 of 111: `tsum_two`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 tsum_two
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

/-- Splitting the first two terms off a convergent series. -/
theorem tsum_two {a : ℕ → ℂ} (h : Summable a) : ∑' k, a k = a 0 + a 1 + ∑' k, a (k + 2) := by
  rw [h.tsum_eq_zero_add, ((summable_nat_add_iff 1).2 h).tsum_eq_zero_add, add_assoc]

end QOU.QCalculus.GaroufalidisWheelerConnection
