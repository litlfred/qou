import QOU.Transcendental.MassTheory.KnotComplementPoincare.FigureEightConditions
import QOU.Transcendental.MassTheory.IdealGluingQuotient.GluedTetsIsHyperbolic

/-!
# The space of an ideal gluing: `figureEight_isHyperbolic`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealGluingQuotient`.

Archimedean step: T3 `figureEight_isHyperbolic`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open QOU.Archimedean.KnotComplementPoincare

/-- **The space glued by the ideal triangulation of the figure-eight knot `4₁` (two regular tetrahedra) has a complete hyperbolic structure of finite volume.** -/
theorem figureEight_isHyperbolic : QOU.HyperbolicVolume.IsHyperbolicOfFiniteVolume (GluedTets D41) :=
  gluedTets_isHyperbolic D41 D41_conditions

end QOU.Archimedean.IdealPoincareGlobalStep
