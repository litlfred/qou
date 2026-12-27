import QOU.Transcendental.MathlibExt.CompactSurface.EmbeddedCurve.RegularDifferentiable

/-!
# Coordinates that separate points and tangents give a projective curve: `lift_mdifferentiableAt`

One step towards `isCurve_of_embeds`; see `EmbeddedCurve.lean`.

Archimedean step: T3 lift_mdifferentiableAt
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface} {n : ℕ}
variable {z : Fin (n + 1) → Mero X.X} {j : X.X → Fin (n + 1)}

theorem lift_mdifferentiableAt {x₀ x : X.X} (h : ∀ i, 0 ≤ ord x (z i / z (j x₀))) :
    MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ, Fin (n + 1) → ℂ) (lift z j x₀) x :=
  mdifferentiableAt_vector fun i => regular_differentiable (h i)

end CompactSurface
