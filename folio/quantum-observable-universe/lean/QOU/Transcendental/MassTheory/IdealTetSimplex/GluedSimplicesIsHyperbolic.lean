import QOU.Transcendental.MassTheory.IdealTetSimplex.GluedTetsHomeomorph
import QOU.Transcendental.MassTheory.IdealTetSimplex.IsHyperbolicOfHomeomorph
import QOU.Transcendental.MassTheory.IdealGluingQuotient.GluedTetsIsHyperbolic

/-!
# Ideal tetrahedra as simplices: `gluedSimplices_isHyperbolic`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealTetSimplex`.

Archimedean step: T3 `gluedSimplices_isHyperbolic`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open QOU.HyperbolicVolume QOU.Core.SimplexGluing
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **The simplices of an ideal gluing, glued along their faces and without their vertices, form a complete hyperbolic
space of finite volume.** -/
theorem gluedSimplices_isHyperbolic {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.Conditions) :
    IsHyperbolicOfFiniteVolume (Glue.Space (Glue.ofGluing D.toGluing) ℝ 2) :=
  let ⟨e, _⟩ := gluedTets_homeomorph D hC
  (gluedTets_isHyperbolic D hC).of_homeomorph e.symm

end QOU.Archimedean.IdealPoincareGlobalStep
