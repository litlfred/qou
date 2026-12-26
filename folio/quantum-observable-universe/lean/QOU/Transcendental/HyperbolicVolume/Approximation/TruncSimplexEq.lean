import QOU.Transcendental.HyperbolicVolume.Approximation.GeodSimplexInlEq

set_option autoImplicit false

/-!
# Exhausting ideal tetrahedra by finite simplices: `truncSimplex_eq`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Approximation`.

Archimedean step: T3 `truncSimplex_eq`
-/

open MeasureTheory Set Complex QOU.FluidDynamics Filter Topology

namespace QOU.HyperbolicVolume

section Exhaust
variable {v : Fin 4 → Option ℂ}

theorem truncSimplex_eq (hv : Function.Injective v) {ε : ℝ} (hε : 0 < ε) :
    geodSimplex (Sum.inl ∘ truncPt hv hε) = {p | ∃ μ : Fin 4 → ℝ, (∀ i, 0 ≤ μ i) ∧
      liftH p = ∑ i, μ i • inVert v ε i} :=
  geodSimplex_inl_eq (fun i => inv_pos.2 (inVert_c_pos hv hε i))
    (fun _ => liftH_ptOf _ _ _)

end Exhaust
end QOU.HyperbolicVolume
