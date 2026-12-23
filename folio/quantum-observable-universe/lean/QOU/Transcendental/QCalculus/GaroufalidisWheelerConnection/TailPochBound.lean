import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ExistsInvBound

/-!
# `GaroufalidisWheelerConnection`, step 60 of 111: `tailPoch_bound`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 tailPoch_bound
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

/-- The tail product is bounded. -/
theorem tailPoch_bound (hq : ‖q‖ < 1) : ∃ K : ℝ, 0 ≤ K ∧ ∀ n, ‖tailPoch q n‖ ≤ K := by
  obtain ⟨K, h1, hK⟩ := exists_inv_bound hq
  refine ⟨‖pochInf q q‖ * K, by positivity, fun n => ?_⟩
  unfold tailPoch; rw [norm_mul]; gcongr; exact hK n

end QOU.QCalculus.GaroufalidisWheelerConnection
