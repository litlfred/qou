import QOU.Transcendental.HyperbolicVolume.Lorentz.QLiftH

set_option autoImplicit false

/-!
# The Lorentz model and geodesic simplices: `Q_liftB`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Lorentz`.

Archimedean step: T3 `Q_liftB`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof

namespace QOU.HyperbolicVolume

theorem Q_liftB (b : Option ℂ) : Q (liftB b) = 0 := by
  cases b <;> simp [Q_eq_norm, liftB]

end QOU.HyperbolicVolume
