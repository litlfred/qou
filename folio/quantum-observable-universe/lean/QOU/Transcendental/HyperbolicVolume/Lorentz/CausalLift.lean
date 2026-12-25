import QOU.Transcendental.HyperbolicVolume.Lorentz.PushCausalNull

set_option autoImplicit false

/-!
# The Lorentz model and geodesic simplices: `causal_lift`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Lorentz`.

Archimedean step: T3 `causal_lift`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof

namespace QOU.HyperbolicVolume

/-! ### Geodesic simplices -/

/-- A vertex in `H³ ∪ ∂H³`: a point of `H³` or an ideal point. -/
noncomputable def lift : H3 ⊕ Option ℂ → ℝ × ℂ × ℝ
  | .inl p => liftH p
  | .inr b => liftB b

theorem causal_lift (x : H3 ⊕ Option ℂ) : Causal (lift x) := by
  cases x with
  | inl p => exact causal_liftH p
  | inr b => exact causal_liftB b

end QOU.HyperbolicVolume
