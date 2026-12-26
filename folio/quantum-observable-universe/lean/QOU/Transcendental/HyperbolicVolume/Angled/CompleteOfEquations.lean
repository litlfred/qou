import QOU.Transcendental.HyperbolicVolume.Angled.Horospheres

/-!
# The completeness equations make a hyperbolic metric complete

Let the tetrahedra of a gluing be placed in `ℍ³` so that the hypotheses of Poincaré's theorem hold,
except the one at the cusps. If the shapes solve the completeness equations, there are horospheres
that the face pairings preserve, so the hypothesis at the cusps holds too.

Archimedean step: T3 conditions_of_completenessEquations

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Proposition 2.5.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Archimedean.IdealPoincare

/-- **A metric whose shapes solve the completeness equations is complete.** -/
theorem conditions_of_completenessEquations {n : ℕ} [NeZero n] (D : PlacedIdealGluing n)
    (hC : D.EdgeConditions) (hH : CompletenessEquations D.toGluing (shape D.angleOf)) :
    D.Conditions where
  toEdgeConditions := hC
  cusp := exists_horospheres D hC.wellFormed (fun i c => by
    fin_cases c
    · exact hC.α_pos i
    · exact hC.β_pos i
    · exact hC.γ_pos i) hC.angle_sum hC.vertex_spec hC.pair_vertex hH

end QOU.HyperbolicVolume.Angled
