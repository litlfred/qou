/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.PlacedTetSides
import QOU.Core.EdgeCycleDevelop
import QOU.Core.CuspLinkTriangle
import QOU.Transcendental.MassTheory.PlacedTets.VertexData

/-!
# The vertex vectors of a placed ideal gluing

For a placed ideal gluing `D` that satisfies the edge conditions, in the vertex vectors
`vtx (i, k) = (V i k 0, V i k 1)`:

* each face pairing carries the vertex vector of a corner to a nonzero multiple of the partner's;
* for each tetrahedron `i`, the vertex vectors are nonzero multiples of the standard chimney
  vectors `g_i·(1,0)`, `g_i·(e^{it}, 1)`, `g_i·(e^{i(t+2γ)}, 1)`, `g_i·(e^{i(t+2γ+2α)}, 1)`;
* the four vertex lines of a tetrahedron are distinct.

The proof is in `vertex_data`, which needs no condition round the edges.

Archimedean step: T3 placed_vertex_data

-- Ref: [thurston1978] Ch. 4 (the link of an ideal vertex)
-/

namespace QOU.Archimedean.IdealPoincare

open Complex QOU.Core.QuaternionPoincare QOU.Core.MobiusDivisionRing QOU.Core.IdealFaceForm
open QOU.Core.IdealTetSideForms QOU.Core.PlacedTetSides QOU.Core.IdealGluingCombinatorics
open QOU.Core.CuspLinkTriangle

namespace PlacedIdealGluing

variable {n : ℕ} (D : PlacedIdealGluing n)

/-- **The vertex data of a placed ideal gluing.** -/
theorem placed_vertex_data [NeZero n] (hC : D.EdgeConditions) :
    (∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧
      linSL (D.pair i k) (D.vtx (i, x)) = d • D.vtx ((D.partner i k).1, D.perm i k x) ∧
      (D.pair i k).1.mulVec (D.V i x) =
        d • D.V (D.partner i k).1 (D.perm i k x)) ∧
    (∀ i, ∃ κ : Fin 4 → ℂ, (∀ k, κ k ≠ 0) ∧ ∀ k, D.vtx (i, k) =
      (![κ 0 • linSL (D.g i) (1, 0), κ 1 • linSL (D.g i) (Complex.exp (↑(D.t i) * I), 1),
        κ 2 • linSL (D.g i) (Complex.exp (↑(D.t i + 2 * D.γ i) * I), 1),
        κ 3 • linSL (D.g i) (Complex.exp (↑(D.t i + 2 * D.γ i + 2 * D.α i) * I), 1)] :
          Fin 4 → ℂ × ℂ) k) ∧
    ∀ i a b, a ≠ b → vdet (D.vtx (i, a)) (D.vtx (i, b)) ≠ 0 :=
  D.vertex_data hC.faces

end PlacedIdealGluing

end QOU.Archimedean.IdealPoincare
