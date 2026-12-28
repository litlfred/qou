import QOU.Transcendental.MathlibExt.KhesinClosed.Families

/-!
# Cones over spread points: `nrm_add_le`

One step towards `fam_cone`; see `Cones.lean`.

Archimedean step: T2 nrm_add_le
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

lemma nrm_add_le (x y : R3) : nrm (x + y) ≤ nrm x + nrm y := by
  unfold nrm; rw [WithLp.toLp_add]; exact norm_add_le _ _

end

end MathlibExt.KhesinClosed
