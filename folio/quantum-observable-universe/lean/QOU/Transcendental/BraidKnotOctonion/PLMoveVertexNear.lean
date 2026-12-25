/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLMoveVertex
import QOU.Transcendental.BraidKnotOctonion.PLStability
import QOU.Core.PL.VertexFunction
import BraidKnotOctonion.Topology.PL.CornerAlgebra
import BraidKnotOctonion.Topology.PL.CornerPolygon

set_option autoImplicit false

/-!
# Moving one vertex a little (issue #8902, isotopy-to-Δ bridge, local stability)

`PLMoveVertex.reaches_moveLast` moves the last vertex `v` of a component to `w` under pointwise
conditions on two buffer points `p ∈ (v, b)`, `q ∈ (a, v)`. This chain shows those conditions hold
for every configuration near a simple one when `w` is near `v`: fix `p = v + r (b - v)`,
`q = v + r (a - v)` with a small fixed ratio `r`, and every condition becomes one of the
robust ones of `PLStability`.

* `BraidKnotOctonion.Topology.PL.CornerAlgebra` and `BraidKnotOctonion.Topology.PL.CornerPolygon` hold the algebra, over any ordered
  commutative ring: non-parallel vectors, `ratioPt`, the corner triangle, `polyOf`, what simplicity
  says at a corner, and the conditions `MoveConds` themselves (per-theorem strangler, bean
  `qou-tnz4`; same names).
* This file: `continuous_ratioPt`.
* `PLMoveVertexNear.ExistsRatio`: a small ratio `r` exists.
* `PLMoveVertexNear.EventuallyMoveConds`: `eventually_moveConds`, the conditions hold near a
  simple configuration. Import this one for the whole chain.

Archimedean step: T3 continuous_ratioPt
-/

namespace QOU.MathlibExt.PL

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {X : Type*} [TopologicalSpace X]

lemma continuous_ratioPt (r : ℝ) {f g : X → E} (hf : Continuous f) (hg : Continuous g) :
    Continuous fun x => ratioPt r (f x) (g x) := by
  simp only [ratioPt]; fun_prop

end QOU.MathlibExt.PL
set_option backward.isDefEq.respectTransparency false in
