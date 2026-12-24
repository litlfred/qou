/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear.EventuallyMoveConds
import BraidKnotOctonion.Topology.PL.MoveVertexAt

set_option autoImplicit false

/-!
# Moving every vertex of a link component a little (issue #8902, isotopy-to-Δ bridge)

Glue between `PolygonalLink.reaches_moveAt` and `eventually_moveConds`.

* This file: `PolygonalLink.continuous_hybrid`, the hybrid configurations `hybrid V x₀ k x`
  (vertices `i < k` moved, the rest not) are continuous in `x`.
* `PLMoveVertexGlue.EventuallyReachesPolyOf`: `PolygonalLink.eventually_reaches_polyOf`,
  **moving every vertex of one component a little is a Δ-equivalence**: near a simple configuration
  whose rest is a continuous finite family of segments, the component at `x₀` reaches the component
  at `x`. The vertices are moved one at a time through the hybrid configurations. Import this one
  for the whole chain.

## Moved out

Re-indexing of vertex functions (`midList`, `rotFn`, `hybrid`) is in
`QOU/Core/PL/VertexFunction.lean`; `pathCarrier_ofFn`, `polyOf_rotFn`, `reaches_moveAt` and their
companions are in `BraidKnotOctonion/Topology/PL/MoveVertexAt.lean`. Names are unchanged
(per-theorem strangler, bean `qou-tnz4`).

Archimedean step: T3 continuous_hybrid
-/

namespace QOU.MathlibExt.PL

variable {E : Type*} [TopologicalSpace E] {N : ℕ}

namespace PolygonalLink

variable {X : Type*} [TopologicalSpace X] {x₀ : X}

lemma continuous_hybrid {V : X → Fin (N + 3) → E} (hV : Continuous V) (k : ℕ) :
    Continuous (hybrid V x₀ k) := by
  refine continuous_pi fun i => ?_
  simp only [hybrid]
  split_ifs
  · exact (continuous_apply i).comp hV
  · exact continuous_const

end PolygonalLink

end QOU.MathlibExt.PL
