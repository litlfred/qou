import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 9 of 109: `exists_inv_bound`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 exists_inv_bound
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

/-- `1 / (q;q)_k` is bounded in `k` for `‖q‖ < 1`. -/
theorem exists_inv_bound (hq : ‖q‖ < 1) : ∃ K : ℝ, 1 ≤ K ∧ ∀ k, ‖(qPoch q k)⁻¹‖ ≤ K := by
  have h : Tendsto (fun k => ‖(qPoch q k)⁻¹‖) atTop (𝓝 ‖(pochInf q q)⁻¹‖) := by
    have h2 := (tendsto_cPoch hq q).inv₀ (pochInf_ne_zero hq hq)
    refine (h2.congr fun k => ?_).norm
    unfold QOU.Core.QGammaTower.cPoch qPoch
    simp only [pow_succ']
  obtain ⟨K, hK⟩ := h.bddAbove_range
  exact ⟨max 1 K, le_max_left _ _, fun k => (hK ⟨k, rfl⟩).trans (le_max_right _ _)⟩

end QOU.QCalculus.GaroufalidisWheelerConnection
