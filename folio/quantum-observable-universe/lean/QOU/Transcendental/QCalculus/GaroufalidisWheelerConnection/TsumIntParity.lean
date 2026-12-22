import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 52 of 109: `tsum_int_parity`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 tsum_int_parity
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

/-- A series over `ℤ` splits into its even and odd parts. -/
theorem tsum_int_parity {f : ℤ → ℂ} (hf : Summable f) :
    ∑' k, f k = ∑' i : ℤ, f (2 * i) + ∑' i : ℤ, f (2 * i + 1) := by
  have hf' : Summable fun c => f ((Int.divModEquiv 2).symm c) := (Int.divModEquiv 2).symm.summable_iff.2 hf
  have i0 : Function.Injective fun i : ℤ => 2 * i := fun a b h => by simpa using h
  have i1 : Function.Injective fun i : ℤ => 2 * i + 1 := fun a b h => by simpa using h
  have g0 : Summable fun i : ℤ => f (2 * i) := hf.comp_injective i0
  have g1 : Summable fun i : ℤ => f (2 * i + 1) := hf.comp_injective i1
  rw [← (Int.divModEquiv 2).symm.tsum_eq f, hf'.tsum_prod, ← g0.tsum_add g1]
  refine tsum_congr fun i => ?_
  rw [tsum_fintype, Fin.sum_univ_two]
  simp [Int.divModEquiv, mul_comm]

end QOU.QCalculus.GaroufalidisWheelerConnection
