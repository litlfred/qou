import QOU.Transcendental.BraidKnotOctonion.PLDeltaEquiv
import QOU.Transcendental.BraidKnotOctonion.PLPerturb
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected
import BraidKnotOctonion.PLSubdivide

/-!
# `PLDeltaEquiv`, step 2 of 10: `right_notMem_segment_of_mem_openSegment`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaEquiv` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 right_notMem_segment_of_mem_openSegment
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Filter Topology

section AffineOpenSegment

variable {E : Type*} [AddCommGroup E] [Module ℝ E]


/-- If `c` lies in the open segment `(a, b)` with `a ≠ b`, then `b` does not lie in `[a, c]`. -/
theorem right_notMem_segment_of_mem_openSegment {a b c : E} (hab : a ≠ b)
    (hc : c ∈ openSegment ℝ a b) : b ∉ segment ℝ a c := by
  have hc' : c ∈ openSegment ℝ b a := by rwa [openSegment_symm] at hc
  exact left_notMem_segment_of_mem_openSegment hab.symm hc'

end AffineOpenSegment

section Normed

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace PolygonalLink


end PolygonalLink
end Normed
end QOU.MathlibExt.PL
