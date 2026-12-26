import QOU.Transcendental.MassTheory.KnotComplementPoincare.BorromeanConditions
import QOU.Transcendental.MassTheory.IdealGluingQuotient.GluedTetsIsHyperbolic

/-!
# The space of an ideal gluing: `borromean_isHyperbolic`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealGluingQuotient`.

Archimedean step: T3 `borromean_isHyperbolic`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open QOU.Archimedean.KnotComplementPoincare

/-- **The space glued by the ideal triangulation of the Borromean rings has a complete hyperbolic structure of finite volume.** -/
theorem borromean_isHyperbolic : QOU.HyperbolicVolume.IsHyperbolicOfFiniteVolume (GluedTets DBor) :=
  gluedTets_isHyperbolic DBor DBor_conditions

end QOU.Archimedean.IdealPoincareGlobalStep
