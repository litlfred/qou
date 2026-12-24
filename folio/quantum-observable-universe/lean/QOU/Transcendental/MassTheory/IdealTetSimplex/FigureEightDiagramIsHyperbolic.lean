import QOU.Transcendental.MassTheory.IdealTetSimplex.GluedSimplicesIsHyperbolic
import QOU.Transcendental.SimplexGluing.Relabel
import QOU.Transcendental.MassTheory.IdealGluingQuotient.FigureEightIsHyperbolic

/-!
# Ideal tetrahedra as simplices: `figureEightDiagram_isHyperbolic`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealTetSimplex`.

Archimedean step: T3 `figureEightDiagram_isHyperbolic`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open QOU.HyperbolicVolume QOU.Core.SimplexGluing QOU.Core.OctahedralGluing QOU.Core.OctahedralGluing.Word
open QOU.Archimedean.KnotComplementPoincare

/-- **The space collapsed from the diagram of the figure-eight knot is a complete hyperbolic space of finite volume.** Its
tetrahedra are the ones left of the octahedra at the four crossings. -/
theorem figureEightDiagram_isHyperbolic [∀ x a b, Decidable (figureEight.diagram.CrushedEdge cut x a b)] :
    IsHyperbolicOfFiniteVolume (Glue.Space figureEight.tetGlue ℝ 2) := by
  obtain ⟨e, he⟩ := figureEight_table
  obtain ⟨f, hf, hf', -⟩ := he.exists_homeomorph (R := ℝ) (c := 2)
  have h : IsHyperbolicOfFiniteVolume (Glue.Space (Glue.ofGluing QOU.Core.RileyIdealTriangulations.figGluing) ℝ 2) :=
    gluedSimplices_isHyperbolic D41 D41_conditions
  exact h.of_homeomorph (Homeomorph.mk f hf hf').symm

end QOU.Archimedean.IdealPoincareGlobalStep
