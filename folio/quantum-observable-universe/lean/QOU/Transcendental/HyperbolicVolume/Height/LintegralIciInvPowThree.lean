import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.RingTheory.Complex
import QOU.Transcendental.HyperbolicVolume.FanDisk

set_option autoImplicit false

/-!
# The height integral over a fan: `lintegral_Ici_inv_pow_three`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Height`.

Archimedean step: T3 `lintegral_Ici_inv_pow_three`
-/

open MeasureTheory Set
open scoped Real

namespace QOU.HyperbolicVolume
open QOU.FluidDynamics

/-- `∫_c^∞ t⁻³ dt = 1/(2c²)` for `c > 0`. -/
theorem lintegral_Ici_inv_pow_three {c : ℝ} (hc : 0 < c) :
    ∫⁻ t in Ici c, ENNReal.ofReal ((t ^ 3)⁻¹) = ENNReal.ofReal (1 / (2 * c ^ 2)) := by
  have hrw : ∀ t ∈ Ioi c, (t ^ 3)⁻¹ = t ^ (-3 : ℝ) := by
    intro t ht
    have ht0 : 0 < t := hc.trans ht
    rw [Real.rpow_neg ht0.le, show (3:ℝ) = ((3:ℕ):ℝ) by norm_num, Real.rpow_natCast]
  rw [← setLIntegral_congr Ioi_ae_eq_Ici,
    setLIntegral_congr_fun measurableSet_Ioi (fun t ht => by rw [hrw t ht]),
    ← ofReal_integral_eq_lintegral_ofReal (integrableOn_Ioi_rpow_of_lt (by norm_num) hc),
    integral_Ioi_rpow_of_lt (by norm_num) hc]
  · congr 1
    rw [show (-3:ℝ) + 1 = -2 by norm_num, Real.rpow_neg hc.le,
      show (2:ℝ) = ((2:ℕ):ℝ) by norm_num, Real.rpow_natCast]
    field_simp
  · filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht
    exact Real.rpow_nonneg (hc.trans ht).le _

end QOU.HyperbolicVolume
