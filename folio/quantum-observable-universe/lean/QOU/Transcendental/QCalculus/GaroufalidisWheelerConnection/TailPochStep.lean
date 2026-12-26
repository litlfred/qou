import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.InvQPochStep

/-!
# `GaroufalidisWheelerConnection`, step 58 of 111: `tailPoch_step`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 tailPoch_step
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

/-- One step of the tail product `(q^{n+1};q)_∞`. -/
theorem tailPoch_step (hq : ‖q‖ < 1) (n : ℕ) : tailPoch q (n + 1) = tailPoch q n + q ^ (n + 1) * tailPoch q (n + 1) := by
  unfold tailPoch; linear_combination pochInf q q * inv_qPoch_step hq n

end QOU.QCalculus.GaroufalidisWheelerConnection
