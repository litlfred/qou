import QOU.Transcendental.HyperbolicVolume.Approximation.QBaryPos

set_option autoImplicit false

/-!
# Exhausting ideal tetrahedra by finite simplices: `causal_inVert`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Approximation`.

Archimedean step: T3 `causal_inVert`
-/

open MeasureTheory Set Complex QOU.FluidDynamics Filter Topology

namespace QOU.HyperbolicVolume

section Exhaust
variable {v : Fin 4 → Option ℂ}

theorem causal_inVert {ε : ℝ} (hε : 0 ≤ ε) (i : Fin 4) : Causal (inVert v ε i) :=
  (causal_liftB _).add ((causal_bary v).smul hε)

end Exhaust
end QOU.HyperbolicVolume
