import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SquareCoeffBound

/-!
# `GaroufalidisWheelerConnection`, step 28 of 111: `squareCoeff_summable`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 squareCoeff_summable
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

/-- The coefficients (203) are absolutely summable. -/
theorem squareCoeff_summable (hr0 : r ≠ 0) (hr : ‖r‖ < 1) : Summable fun k => ‖squareCoeff r k‖ := by
  obtain ⟨C, h0, hC⟩ := squareCoeff_bound hr0 hr
  refine Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hC (Summable.mul_left C ?_)
  have hn : ‖‖r‖‖ < 1 := by simpa using hr
  have h1 := summable_pow_mul_geometric_of_norm_lt_one 1 hn
  have h2 := summable_geometric_of_lt_one (norm_nonneg r) hr
  refine (h1.add h2).congr fun k => by ring

end QOU.QCalculus.GaroufalidisWheelerConnection
