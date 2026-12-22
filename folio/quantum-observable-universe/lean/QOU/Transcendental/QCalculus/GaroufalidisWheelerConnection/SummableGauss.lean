import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 11 of 109: `summable_gauss`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 summable_gauss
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

/-- `Σ_j ρ^{j²} A^j` converges for `0 < ρ < 1`. -/
theorem summable_gauss {ρ A : ℝ} (h0 : 0 < ρ) (h1 : ρ < 1) (hA : 0 < A) :
    Summable fun j : ℕ => ρ ^ (j ^ 2) * A ^ j := by
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (inv_pos.2 hA) h1
  have hr : ρ ^ N * A < 1 := by
    have := mul_lt_mul_of_pos_right hN hA; rwa [inv_mul_cancel₀ hA.ne'] at this
  refine Summable.of_norm_bounded_eventually_nat
    (summable_geometric_of_lt_one (by positivity) hr) ?_
  filter_upwards [eventually_ge_atTop N] with j hj
  rw [Real.norm_of_nonneg (by positivity), mul_pow, ← pow_mul]
  refine mul_le_mul_of_nonneg_right (pow_le_pow_of_le_one h0.le h1.le ?_) (by positivity)
  nlinarith

end QOU.QCalculus.GaroufalidisWheelerConnection
