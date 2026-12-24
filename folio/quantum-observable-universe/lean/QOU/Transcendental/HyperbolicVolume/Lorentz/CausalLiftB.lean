import QOU.Transcendental.HyperbolicVolume.Lorentz.CausalLiftH

set_option autoImplicit false

/-!
# The Lorentz model and geodesic simplices: `causal_liftB`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Lorentz`.

Archimedean step: T3 `causal_liftB`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof

namespace QOU.HyperbolicVolume

theorem causal_liftB (b : Option ℂ) : Causal (liftB b) := by
  refine ⟨by rw [Q_liftB], ?_, ?_⟩ <;> cases b <;> simp [liftB]

end QOU.HyperbolicVolume
