import QOU.Core.IdealGluingCombinatorics
import Mathlib.Analysis.Convex.StdSimplex

/-!
# Glued ideal tetrahedra as topological spaces: definitions

Definitions; the overview is in `QOU.Transcendental.HyperbolicVolume.TopologicalGluing`.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TopologicalGluing

open QOU.Core.IdealGluingCombinatorics

/-- **The ideal tetrahedron** as a topological space: a simplex without its four vertices, in barycentric coordinates. -/
abbrev IdealSimplex := {x : Fin 4 → ℝ // x ∈ stdSimplex ℝ (Fin 4) ∧ ∀ k, x k ≠ 1}

variable {n : ℕ} (G : Gluing n)

/-- A point of the face `k` of the tetrahedron `i`, opposite the vertex `k`, is glued to the point of the partner face with
the same barycentric coordinates at the corresponding vertices. -/
def FaceGlue (k : Fin 4) (a b : Fin n × IdealSimplex) : Prop :=
  a.2.1 k = 0 ∧ b.1 = (G.partner a.1 k).1 ∧ ∀ m, b.2.1 (G.perm a.1 k m) = a.2.1 m

/-- **The space glued from `n` ideal tetrahedra** along the face pairings of `G`, with the quotient topology. Only the
combinatorial data enter: no shapes, no metric. -/
abbrev GluedSimplices := Quot fun a b : Fin n × IdealSimplex => ∃ k, FaceGlue G k a b

end QOU.HyperbolicVolume.TopologicalGluing
