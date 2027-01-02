/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.CardK

/-!
# From a cell structure to a triangulation

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S5 (assembly).

A `CellStructure` on `X` is a finite set of segments (embedded arcs `π σ : [0, 1] → X` that meet
only at their ends, at most one segment between two points) and a finite set of closed cells.
Each cell is a continuous injection `Φ f` of the closed unit disc whose boundary circle, cut into
`m f ≥ 3` equal sectors, runs along segments: sector `i` is the segment `bd f i`, forwards or
backwards. Open cells are disjoint from each other and from the segments, and the closed cells
cover `X`.

`CellStructure.triangulation` cones each cell from its centre `Φ f 0` over its boundary points
`Φ f (exp (2πi i / m))`, with the fan of `MathlibExt.Rado.Fan`. Two cells meeting along a segment
give the same map on it, because on the segment both are the segment's own parametrisation; so
the fans glue (`FiniteTriangulation.ofPieces`).

No axiom, no `sorry`.

The earlier results, one per module, are in `Assembly/`.

Archimedean step: T3 `cov_K`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

variable [Nonempty X]

theorem cov_K (v : C.V) : ∃ s ∈ C.K, v ∈ s := by
  obtain ⟨f, -, hf⟩ := Finset.mem_biUnion.1 v.2
  obtain ⟨o, -, ho⟩ := Finset.mem_image.1 hf
  obtain ⟨t, ht, hot⟩ := (Fan.discTriangulation (C.three_le f)).vertex_mem o
  exact ⟨_, C.mem_K.2 ⟨f, t, ht, rfl⟩,
    Finset.mem_image.2 ⟨o, hot, Subtype.ext ho⟩⟩

/-- **Assembly.** A finite cell structure on a Hausdorff space gives a finite triangulation. -/
noncomputable def triangulation [T2Space X] : FiniteTriangulation X :=
  FiniteTriangulation.ofPieces C.K (fun _ => C.card_K) C.cov_K C.G
    (fun _ => C.continuousOn_G) C.injOn_G C.surjOn_G

end CellStructure

end MathlibExt.Rado
