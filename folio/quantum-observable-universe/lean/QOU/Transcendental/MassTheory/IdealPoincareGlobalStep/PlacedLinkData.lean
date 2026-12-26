/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedVertexData

/-!
# The link data of a placed ideal gluing

A placed ideal gluing `D` that satisfies its conditions gives the two inputs the cusp-link
tiling needs, in the vertex vectors `vtx (i, k) = (V i k 0, V i k 1)`:

* a nowhere-zero weight `ψ` on corners, such that each face pairing carries the vertex vector
  of a corner to a nonzero multiple `d` of the partner's, with `d² ψ(partner) = ψ(corner)`;
* for each tetrahedron `i`, the vertex vectors are nonzero multiples of the standard chimney
  vectors `g_i·(1,0)`, `g_i·(e^{it}, 1)`, `g_i·(e^{i(t+2γ)}, 1)`, `g_i·(e^{i(t+2γ+2α)}, 1)`.

All but the weight is `placed_vertex_data`.

Archimedean step: T3 placed_link_data

-- Ref: [thurston1978] Ch. 4 (the link of an ideal vertex)
-/

namespace QOU.Archimedean.IdealPoincare

open Complex QOU.Core.QuaternionPoincare QOU.Core.MobiusDivisionRing QOU.Core.IdealFaceForm
open QOU.Core.IdealTetSideForms QOU.Core.PlacedTetSides QOU.Core.IdealGluingCombinatorics
open QOU.Core.CuspLinkTriangle

namespace PlacedIdealGluing

variable {n : ℕ} (D : PlacedIdealGluing n)

/-- **The link data of a placed ideal gluing.** -/
theorem placed_link_data [NeZero n] (hC : D.Conditions) :
    (∃ ψ : Fin n × Fin 4 → ℂ, (∀ c, ψ c ≠ 0) ∧ ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧
      linSL (D.pair i k) (D.vtx (i, x)) = d • D.vtx ((D.partner i k).1, D.perm i k x) ∧
      d ^ 2 * ψ ((D.partner i k).1, D.perm i k x) = ψ (i, x)) ∧
    (∀ i, ∃ κ : Fin 4 → ℂ, (∀ k, κ k ≠ 0) ∧ ∀ k, D.vtx (i, k) =
      (![κ 0 • linSL (D.g i) (1, 0), κ 1 • linSL (D.g i) (Complex.exp (↑(D.t i) * I), 1),
        κ 2 • linSL (D.g i) (Complex.exp (↑(D.t i + 2 * D.γ i) * I), 1),
        κ 3 • linSL (D.g i) (Complex.exp (↑(D.t i + 2 * D.γ i + 2 * D.α i) * I), 1)] :
          Fin 4 → ℂ × ℂ) k) ∧
    ∀ i a b, a ≠ b → vdet (D.vtx (i, a)) (D.vtx (i, b)) ≠ 0 := by
  obtain ⟨hpv, hform, hdet⟩ := D.placed_vertex_data hC.toEdgeConditions
  obtain ⟨ψ, hψ0, hψ⟩ := hC.cusp
  refine ⟨⟨fun c => ψ c.1 c.2, fun c => hψ0 c.1 c.2, fun i k x hx => ?_⟩, hform, hdet⟩
  obtain ⟨d, hd, hlin, hV⟩ := hpv i k x hx
  exact ⟨d, hd, hlin, hψ i k x d hx hV⟩

end PlacedIdealGluing

end QOU.Archimedean.IdealPoincare
