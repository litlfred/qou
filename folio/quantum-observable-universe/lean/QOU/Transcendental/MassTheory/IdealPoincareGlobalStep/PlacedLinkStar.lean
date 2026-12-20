/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspLinkOrient
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedLinkVertexStar
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedLinkOrientation
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.CuspLinkStarInterior
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.CuspLinkStarEdge

/-!
# The developed cusp link of a placed ideal gluing is a star at each of its points

Let `D` be a placed ideal gluing satisfying the hypotheses of Poincaré's theorem, and develop
the link of the cusp of the corner `c₀` with `g₀` putting that cusp at `∞`. Every point `y`
of every tile `j` has an open neighbourhood covered by finitely many tiles that contain `y`,
any two of which that meet in the neighbourhood are glued there, and which are all glued to
`j` at `y`: the `star` hypothesis of `devMap_bijective_of_cocompact`.

Every tile is positively oriented (`placed_link_tile_oriented`). A point of a positively
oriented triangle is inside it, inside one of its sides, or one of its corners
(`mem_tri_cases`). The three cases are `cuspLink_star_interior`, `cuspLink_star_edge` (the
tile across the side is positively oriented too) and `placed_link_vertex_star`.

Archimedean step: T3 placed_link_star

-- Ref: [thurston1978] Ch. 4 (the developing map of a cusp link is a local homeomorphism)
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles
open QOU.Core.PlacedTetSides QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop
open QOU.Core.PlaneTriangle QOU.Core.CuspLinkTiles QOU.Core.CuspLinkOrient
open QOU.Core.CuspWalk QOU.Core.CuspWalkHolonomy
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **Every point of the developed cusp link of a placed ideal gluing is a star.** -/
theorem placed_link_star {n : ℕ} [NeZero n] (D : PlacedIdealGluing n)
    (hC : D.Conditions) {c₀ : Fin n × Fin 4} (g₀ : SL2C) {μ₀ : ℂ} (hμ₀ : μ₀ ≠ 0)
    (hg₀ : linSL g₀ (D.vtx c₀) = (μ₀, 0)) (j : LinkIdx D.toGluing D.pair c₀) (y : ℂ)
    (hy : y ∈ linkTile D.vtx g₀ j) :
    ∃ St : Finset (LinkIdx D.toGluing D.pair c₀), ∃ U : Set ℂ, IsOpen U ∧ y ∈ U ∧
      (∀ k ∈ St, y ∈ linkTile D.vtx g₀ k) ∧ (U ⊆ ⋃ k ∈ St, linkTile D.vtx g₀ k) ∧
      (∀ k ∈ St, ∀ k' ∈ St, ∀ z ∈ U, z ∈ linkTile D.vtx g₀ k → z ∈ linkTile D.vtx g₀ k' →
        linkRel D.vtx g₀ z k k') ∧
      (∀ k ∈ St, ∀ z ∈ U, z ∈ linkTile D.vtx g₀ k → ∀ k', linkRel D.vtx g₀ z k k' → k' ∈ St) ∧
      (∀ k ∈ St, linkRel D.vtx g₀ y j k) := by
  have hwf := hC.wellFormed
  obtain ⟨⟨ψ, hψ0, hpvψ⟩, hform, -⟩ := D.placed_link_data hC
  have hpv : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (D.pair i k) (D.vtx (i, x)) =
      d • D.vtx ((D.partner i k).1, D.perm i k x) := fun i k x hx => by
    obtain ⟨d, hd, h1, -⟩ := hpvψ i k x hx; exact ⟨d, hd, h1⟩
  have hpv' : ∀ i k x, x ≠ k → ∃ d : ℂ, linSL (D.pair i k) (D.vtx (i, x)) =
      d • D.vtx ((D.partner i k).1, D.perm i k x) ∧
        d ^ 2 * ψ ((D.partner i k).1, D.perm i k x) = ψ (i, x) := fun i k x hx => by
    obtain ⟨d, -, h1, h2⟩ := hpvψ i k x hx; exact ⟨d, h1, h2⟩
  -- every developed cusp vertex is at `∞`
  have hinf : ∀ k : LinkIdx D.toGluing D.pair c₀, ∃ μ : ℂ, μ ≠ 0 ∧
      linSL (g₀ * k.1.2) (D.vtx (k.1.1.1, k.1.1.2)) = (μ, 0) := by
    intro k
    obtain ⟨κ, hκ, hψκ⟩ := cuspReach_vertex D.vtx ψ hψ0 hpv' k.2
    have hκ0 : κ ≠ 0 := by
      rintro rfl
      rw [zero_pow two_ne_zero, zero_mul] at hψκ
      exact hψ0 _ hψκ
    refine ⟨κ * μ₀, mul_ne_zero hκ0 hμ₀, ?_⟩
    change linSL (g₀ * k.1.2) (D.vtx k.1.1) = _
    rw [linSL_mul, hκ, linSL_smul, hg₀]
    simp
  -- every tile is positively oriented
  have hor : ∀ k : LinkIdx D.toGluing D.pair c₀, LinkOriented D.vtx g₀ k := by
    intro k
    obtain ⟨μ, hμ0, hμ⟩ := hinf k
    obtain ⟨κ, hκ, hvk⟩ := hform k.1.1.1
    unfold LinkOriented linkVertex
    simp only [hvk] at hμ ⊢
    exact placed_link_tile_oriented (D.g _) (g₀ * k.1.2) (D.t _) (D.α _) (D.β _) (D.γ _)
      (hC.α_pos _) (hC.β_pos _) (hC.γ_pos _) (hC.angle_sum _) κ hκ k.1.1.2 μ hμ0 hμ
  -- the tile across a side is positively oriented from that side
  have hnb : ∀ (k : Fin 4) (hk : k ≠ j.1.1.2),
      0 < cross (linkVertex D.vtx g₀ j (linkEdge j.1.1.2 k).1 -
          linkVertex D.vtx g₀ j (linkEdge j.1.1.2 k).2)
        (linkVertex D.vtx g₀ (linkCross j k hk) (D.perm j.1.1.1 k k) -
          linkVertex D.vtx g₀ j (linkEdge j.1.1.2 k).2) := by
    intro k hk
    have hwf' := hwf
    obtain ⟨-, -, hopp, hinv, -⟩ := hwf'
    have hk' : (D.partner j.1.1.1 k).2 ≠ (linkCross j k hk).1.1.2 := by
      rw [← hopp]
      intro h
      apply hk
      have h2 := congrArg (D.perm (D.partner j.1.1.1 k).1 (D.partner j.1.1.1 k).2) h
      change D.perm _ _ (D.perm j.1.1.1 k k) = D.perm _ _ (D.perm j.1.1.1 k j.1.1.2) at h2
      rwa [hinv, hinv] at h2
    have h := linkOriented_edge D.vtx g₀ (hor (linkCross j k hk)) _ hk'
    obtain ⟨e1, e2⟩ := linkCross_edge D.vtx g₀ hwf j k hk (hpv j.1.1.1 k)
    rw [e1, e2] at h
    rw [hopp]
    exact h
  suffices H : ∃ St : Finset (LinkIdx D.toGluing D.pair c₀), ∃ r > 0,
      (∀ k ∈ St, y ∈ linkTile D.vtx g₀ k) ∧
      (Metric.ball y r ⊆ ⋃ k ∈ St, linkTile D.vtx g₀ k) ∧
      (∀ k ∈ St, ∀ k' ∈ St, ∀ z ∈ Metric.ball y r, z ∈ linkTile D.vtx g₀ k →
        z ∈ linkTile D.vtx g₀ k' → linkRel D.vtx g₀ z k k') ∧
      (∀ k ∈ St, ∀ z ∈ Metric.ball y r, z ∈ linkTile D.vtx g₀ k →
        ∀ k', linkRel D.vtx g₀ z k k' → k' ∈ St) ∧
      (∀ k ∈ St, linkRel D.vtx g₀ y j k) by
    obtain ⟨St, r, hr, h1, h2, h3, h4, h5⟩ := H
    exact ⟨St, Metric.ball y r, Metric.isOpen_ball, Metric.mem_ball_self hr, h1, h2, h3, h4, h5⟩
  have hoj := hor j
  obtain ⟨hn1, hn2, hn3⟩ := linkCorners_ne j.1.1.2
  obtain ⟨e3, e1, e2⟩ := linkEdge_corners j.1.1.2
  have hy' := hy
  unfold linkTile at hy'
  rcases mem_tri_cases hoj hy' with hI | hE | hE | hE | hv | hv | hv
  · -- inside the tile
    obtain ⟨r, hr, h⟩ := cuspLink_star_interior D.vtx g₀ hwf hC.pair_partner hpv j hI
    exact ⟨{j}, r, hr, h⟩
  · -- inside the side opposite the third corner
    refine cuspLink_star_edge D.vtx g₀ hwf hC.pair_partner hpv j _ hn3
      (linkOriented_edge D.vtx g₀ hoj _ hn3) (hnb _ hn3) ?_ ?_ ?_ <;> rw [e3]
    exacts [hE.1, hE.2.1, hE.2.2]
  · -- inside the side opposite the first corner
    refine cuspLink_star_edge D.vtx g₀ hwf hC.pair_partner hpv j _ hn1
      (linkOriented_edge D.vtx g₀ hoj _ hn1) (hnb _ hn1) ?_ ?_ ?_ <;> rw [e1]
    exacts [hE.1, hE.2.1, hE.2.2]
  · -- inside the side opposite the second corner
    refine cuspLink_star_edge D.vtx g₀ hwf hC.pair_partner hpv j _ hn2
      (linkOriented_edge D.vtx g₀ hoj _ hn2) (hnb _ hn2) ?_ ?_ ?_ <;> rw [e2]
    exacts [hE.1, hE.2.1, hE.2.2]
  · subst hv; exact placed_link_vertex_star D hC g₀ hμ₀ hg₀ j _ hn1
  · subst hv; exact placed_link_vertex_star D hC g₀ hμ₀ hg₀ j _ hn2
  · subst hv; exact placed_link_vertex_star D hC g₀ hμ₀ hg₀ j _ hn3

end QOU.Archimedean.IdealPoincareGlobalStep
