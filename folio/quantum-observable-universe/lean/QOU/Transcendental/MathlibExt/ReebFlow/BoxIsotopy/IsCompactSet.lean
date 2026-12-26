import QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.ExistsCutoff

/-!
# BoxIsotopy, step 10 of 16: `isCompact_set`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.FlowsMono`.

Archimedean step: T3 isCompact_set
-/

open Set Topology

open scoped ContDiff Manifold

noncomputable section

namespace MathlibExt.BoxIsotopy

variable {M : ℝ}

variable {ι : Type*}

theorem isCompact_set (b : Box) : IsCompact b.set := isCompact_Icc.prod isCompact_Icc

end MathlibExt.BoxIsotopy

end
