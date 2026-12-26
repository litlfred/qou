import QOU.Transcendental.HyperbolicVolume.Lorentz.CausalLift

set_option autoImplicit false

/-!
# The Lorentz model and geodesic simplices: `geodSimplex_inr`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Lorentz`.

Archimedean step: T3 `geodSimplex_inr`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof

namespace QOU.HyperbolicVolume

/-- **The geodesic simplex** with vertices `P₀, …, P₃` in `H³ ∪ ∂H³`: the points whose vector
is a nonnegative combination of the vertices' vectors (the hyperbolic convex hull). The
straight simplex of the straightening map is the case where all four vertices are in `H³`. -/
def geodSimplex (P : Fin 4 → H3 ⊕ Option ℂ) : Set H3 :=
  {p | ∃ μ : Fin 4 → ℝ, (∀ i, 0 ≤ μ i) ∧ liftH p = ∑ i, μ i • lift (P i)}

theorem geodSimplex_inr (v : Fin 4 → Option ℂ) : geodSimplex (Sum.inr ∘ v) = idealTet v := rfl

end QOU.HyperbolicVolume
