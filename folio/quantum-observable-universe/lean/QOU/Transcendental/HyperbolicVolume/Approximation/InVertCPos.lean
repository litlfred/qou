import QOU.Transcendental.HyperbolicVolume.Approximation.QInVertPos

set_option autoImplicit false

/-!
# Exhausting ideal tetrahedra by finite simplices: `inVert_c_pos`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Approximation`.

Archimedean step: T3 `inVert_c_pos`
-/

open MeasureTheory Set Complex QOU.FluidDynamics Filter Topology

namespace QOU.HyperbolicVolume

section Exhaust
variable {v : Fin 4 → Option ℂ}

theorem inVert_c_pos (hv : Function.Injective v) {ε : ℝ} (hε : 0 < ε) (i : Fin 4) :
    0 < (inVert v ε i).2.2 :=
  (pos_of_Q_pos (causal_inVert hε.le i) (Q_inVert_pos hv hε i)).2

end Exhaust
end QOU.HyperbolicVolume
