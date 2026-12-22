import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 62 of 109: `summable_npow`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 summable_npow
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

variable {q : ℂ}

/-- `Σ (n+1)‖q‖ⁿ` converges. -/
theorem summable_npow (hq : ‖q‖ < 1) : Summable fun n : ℕ => ((n : ℝ) + 1) * ‖q‖ ^ n := by
  have hn : ‖‖q‖‖ < 1 := by simpa using hq
  refine ((summable_pow_mul_geometric_of_norm_lt_one 1 hn).add
    (summable_geometric_of_lt_one (norm_nonneg q) hq)).congr fun k => by ring

end QOU.QCalculus.GaroufalidisWheelerConnection
