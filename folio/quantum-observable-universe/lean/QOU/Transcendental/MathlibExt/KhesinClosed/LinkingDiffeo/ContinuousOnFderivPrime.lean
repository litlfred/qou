import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingDiffeo.RayMem
import MathlibExt.CurvePieces.Times

/-!
# Gauss's linking integral under a diffeomorphism: `continuousOn_fderiv'`

One step towards `gaussInt_diffeo`; see `LinkingDiffeo.lean`.

Archimedean step: T2 continuousOn_fderiv'
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {φ : E3 → E3} {W : Set E3} {p : E3}
variable (hW : Convex ℝ W) (hWo : IsOpen W) (hφ : ContDiffOn ℝ 1 φ W) (hp : p ∈ W)

include hWo hφ in
lemma continuousOn_fderiv' : ContinuousOn (fderiv ℝ φ) W :=
  hφ.continuousOn_fderiv_of_isOpen hWo le_rfl

end

end MathlibExt.KhesinClosed
