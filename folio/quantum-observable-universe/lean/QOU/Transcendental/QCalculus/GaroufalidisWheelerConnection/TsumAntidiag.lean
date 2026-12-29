import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 41 of 111: `tsum_antidiag`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 tsum_antidiag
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

/-- A double series summed along antidiagonals. -/
theorem tsum_antidiag {f : ℕ × ℕ → ℂ} (hf : Summable f) :
    ∑' x, f x = ∑' k, ∑ x ∈ antidiagonal k, f x := by
  have hf' : Summable fun c => f (Finset.HasAntidiagonal.sigmaAntidiagonalEquivProd c) :=
    Finset.HasAntidiagonal.sigmaAntidiagonalEquivProd.summable_iff.2 hf
  rw [← Finset.HasAntidiagonal.sigmaAntidiagonalEquivProd.tsum_eq f, hf'.tsum_sigma']
  · refine tsum_congr fun k => ?_
    rw [tsum_fintype]
    exact Finset.sum_coe_sort (antidiagonal k) f
  · exact fun k => Summable.of_finite

end QOU.QCalculus.GaroufalidisWheelerConnection
