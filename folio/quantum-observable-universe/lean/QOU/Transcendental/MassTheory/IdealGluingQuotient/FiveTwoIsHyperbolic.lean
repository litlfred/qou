import QOU.Transcendental.MassTheory.KnotComplementPoincare.FiveTwoConditions
import QOU.Transcendental.MassTheory.IdealGluingQuotient.GluedTetsIsHyperbolic

/-!
# The space of an ideal gluing: `fiveTwo_isHyperbolic`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealGluingQuotient`.

Archimedean step: T3 `fiveTwo_isHyperbolic`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open QOU.Archimedean.KnotComplementPoincare

/-- **The space glued by the ideal triangulation of the knot `5₂` (three tetrahedra) has a complete hyperbolic structure of finite volume.** -/
theorem fiveTwo_isHyperbolic : QOU.HyperbolicVolume.IsHyperbolicOfFiniteVolume (GluedTets D52) :=
  gluedTets_isHyperbolic D52 D52_conditions

end QOU.Archimedean.IdealPoincareGlobalStep
