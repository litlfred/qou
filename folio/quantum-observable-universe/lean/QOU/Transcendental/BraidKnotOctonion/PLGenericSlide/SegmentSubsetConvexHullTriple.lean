import QOU.Transcendental.BraidKnotOctonion.PLGenericSlide
import BraidKnotOctonion.PLVertexSlide
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Analysis.Normed.Module.Basic
import QOU.Core.PL.LinkPositions

/-!
# `PLGenericSlide`, step 2 of 6: `segment_subset_convexHull_triple`

Split from `QOU.Transcendental.BraidKnotOctonion.PLGenericSlide` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 segment_subset_convexHull_triple
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
namespace Shape
variable {σ : Shape}
section Geometry
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

lemma segment_subset_convexHull_triple (p q r : E) :
    segment ℝ p q ⊆ convexHull ℝ {p, q, r} :=
  segment_subset_convexHull (by simp) (by simp)
end Geometry
end Shape
end QOU.MathlibExt.PL
