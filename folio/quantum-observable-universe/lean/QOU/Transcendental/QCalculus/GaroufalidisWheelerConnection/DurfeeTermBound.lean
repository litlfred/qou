import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ExistsInvBound
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormPowFourLt
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SummableQuad

/-!
# `GaroufalidisWheelerConnection`, step 54 of 109: `durfeeTerm_bound`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 durfeeTerm_bound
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

/-- `durfeeSum` converges absolutely. -/
theorem durfeeTerm_bound (hr0 : r ≠ 0) (hr : ‖r‖ < 1) (n : ℤ) : Summable fun k => ‖durfeeTerm r n k‖ := by
  obtain ⟨K, h1, hK⟩ := exists_inv_bound (norm_pow_four_lt hr)
  have hinj : Function.Injective fun k : ℕ => (k : ℤ) := Nat.cast_injective
  have h := (summable_quad hr0 hr 4 (2 - 4 * n) (n ^ 2 - n) (by norm_num)).comp_injective hinj
  refine Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (fun k => ?_) (h.mul_right (K ^ 2))
  unfold durfeeTerm
  rw [norm_mul, norm_pow, show (2 * (k : ℤ) - n) ^ 2 + (2 * k - n) =
    4 * (k : ℤ) ^ 2 + (2 - 4 * n) * k + (n ^ 2 - n) by ring]
  refine mul_le_mul_of_nonneg_left ?_ (norm_nonneg _)
  exact pow_le_pow_left₀ (norm_nonneg _) (hK k) 2

end QOU.QCalculus.GaroufalidisWheelerConnection
