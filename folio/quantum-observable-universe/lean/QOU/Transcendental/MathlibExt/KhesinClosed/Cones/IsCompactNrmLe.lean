import QOU.Transcendental.MathlibExt.KhesinClosed.Cones.NrmAddLe

/-!
# Cones over spread points: `isCompact_nrm_le`

One step towards `fam_cone`; see `Cones.lean`.

Archimedean step: T2 isCompact_nrm_le
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

lemma isCompact_nrm_le (R : ℝ) : IsCompact {z : R3 | nrm z ≤ R} := by
  refine Metric.isCompact_of_isClosed_isBounded
    (isClosed_le continuous_nrm continuous_const) ?_
  exact (Metric.isBounded_closedBall (x := (0 : R3)) (r := R)).subset fun z hz =>
    mem_closedBall_zero_iff.2 ((norm_le_nrm z).trans hz)

end

end MathlibExt.KhesinClosed
