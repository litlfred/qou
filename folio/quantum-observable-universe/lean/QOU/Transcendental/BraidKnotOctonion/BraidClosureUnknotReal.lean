-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.StrandPolygon
import QOU.Transcendental.BraidKnotOctonion.UnknotReal.RectDeltaEquivUnknot

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Euclidean-`ℝ³` unknottedness of a fixed braid strand (`BraidClosureUnknotReal`)

The component of a geometric braid closure through a strand that returns to its own place is an
unknot: `closureComp_deltaEquiv_unknot` and `closureLink_comp_deltaEquiv_unknot` in `ℝ³`.

* The polygon of the strand, its simplicity and its flat form are finite geometry and live in
  `BraidKnotOctonion.Topology.PL.StrandPolygon` (same names; per-theorem strangler, bean
  `qou-tnz4`).
* This file: `mem_segment_of_x`, a point between two others on a line parallel to the `x`-axis.
* `BraidClosureUnknotReal.StrandPolyDeltaEquivUnknot`: straighten the box part along a path of
  simple polygons, then drop the straight chain.
* `BraidClosureUnknotReal.ClosureCompDeltaEquivUnknot` and
  `BraidClosureUnknotReal.ClosureLinkCompDeltaEquivUnknot`: the closure component. Import the last
  one for the whole chain.
-/

namespace QOU.MathlibExt.PL
namespace GeomBraid

lemma mem_segment_of_x {p q r : R3} (h1 : p 1 = q 1) (h1' : r 1 = q 1) (h2 : p 2 = q 2)
    (h2' : r 2 = q 2) (hpq : p 0 ≤ q 0) (hqr : q 0 ≤ r 0) (hpr : p 0 < r 0) :
    q ∈ segment ℝ p r :=
  mem_segment_of_xK h1 h1' h2 h2' hpq hqr hpr

end GeomBraid
end QOU.MathlibExt.PL
