import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormSqLt
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.LaplaceNumDiff
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ThetaDiff
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.EllipticFactorDiff
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.LogSeriesDiff
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.InverseSquareSeriesDiff

/-!
# `GaroufalidisWheelerConnection`, step 100 of 109: `connectionDefect_diff`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T3 connectionDefect_diff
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

/-- `connectionDefect` is entire in the logarithms of its arguments. -/
theorem connectionDefect_diff (hr0 : r ≠ 0) (hr : ‖r‖ < 1) {α β : ℂ → ℂ} (hα : Differentiable ℂ α)
    (hβ : Differentiable ℂ β) : Differentiable ℂ fun w => connectionDefect r (e (α w)) (e (β w)) := by
  have hq := norm_pow_four_lt hr; have hp := norm_sq_lt hr
  have da : Differentiable ℂ fun w => e (α w) := differentiable_e.comp hα
  have db : Differentiable ℂ fun w => e (β w) := differentiable_e.comp hβ
  have dai : Differentiable ℂ fun w => (e (α w))⁻¹ := fun w => (da w).inv (e_ne_zero _)
  have na : ∀ w, e (α w) ≠ 0 := fun w => e_ne_zero _
  have nb : ∀ w, e (β w) ≠ 0 := fun w => e_ne_zero _
  have dab := da.mul db
  have nab : ∀ w, e (α w) * e (β w) ≠ 0 := fun w => mul_ne_zero (na w) (nb w)
  have d1 := theta_diff (pow_ne_zero 4 hr0) hq da na
  have d2 : Differentiable ℂ fun w => laplaceNum r (e (α w) * e (β w)) (e (β w)) := by
    simp only [← e_add]; exact laplaceNum_diff hr0 hr (hα.add hβ) hβ
  have d3 := (inverseSquareSeries_diff hr0 hr).comp dai
  have d4 := theta_diff (pow_ne_zero 2 hr0) hp db nb
  have d5 := ellipticFactor_diff hq ((dab.pow 2).const_mul (r ^ 2)) (fun w => mul_ne_zero (pow_ne_zero 2 hr0) (pow_ne_zero 2 (nab w)))
  have d6 := (logSeries_diff hr0 hr).comp da
  have d7 := theta_diff (pow_ne_zero 2 hr0) hp dab nab
  have d8 := theta_diff (pow_ne_zero 4 hr0) hq ((da.mul (db.pow 2)).mul_const (r ^ 2)⁻¹)
    (fun w => mul_ne_zero (mul_ne_zero (na w) (pow_ne_zero 2 (nb w))) (inv_ne_zero (pow_ne_zero 2 hr0)))
  exact ((d1.mul d2).add ((d3.const_mul _).mul (d4.mul d5))).sub (d6.mul (d7.mul d8))

end QOU.QCalculus.GaroufalidisWheelerConnection
