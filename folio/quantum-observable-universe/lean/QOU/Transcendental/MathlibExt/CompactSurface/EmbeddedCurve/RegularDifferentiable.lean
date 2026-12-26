import QOU.Transcendental.MathlibExt.CompactSurface.EmbeddedCurve.MdifferentiableAtVector

/-!
# Coordinates that separate points and tangents give a projective curve: `regular_differentiable`

One step towards `isCurve_of_embeds`; see `EmbeddedCurve.lean`.

Archimedean step: T3 regular_differentiable
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface} {n : ℕ}
variable {z : Fin (n + 1) → Mero X.X} {j : X.X → Fin (n + 1)}

theorem regular_differentiable {F : Mero X.X} {x : X.X} (h : 0 ≤ ord x F) :
    DifferentiableAt ℂ (fun w => regular F ((chartAt ℂ x).symm w)) (chartAt ℂ x x) :=
  ((regular_spec F (mk_rep F) x).2 h).differentiableAt

end CompactSurface
