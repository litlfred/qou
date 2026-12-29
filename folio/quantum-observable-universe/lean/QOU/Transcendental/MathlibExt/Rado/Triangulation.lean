/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Triangulation.VertexVecMemRealization

/-!
# Radó's triangulation interface, mirrored into QOU, and the branch-vertex hypothesis

The structure `FiniteTriangulation`, `edges`, `eulerChar`, `vertexPt` and `HasVertices` below
are copied word for word from `tools/lean-rado/Rado/Triangulation.lean`, the standalone Radó
package. That package proves (sorry-free) that every compact connected Riemann surface has a
`FiniteTriangulation` (`MathlibExt.Rado.nonempty_finiteTriangulation`), but it is built on
Lean v4.32.2 and QOU is on v4.24.0, so QOU cannot import it yet (owner card 2026-12-27:
build the Riemann–Hurwitz bridge in QOU, conditional on Radó). At the toolchain bump this file
is retired to fsh-guts and the import of `Rado.Triangulation` takes its place.

The one statement QOU does not yet have is carried by the class `BranchTriangulable X`: for
every finite set `B` of points of `X` there is a finite triangulation with `B` among its
vertices. It is a real proposition (false for any space that is not a compact surface), and
it is the Radó theorem together with stellar subdivision at the points of `B`. The standalone
package proves exactly this field, for every compact connected Riemann surface, as
`MathlibExt.Rado.exists_finiteTriangulation_hasVertices` (qou PR #20552, standard axioms only);
the instance waits only for the QOU toolchain bump to v4.32. No instance is given here.

No axiom, no `sorry`.

-- Ref: [leitner2026] beans qou-0nr6, qou-gu23 (T. Radó, Acta Sci. Math. Szeged 2 (1925)
-- 101–121, is not yet in the bibliography)

The earlier results, one per module, are in `Triangulation/`.

Archimedean step: T3 `edge_card`
-/

namespace MathlibExt.Rado

open Set

variable {V : Type*}

namespace FiniteTriangulation

variable {X : Type*} [TopologicalSpace X] (T : FiniteTriangulation X)

attribute [instance] FiniteTriangulation.fintypeV FiniteTriangulation.decEqV

/-- The point of `X` at a vertex. -/
noncomputable def vertexPt (v : T.V) : X := T.homeo ⟨vertexVec v, T.vertexVec_mem_realization v⟩

/-- A triangulation **has a finite set `B` among its vertices** when every point of `B` is the
image of a vertex. This is the form the Riemann–Hurwitz count needs, with `B` the branch
points. -/
def HasVertices (B : Set X) : Prop := ∀ b ∈ B, ∃ v : T.V, T.vertexPt v = b

theorem edge_card (e) (he : e ∈ T.edges) : e.card = 2 := by
  obtain ⟨t, -, he⟩ := Finset.mem_biUnion.1 he
  exact (Finset.mem_powersetCard.1 he).2

end FiniteTriangulation

/-- **Radó with prescribed vertices.** Every finite set of points of `X` lies among the
vertices of some finite triangulation of `X`. For a compact connected Riemann surface this is
Radó's theorem followed by subdivision at the given points. -/
class BranchTriangulable (X : Type*) [TopologicalSpace X] : Prop where
  exists_hasVertices : ∀ B : Set X, B.Finite → ∃ T : FiniteTriangulation X, T.HasVertices B

end MathlibExt.Rado
