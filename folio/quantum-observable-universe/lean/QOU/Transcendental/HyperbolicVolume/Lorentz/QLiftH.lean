import QOU.Transcendental.HyperbolicVolume.Lorentz.QEqNorm

set_option autoImplicit false

/-!
# The Lorentz model and geodesic simplices: `Q_liftH`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Lorentz`.

Archimedean step: T3 `Q_liftH`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof

namespace QOU.HyperbolicVolume

theorem Q_liftH (p : H3) : Q (liftH p) = p.t ^ 2 := by
  simp [Q_eq_norm, liftH]

end QOU.HyperbolicVolume
