import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 85 of 111: `laplaceNum_quasi`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 laplaceNum_quasi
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

/-- quasi-periodicity of `Φ` -/
theorem laplaceNum_quasi (hr0 : r ≠ 0) {x l : ℂ} (hx : x ≠ 0) (hl : l ≠ 0) :
    r ^ 4 * l * x ^ 2 * laplaceNum r (r ^ 2 * x) (r ^ 2 * l) = laplaceNum r x l := by
  unfold laplaceNum
  rw [← (Equiv.addRight (1 : ℤ)).tsum_eq (laplaceNumTerm r x l), ← tsum_mul_left]
  refine tsum_congr fun n => ?_
  unfold laplaceNumTerm
  simp only [Equiv.coe_addRight]
  have a1 : r ^ (2 * n) * (r ^ 2 * x) = r ^ (2 * (n + 1)) * x := by
    rw [← mul_assoc, ← zpow_natCast r 2, ← zpow_add₀ hr0]; congr 2; push_cast; ring
  have a2 : r ^ (2 - 4 * n) * ((r ^ 2 * x) ^ 2)⁻¹ = r ^ (2 - 4 * (n + 1)) * (x ^ 2)⁻¹ := by
    rw [mul_pow, mul_inv, ← mul_assoc, ← pow_mul, ← zpow_natCast r (2 * 2), ← zpow_neg, ← zpow_add₀ hr0]
    congr 2; push_cast; ring
  have a3 : r ^ (3 * (n + 1) ^ 2 + (n + 1)) = r ^ 4 * r ^ (3 * n ^ 2 + n) * r ^ (2 * n) * r ^ (4 * n) := by
    rw [← zpow_natCast r 4, ← zpow_add₀ hr0, ← zpow_add₀ hr0, ← zpow_add₀ hr0]; congr 1; push_cast; ring
  have a4 : (r ^ 2 * l) ^ n = r ^ (2 * n) * l ^ n := by
    rw [mul_zpow, ← zpow_natCast r 2, ← zpow_mul]; rfl
  have a5 : (r ^ 2 * x) ^ (2 * n) = r ^ (4 * n) * x ^ (2 * n) := by
    rw [mul_zpow, ← zpow_natCast r 2, ← zpow_mul]; congr 2; push_cast; ring
  have a6 : l ^ (n + 1) = l ^ n * l := zpow_add_one₀ hl n
  have a7 : x ^ (2 * (n + 1)) = x ^ (2 * n) * x ^ 2 := by
    rw [show 2 * (n + 1) = 2 * n + (2 : ℕ) by push_cast; ring, zpow_add₀ hx, zpow_natCast]
  rw [a1, a2, a3, a4, a5, a6, a7]; ring

end QOU.QCalculus.GaroufalidisWheelerConnection
