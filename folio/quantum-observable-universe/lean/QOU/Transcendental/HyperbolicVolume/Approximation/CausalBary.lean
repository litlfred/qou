import QOU.Transcendental.HyperbolicVolume.Approximation.BfLiftBPos

set_option autoImplicit false

/-!
# Exhausting ideal tetrahedra by finite simplices: `causal_bary`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Approximation`.

Archimedean step: T3 `causal_bary`
-/

open MeasureTheory Set Complex QOU.FluidDynamics Filter Topology

namespace QOU.HyperbolicVolume

section Exhaust
variable {v : Fin 4 → Option ℂ}

/-- The barycentre `O = Σ Nᵢ` of an ideal tetrahedron. -/
noncomputable def bary (v : Fin 4 → Option ℂ) : ℝ × ℂ × ℝ := ∑ i, liftB (v i)

/-- The vertex `Nᵢ + ε O`: the point at parameter `ε` on the ray from the barycentre to the
`i`-th ideal vertex (it tends to the ideal vertex as `ε → 0`). -/
noncomputable def inVert (v : Fin 4 → Option ℂ) (ε : ℝ) (i : Fin 4) : ℝ × ℂ × ℝ :=
  liftB (v i) + ε • bary v

theorem causal_bary (v : Fin 4 → Option ℂ) : Causal (bary v) :=
  causal_sum _ (fun _ => causal_liftB _) _

end Exhaust
end QOU.HyperbolicVolume
