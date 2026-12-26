import QOU.Transcendental.Observations.DipoleWeakResolvent.IntegrableBddMul

/-!
# DipoleWeakResolvent: `chart`

One archimedean statement of `QOU.Transcendental.Observations.DipoleWeakResolvent`.

Archimedean step: T2 chart
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.DipoleWeakResolvent

open MeasureTheory Set Polynomial Filter Topology
open QOU.Observations.CoulombDipoleResolvent
open QOU.Transcendental.Observations.CoulombFormDomain

variable {p κ : ℝ}

theorem chart (hp : 0 < p) (hκ : p < 2 * κ) : |tS p κ| < 1 ∧ p / κ < 2 := by
  have hκ0 : 0 < κ := by linarith
  refine ⟨?_, by rw [div_lt_iff₀ hκ0]; linarith⟩
  have h := chart_abs (t := tS p κ) hp hκ0 (div_mul_cancel₀ _ (by positivity))
  exact abs_lt.2 h

end QOU.Transcendental.Observations.DipoleWeakResolvent
