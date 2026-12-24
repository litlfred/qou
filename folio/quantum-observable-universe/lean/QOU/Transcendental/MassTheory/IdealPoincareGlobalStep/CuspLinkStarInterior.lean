/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspLinkTiles
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.TriangleInteriorStar

/-!
# The local star of the developed cusp link at an inner point of a tile

At a point `x` strictly inside a tile `j` of the developed cusp link
(`QOU.Core.CuspLinkTiles.linkTileInt`), the star that the covering theorem
(`devMap_isLocalHomeomorph_isSeparatedMap`) asks for is the tile itself: a disc round `x`
lies inside the open tile (`tri_interior_star`), and at every point of it the tile is glued
to itself alone (`QOU.Core.CuspLinkTiles.linkStep_isolated_of_mem_int`).

Archimedean step: T3 cuspLink_star_interior

-- Ref: [ratcliffe] §11.2 (local finiteness at an interior point)
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open QOU.Core.IdealGluingCombinatorics QOU.Core.PlacedTetSides QOU.Core.QuaternionPoincare
open QOU.Core.PlaneTriangle QOU.Core.CuspLinkTiles

/-- **The star at an inner point of a tile** is that tile, on a disc. -/
theorem cuspLink_star_interior {n : ℕ} {G : Gluing n} {pair : Fin n → Fin 4 → SL2C}
    {c₀ : Fin n × Fin 4} (W : Fin n × Fin 4 → ℂ × ℂ) (g₀ : SL2C) (hwf : G.WellFormed)
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    (hpv : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (pair i k) (W (i, x)) =
      d • W ((G.partner i k).1, G.perm i k x))
    (j : LinkIdx G pair c₀) {x : ℂ} (hx : x ∈ linkTileInt W g₀ j) :
    ∃ r > 0, (∀ k ∈ ({j} : Finset (LinkIdx G pair c₀)), x ∈ linkTile W g₀ k) ∧
      (Metric.ball x r ⊆ ⋃ k ∈ ({j} : Finset (LinkIdx G pair c₀)), linkTile W g₀ k) ∧
      (∀ k ∈ ({j} : Finset (LinkIdx G pair c₀)), ∀ k' ∈ ({j} : Finset (LinkIdx G pair c₀)),
        ∀ y ∈ Metric.ball x r, y ∈ linkTile W g₀ k → y ∈ linkTile W g₀ k' →
          linkRel W g₀ y k k') ∧
      (∀ k ∈ ({j} : Finset (LinkIdx G pair c₀)), ∀ y ∈ Metric.ball x r, y ∈ linkTile W g₀ k →
        ∀ k', linkRel W g₀ y k k' → k' ∈ ({j} : Finset (LinkIdx G pair c₀))) ∧
      (∀ k ∈ ({j} : Finset (LinkIdx G pair c₀)), linkRel W g₀ x j k) := by
  obtain ⟨r, hr, hball⟩ := tri_interior_star hx.1 hx.2.1 hx.2.2
  have hint : ∀ y ∈ Metric.ball x r, y ∈ linkTileInt W g₀ j := fun y hy => hball y hy
  refine ⟨r, hr, ?_, ?_, ?_, ?_, ?_⟩
  · intro k hk
    rw [Finset.mem_singleton.mp hk]
    exact triInt_subset _ _ _ hx
  · intro y hy
    simp only [Finset.mem_singleton, Set.iUnion_iUnion_eq_left]
    exact triInt_subset _ _ _ (hint y hy)
  · intro k hk k' hk' y _ _ _
    rw [Finset.mem_singleton.mp hk, Finset.mem_singleton.mp hk']
    exact Relation.EqvGen.refl _
  · intro k hk y hy _ k' hk'
    rw [Finset.mem_singleton.mp hk] at hk'
    rw [Finset.mem_singleton]
    exact linkRel_eq_of_isolated W g₀ y j
      (linkStep_isolated_of_mem_int W g₀ hwf hpp hpv j (hint y hy)) hk'
  · intro k hk
    rw [Finset.mem_singleton.mp hk]
    exact Relation.EqvGen.refl _

end QOU.Archimedean.IdealPoincareGlobalStep
