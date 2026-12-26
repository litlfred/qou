import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.Defs

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 43 of 61: `power_series_diff`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T3 power_series_diff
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

/-- A power series with bounded coefficients is holomorphic in the unit disk. -/
theorem power_series_diff {c : ℕ → ℂ} {C : ℝ} (hC : ∀ m, ‖c m‖ ≤ C) :
    DifferentiableOn ℂ (fun s => ∑' m : ℕ, c m * s ^ m) (Metric.ball 0 1) := by
  intro s hs
  have hs' : ‖s‖ < 1 := by simpa using hs
  obtain ⟨r, h1, h2⟩ := exists_between hs'
  have hr : 0 ≤ r := (norm_nonneg _).trans h1.le
  have hd := Complex.differentiableOn_tsum_of_summable_norm (F := fun m s => c m * s ^ m) (U := Metric.ball (0 : ℂ) r)
    ((summable_geometric_of_lt_one hr h2).mul_left C)
    (fun m => ((differentiable_id.pow m).const_mul (c m)).differentiableOn) Metric.isOpen_ball
    (fun m w hw => by
      have hw' : ‖w‖ < r := by simpa using hw
      rw [norm_mul, norm_pow]
      exact mul_le_mul (hC m) (pow_le_pow_left₀ (norm_nonneg _) hw'.le m) (by positivity) ((norm_nonneg _).trans (hC m)))
  exact (hd.differentiableAt (Metric.isOpen_ball.mem_nhds (by simpa using h1))).differentiableWithinAt

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
