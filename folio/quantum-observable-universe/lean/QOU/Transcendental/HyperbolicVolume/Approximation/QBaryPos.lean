import QOU.Transcendental.HyperbolicVolume.Approximation.CausalBary

set_option autoImplicit false

/-!
# Exhausting ideal tetrahedra by finite simplices: `Q_bary_pos`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Approximation`.

Archimedean step: T3 `Q_bary_pos`
-/

open MeasureTheory Set Complex QOU.FluidDynamics Filter Topology

namespace QOU.HyperbolicVolume

section Exhaust
variable {v : Fin 4 → Option ℂ}

theorem Q_bary_pos (hv : Function.Injective v) : 0 < Q (bary v) := by
  have h01 : v 0 ≠ v 1 := fun h => absurd (hv h) (by decide)
  have hb : bary v = (liftB (v 0) + liftB (v 1)) + (liftB (v 2) + liftB (v 3)) := by
    simp only [bary, Fin.sum_univ_four]; abel
  rw [hb]
  have h1 := Q_add_ge ((causal_liftB (v 0)).add (causal_liftB (v 1)))
    ((causal_liftB (v 2)).add (causal_liftB (v 3)))
  have h2 : Q (liftB (v 0) + liftB (v 1)) = 2 * Bf (liftB (v 0)) (liftB (v 1)) := by
    rw [Q_add, Q_liftB, Q_liftB]; ring
  have := Bf_liftB_pos h01
  linarith

end Exhaust
end QOU.HyperbolicVolume
