import QOU.Transcendental.BraidKnotOctonion.Topology.PL.ThinTriangle.DeltaTriangleDisjointComp
import BraidKnotOctonion.PLPolygonalLink
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Topology.MetricSpace.Thickening

/-!
# `ThinTriangle`, step 6 of 7: `Move.delta_triangle_disjoint`

Split from `QOU.Transcendental.BraidKnotOctonion.Topology.PL.ThinTriangle` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Move.delta_triangle_disjoint
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The same, phrased for a `Move.delta`: the triangle of the move misses every component of
the moved link other than the moved one. -/
theorem Move.delta_triangle_disjoint {L L' : PolygonalLink ℝ E} (e : Fin L.k ≃ Fin L'.k)
    (m : Fin L.k) (c : E)
    (hother : ∀ i, i ≠ m → L'.comp (e i) = L.comp i)
    (htri : convexHull ℝ {(L.comp m).v (Fin.last _), (L.comp m).v 0, c} ∩ L.carrier =
      segment ℝ ((L.comp m).v (Fin.last _)) ((L.comp m).v 0))
    (i : Fin L.k) (hi : i ≠ m) :
    Disjoint (convexHull ℝ {(L.comp m).v (Fin.last _), (L.comp m).v 0, c})
      (L'.comp (e i)).carrier := by
  rw [hother i hi]
  exact deltaTriangle_disjoint_comp L m c htri i hi

end QOU.MathlibExt.PL
