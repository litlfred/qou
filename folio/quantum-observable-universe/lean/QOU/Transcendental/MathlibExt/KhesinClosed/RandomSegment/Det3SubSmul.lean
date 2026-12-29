import QOU.Transcendental.MathlibExt.KhesinClosed.PlanarIntegrals
import QOU.Transcendental.MathlibExt.KhesinClosed.NearPair
import QOU.Transcendental.MathlibExt.KhesinClosed.Cones

/-!
# A point and a random segment: `det3_sub_smul`

One step towards `random_inv`; see `RandomSegment.lean`.

Archimedean step: T3 det3_sub_smul
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

lemma det3_sub_smul (E v w : E3) (t : ℝ) : det3 (E - t • w) v w = det3 E v w := by
  simp only [det3_expand, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring

end MathlibExt.KhesinClosed
