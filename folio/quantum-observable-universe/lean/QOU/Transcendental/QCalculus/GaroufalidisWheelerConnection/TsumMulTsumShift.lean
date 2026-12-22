import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 75 of 109: `tsum_mul_tsum_shift`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 tsum_mul_tsum_shift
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

/-- The product of a two-sided and a one-sided series as a two-sided series of convolutions. -/
theorem tsum_mul_tsum_shift {u : ℤ → ℂ} {g : ℕ → ℂ} (hu : Summable fun i => ‖u i‖) (hg : Summable fun k => ‖g k‖) :
    Summable (fun x : ℤ × ℕ => u (x.1 - x.2) * g x.2) ∧
    (∑' j, u j) * ∑' k, g k = ∑' m : ℤ, ∑' k : ℕ, u (m - k) * g k := by
  have h : Summable fun x : ℤ × ℕ => u x.1 * g x.2 := summable_mul_of_summable_norm hu hg
  have h' : Summable fun x => (fun x : ℤ × ℕ => u x.1 * g x.2) (convEquiv x) :=
    convEquiv.summable_iff.2 h
  refine ⟨h', ?_⟩
  rw [tsum_mul_tsum_of_summable_norm hu hg, ← convEquiv.tsum_eq (fun x : ℤ × ℕ => u x.1 * g x.2), h'.tsum_prod]
  rfl

end QOU.QCalculus.GaroufalidisWheelerConnection
