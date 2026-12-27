import QOU.Core.CuspLinkCoord
import QOU.Transcendental.HyperbolicVolume.Angled.RelOfDevMap
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedLinkTiling

/-!
# The developed cusp link of placed tetrahedra is a tiling

Let ideal tetrahedra be placed as in Poincaré's theorem. The developed link of a cusp has the properties of `IsTiledLink`, and
each point of the plane is in a tile and has a neighbourhood that meets only finitely many tiles.

Archimedean step: T3 placed_isTiledLink

-- Ref: [thurston1978] Ch. 4 (the developing map of a cusp link)
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.PlacedTetSides QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop
open QOU.Core.CuspLinkTiles QOU.Core.CuspLinkOrient QOU.Core.CuspLinkCuspGroup QOU.Core.CuspLinkCoord
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing QOU.Archimedean.IdealPoincareGlobalStep

/-- **The developed cusp link of placed tetrahedra is a locally finite tiling.** -/
theorem placed_isTiledLink {n : ℕ} [NeZero n] {D : PlacedIdealGluing n} (hC : D.Conditions) {c₀ : Fin n × Fin 4} {g₀ : SL2C}
    {μ₀ : ℂ} (hμ₀ : μ₀ ≠ 0) (hg₀ : linSL g₀ (D.vtx c₀) = (μ₀, 0)) :
    IsTiledLink D.toGluing D.pair c₀ D.vtx g₀ ∧ ∀ z : ℂ, ∃ U : Set ℂ, IsOpen U ∧ z ∈ U ∧
      ∃ St : Finset (LinkIdx D.toGluing D.pair c₀), (∀ y ∈ U, ∀ j, y ∈ linkTile D.vtx g₀ j → j ∈ St) ∧
        ∃ j ∈ St, z ∈ linkTile D.vtx g₀ j := by
  obtain ⟨⟨ψ, hψ0, hpvψ⟩, hform, hdet⟩ := D.placed_link_data hC
  have hpv : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (D.pair i k) (D.vtx (i, x)) =
      d • D.vtx ((D.partner i k).1, D.perm i k x) := fun i k x hx => by
    obtain ⟨d, hd, h1, -⟩ := hpvψ i k x hx; exact ⟨d, hd, h1⟩
  have hpv' : ∀ i k x, x ≠ k → ∃ d : ℂ, linSL (D.pair i k) (D.vtx (i, x)) =
      d • D.vtx ((D.partner i k).1, D.perm i k x) ∧
        d ^ 2 * ψ ((D.partner i k).1, D.perm i k x) = ψ (i, x) := fun i k x hx => by
    obtain ⟨d, -, h1, h2⟩ := hpvψ i k x hx; exact ⟨d, h1, h2⟩
  have hbij := (placed_link_tiling D hC g₀ hμ₀ hg₀).1
  have hinj : ∀ (z : ℂ) (j j' : LinkIdx D.toGluing D.pair c₀),
      z ∈ linkTile D.vtx g₀ j → z ∈ linkTile D.vtx g₀ j' → linkRel D.vtx g₀ z j j' := fun z j j' h1 h2 =>
    rel_of_devMap (R := linkRel D.vtx g₀) (fun y => Relation.EqvGen.is_equivalence _) hbij.1 h1 h2
  refine ⟨⟨hC.wellFormed, hC.pair_partner, hpv, fun k => ?_, hinj,
    fun t ht j => linkVertex_smul_add D.vtx g₀ ψ hψ0 hpv' hμ₀ hg₀ hdet ht j⟩, fun z => ?_⟩
  · obtain ⟨μ, hμ0, hμ⟩ := link_cusp_inf D.vtx g₀ hpv hμ₀ hg₀ k
    obtain ⟨κ, hκ, hvk⟩ := hform k.1.1.1
    unfold LinkOriented linkVertex
    simp only [hvk] at hμ ⊢
    exact placed_link_tile_oriented (D.g _) (g₀ * k.1.2) (D.t _) (D.α _) (D.β _) (D.γ _)
      (hC.α_pos _) (hC.β_pos _) (hC.γ_pos _) (hC.angle_sum _) κ hκ k.1.1.2 μ hμ0 hμ
  · obtain ⟨q, hq⟩ := hbij.2 z
    induction q using Quotient.inductionOn with
    | h a =>
      obtain ⟨⟨j, y⟩, hy⟩ := a
      change y = z at hq
      subst hq
      obtain ⟨St, U, hU, hyU, -, h2, -, h4, -⟩ := placed_link_star D hC.toEdgeConditions g₀ hμ₀ hg₀ j y hy
      have h5 : ∀ x ∈ U, ∀ j', x ∈ linkTile D.vtx g₀ j' → j' ∈ St := fun x hx j' hj' => by
        obtain ⟨k, hk, hxk⟩ := Set.mem_iUnion₂.1 (h2 hx)
        exact h4 k hk x hx hxk j' (hinj x k j' hxk hj')
      exact ⟨U, hU, hyU, St, h5, j, h5 y hyU j hy, hy⟩

end QOU.HyperbolicVolume.Angled
