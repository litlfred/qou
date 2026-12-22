import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 39 of 109: `tendsto_inv_qPoch`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 tendsto_inv_qPoch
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

/-- `1/(q;q)_k → 1/(q;q)_∞`. -/
theorem tendsto_inv_qPoch (hq : ‖q‖ < 1) :
    Tendsto (fun k => (qPoch q k)⁻¹) atTop (𝓝 (pochInf q q)⁻¹) := by
  have h2 := (tendsto_cPoch hq q).inv₀ (pochInf_ne_zero hq hq)
  refine h2.congr fun k => ?_
  unfold QOU.Core.QGammaTower.cPoch qPoch
  simp only [pow_succ']

end QOU.QCalculus.GaroufalidisWheelerConnection
