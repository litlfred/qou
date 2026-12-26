import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.Defs

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 2 of 61: `bounded_of_tendsto`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 bounded_of_tendsto
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection

open Finset Filter Topology
open MathlibExt.QEulerSeries QOU.QCalculus.QPartialFractions
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_one qPochInf)
open QOU.Core.QGammaTower (cPoch)
open QOU.Core.QPochhammerThetaTerm (tri tri_sub_one)
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_ne_zero)
open QOU.QCalculus.GaroufalidisWheelerConnection (differentiable_e pochInf_eq_zero theta_diff
  theta_product theta_shift)
open QOU.QCalculus.GaroufalidisWheelerHypergeometric

/-- A convergent sequence is bounded. -/
theorem bounded_of_tendsto {f : ℕ → ℂ} {L : ℂ} (h : Tendsto f atTop (𝓝 L)) : ∃ C : ℝ, ∀ n, ‖f n‖ ≤ C := by
  obtain ⟨C, hC⟩ := h.norm.bddAbove_range
  exact ⟨C, fun n => hC ⟨n, rfl⟩⟩

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
