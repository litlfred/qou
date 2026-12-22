import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 42 of 109: `tsum_diag`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 tsum_diag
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

/-- A double series summed along diagonals. -/
theorem tsum_diag {f : ℕ × ℕ → ℂ} (hf : Summable f) :
    ∑' x, f x = ∑' j : ℤ, ∑' b : ℕ, f (b + j.toNat, b + (-j).toNat) := by
  have hf' : Summable fun c => f (diagEquiv.symm c) := diagEquiv.symm.summable_iff.2 hf
  rw [← diagEquiv.symm.tsum_eq f, hf'.tsum_prod]
  rfl

end QOU.QCalculus.GaroufalidisWheelerConnection
