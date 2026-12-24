import QOU.Transcendental.HyperbolicVolume.Lorentz.QLiftB

set_option autoImplicit false

/-!
# The Lorentz model and geodesic simplices: `causal_liftH`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Lorentz`.

Archimedean step: T3 `causal_liftH`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof

namespace QOU.HyperbolicVolume

theorem causal_liftH (p : H3) : Causal (liftH p) :=
  ⟨by rw [Q_liftH]; positivity, by simp only [liftH]; positivity, by simp [liftH]⟩

end QOU.HyperbolicVolume
