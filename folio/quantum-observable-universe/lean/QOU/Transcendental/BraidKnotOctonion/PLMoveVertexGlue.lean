/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear.EventuallyMoveConds

set_option autoImplicit false

/-!
# Moving the last vertex of a link component (issue #8902, isotopy-to-Δ bridge)

Glue between the list form of `PolygonalLink.reaches_moveLast` and the vertex-function form
`polyOf V` of `eventually_moveConds`.

## What is a THEOREM here

* `pathCarrier_ofFn` — the path through `f 0, …, f n` is the union of its `n` edges.
* `ofFn_split` — the vertex list of `polyOf V` is `b :: (s ++ [a, v])`.
* `PolygonalLink.reaches_polyOf_update` — if component `m` is `polyOf V` and the move
  conditions hold, the link reaches the component with its last vertex replaced by `w`.
* `PolygonalLink.reaches_moveAt` — the same for any vertex `k` (re-index, move, re-index back).
* `PolygonalLink.eventually_reaches_polyOf` — **moving every vertex of one component a little
  is a Δ-equivalence**: near a simple configuration whose rest is a continuous finite family of
  segments, the component at `x₀` reaches the component at `x`. The vertices are moved one at
  a time through the hybrid configurations `hybrid V x₀ k x`.

## Moved to Core

`midList`, `ofFn_path`, `ofFn_split`, `rotFn` and its lemmas, `last_eq_neg_one'`, `hybrid` and its
lemmas live in `QOU/Core/PL/VertexFunction.lean` under the same names (per-theorem strangler,
bean qou-tnz4).

Archimedean step: T3 `pathCarrier_ofFn`. The remaining 10 statement(s) of this file are one per module in the `PLMoveVertexGlue/` chain; import `QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue.EventuallyReachesPolyOf` for all of them.

-/

namespace QOU.MathlibExt.PL

open Set Fin.CommRing Topology

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

lemma pathCarrier_ofFn {n : ℕ} (f : Fin (n + 1) → E) :
    pathCarrier (List.ofFn f) = ⋃ k : Fin n, segment ℝ (f k.castSucc) (f k.succ) := by
  ext z
  simp only [mem_pathCarrier, List.length_ofFn, List.getElem_ofFn, mem_iUnion]
  constructor
  · rintro ⟨i, hi, hz⟩
    exact ⟨⟨i, by omega⟩, hz⟩
  · rintro ⟨k, hz⟩
    exact ⟨k.val, by omega, hz⟩


end QOU.MathlibExt.PL
