import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingDiffeo.ZoomMul

/-!
# Gauss's linking integral under a diffeomorphism: `zoom_zero`

One step towards `gaussInt_diffeo`; see `LinkingDiffeo.lean`.

Archimedean step: T2 zoom_zero
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {φ : E3 → E3} {W : Set E3} {p : E3}
variable (hW : Convex ℝ W) (hWo : IsOpen W) (hφ : ContDiffOn ℝ 1 φ W) (hp : p ∈ W)
include hW hWo hφ hp

omit hW hWo hφ hp in
lemma zoom_zero (x : E3) : zoom φ p 0 x = fderiv ℝ φ p (x - p) := by
  simp [zoom]

end

end MathlibExt.KhesinClosed
