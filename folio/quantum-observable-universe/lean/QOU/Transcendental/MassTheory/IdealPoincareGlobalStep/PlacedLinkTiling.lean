/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspLinkCuspGroup
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedLinkStar
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.TriangleCompact
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.TilingNormed

/-!
# The developed cusp link of a placed ideal gluing tiles the plane

Let `D` be a placed ideal gluing satisfying the hypotheses of Poincaré's theorem, and develop
the link of the cusp of the corner `c₀` with `g₀` putting that cusp at `∞`. Then the
developing map of the link, from the tiles glued along their faces to the plane `ℂ`, is a
bijection: the developed link triangles tile `ℂ`, and every point has a neighbourhood met
by finitely many of them.

This is `devMap_bijective_of_cocompact` with

* the local stars of `placed_link_star`;
* the cusp group (holonomies of the closed walks at `c₀`), which acts on the link plane by
  translations (`QOU.Core.CuspLinkCuspGroup.cusp_conj`; the cusp weight makes the
  multiplier `±1`), moving tiles and gluings along;
* one tile for each corner as compact representatives (`tri_isCompact`): two walks to the
  same corner differ by a closed walk;
* a connected developed space: every tile is convex, and the tile across a face shares a
  glued vertex with the tile it is crossed from, so by induction along the walks every
  tile lies in the component of the base tile.

Archimedean step: T3 placed_link_tiling

-- Ref: [thurston1978] Ch. 4 (completeness at a cusp: the developing map of the cusp link
-- is a covering of the Euclidean plane); [ratcliffe] §11.2
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop QOU.Core.PlaneTriangle
open QOU.Core.CuspLinkTiles QOU.Core.CuspLinkOrient QOU.Core.CuspLinkCuspGroup
open QOU.Core.CuspLinkAction QOU.Core.CuspWalk
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **The developed cusp link of a placed ideal gluing tiles the plane.** -/
theorem placed_link_tiling {n : ℕ} [NeZero n] (D : PlacedIdealGluing n)
    (hC : D.Conditions) {c₀ : Fin n × Fin 4} (g₀ : SL2C) {μ₀ : ℂ} (hμ₀ : μ₀ ≠ 0)
    (hg₀ : linSL g₀ (D.vtx c₀) = (μ₀, 0)) :
    Function.Bijective (devMap (linkTile (G := D.toGluing) (pair := D.pair) (c₀ := c₀) D.vtx g₀)
      (linkRel D.vtx g₀)) ∧
      ∀ z : ℂ, ∃ St : Finset (LinkIdx D.toGluing D.pair c₀), ∃ r > 0,
        Metric.ball z r ⊆ ⋃ k ∈ St, linkTile D.vtx g₀ k := by
  have hwf := hC.wellFormed
  have hpp := hC.pair_partner
  obtain ⟨⟨ψ, hψ0, hpvψ⟩, hform, hdet⟩ := D.placed_link_data hC
  have hpv : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (D.pair i k) (D.vtx (i, x)) =
      d • D.vtx ((D.partner i k).1, D.perm i k x) := fun i k x hx => by
    obtain ⟨d, hd, h1, -⟩ := hpvψ i k x hx; exact ⟨d, hd, h1⟩
  have hpv' : ∀ i k x, x ≠ k → ∃ d : ℂ, linSL (D.pair i k) (D.vtx (i, x)) =
      d • D.vtx ((D.partner i k).1, D.perm i k x) ∧
        d ^ 2 * ψ ((D.partner i k).1, D.perm i k x) = ψ (i, x) := fun i k x hx => by
    obtain ⟨d, -, h1, h2⟩ := hpvψ i k x hx; exact ⟨d, h1, h2⟩
  -- every tile is positively oriented
  have hor : ∀ k : LinkIdx D.toGluing D.pair c₀, LinkOriented D.vtx g₀ k := by
    intro k
    obtain ⟨μ, hμ0, hμ⟩ := link_cusp_inf D.vtx g₀ hpv hμ₀ hg₀ k
    obtain ⟨κ, hκ, hvk⟩ := hform k.1.1.1
    unfold LinkOriented linkVertex
    simp only [hvk] at hμ ⊢
    exact placed_link_tile_oriented (D.g _) (g₀ * k.1.2) (D.t _) (D.α _) (D.β _) (D.γ _)
      (hC.α_pos _) (hC.β_pos _) (hC.γ_pos _) (hC.angle_sum _) κ hκ k.1.1.2 μ hμ0 hμ
  -- closed triangles are convex
  have hconvex : ∀ a b c : ℂ, Convex ℝ (tri a b c) := by
    intro a b c z₁ h₁ z₂ h₂ s t hs ht hst
    obtain ⟨h11, h12, h13⟩ := h₁
    obtain ⟨h21, h22, h23⟩ := h₂
    have lin : ∀ p q : ℂ, cross (p - q) (s • z₁ + t • z₂ - q) =
        s * cross (p - q) (z₁ - q) + t * cross (p - q) (z₂ - q) := by
      intro p q
      have ht' : t = 1 - s := by linarith
      subst ht'
      simp only [cross, Complex.real_smul, Complex.add_re, Complex.add_im, Complex.sub_re,
        Complex.sub_im, Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im]
      ring
    refine ⟨?_, ?_, ?_⟩ <;> rw [lin]
    · exact add_nonneg (mul_nonneg hs h11) (mul_nonneg ht h21)
    · exact add_nonneg (mul_nonneg hs h12) (mul_nonneg ht h22)
    · exact add_nonneg (mul_nonneg hs h13) (mul_nonneg ht h23)
  set J := LinkIdx D.toGluing D.pair c₀
  letI : TopologicalSpace J := ⊥
  haveI : DiscreteTopology J := ⟨rfl⟩
  set τ := linkTile D.vtx g₀ with hτdef
  set R := linkRel D.vtx g₀ with hRdef
  have hstar := placed_link_star D hC.toEdgeConditions g₀ hμ₀ hg₀
  -- the cusp group acts on the tiles and, by translations, on the plane
  let Γ := cuspGroup hwf hpp c₀
  have hupper : ∀ t : Γ, g₀ * (t : SL2C) * g₀⁻¹ ∈ upperSL := fun t => by
    obtain ⟨ε, -, h10, -⟩ := cusp_conj D.vtx g₀ ψ hψ0 hpv' hμ₀ hg₀ t.2
    exact h10
  let φ : Γ →* upperSL :=
    { toFun := fun t => ⟨g₀ * (t : SL2C) * g₀⁻¹, hupper t⟩
      map_one' := by apply Subtype.ext; simp
      map_mul' := fun s t => by apply Subtype.ext; simp only [Subgroup.coe_mul]; group }
  letI : MulAction Γ ℂ := MulAction.compHom ℂ φ
  letI : MulAction Γ J :=
    { smul := fun t j => linkIdxSMul t.2 j
      one_smul := fun j => linkIdx_one_smul j
      mul_smul := fun s t j => linkIdx_mul_smul s.2 t.2 j }
  have hsm : ∀ (t : Γ) (z : ℂ), t • z = z + cuspShift g₀ (t : SL2C) := fun t z =>
    conj_smul_eq D.vtx g₀ ψ hψ0 hpv' hμ₀ hg₀ t.2 (hupper t) z
  have hiso : ∀ (t : Γ) (x y : ℂ), dist (t • x) (t • y) = dist x y := by
    intro t x y; rw [hsm, hsm, dist_add_right]
  have hτ : ∀ (t : Γ) j y, t • y ∈ τ (t • j) ↔ y ∈ τ j := by
    intro t j y
    rw [hsm]
    exact mem_linkTile_smul D.vtx g₀ ψ hψ0 hpv' hμ₀ hg₀ hdet t.2 j y
  have hR1 : ∀ (t : Γ) y j k, R y j k → R (t • y) (t • j) (t • k) := by
    intro t y j k h
    rw [hsm]
    exact linkRel_smul D.vtx g₀ ψ hψ0 hpv' hμ₀ hg₀ hdet t.2 h
  have hR : ∀ (t : Γ) y j k, R (t • y) (t • j) (t • k) ↔ R y j k := by
    intro t y j k
    refine ⟨fun h => ?_, hR1 t y j k⟩
    have h2 := hR1 t⁻¹ _ _ _ h
    simp only [inv_smul_smul] at h2
    exact h2
  -- one representative tile for each reachable corner
  have hrep : ∀ c : {c : Fin n × Fin 4 // ∃ h, CuspReach D.toGluing D.pair c₀ c h},
      ∃ h, CuspReach D.toGluing D.pair c₀ c.1 h := fun c => c.2
  choose rep hrep using hrep
  have hfin := Set.finite_range fun c : {c : Fin n × Fin 4 // ∃ h, CuspReach D.toGluing D.pair c₀ c h} =>
    (⟨(c.1, rep c), hrep c⟩ : J)
  have hA : ∀ a ∈ hfin.toFinset, IsCompact (τ a) := fun a _ => tri_isCompact _ _ _ (hor a)
  have hcover : ∀ j : J, ∃ t : Γ, t • j ∈ hfin.toFinset := by
    intro j
    let c : {c : Fin n × Fin 4 // ∃ h, CuspReach D.toGluing D.pair c₀ c h} := ⟨j.1.1, j.1.2, j.2⟩
    refine ⟨⟨rep c * j.1.2⁻¹, CuspReach.closed_of_two hwf hpp j.2 (hrep c)⟩, ?_⟩
    rw [Set.Finite.mem_toFinset]
    refine ⟨c, ?_⟩
    apply Subtype.ext
    change (j.1.1, rep c) = (j.1.1, rep c * j.1.2⁻¹ * j.1.2)
    rw [inv_mul_cancel_right]
  -- the base tile and a point of it
  let j₀ : J := ⟨(c₀, 1), CuspReach.base⟩
  have hP₀ := linkVertex_mem_linkTile D.vtx g₀ (hor j₀) _ (linkCorners_ne c₀.2).1
  haveI : Nonempty (Developed τ R) := ⟨Quotient.mk _ ⟨(j₀, _), hP₀⟩⟩
  -- the developed space is connected
  haveI : PreconnectedSpace (Developed τ R) := by
    letI : Setoid (TilePt τ) := devSetoid τ R
    let mk : TilePt τ → Developed τ R := Quotient.mk _
    have hmk : Continuous mk := continuous_quotient_mk'
    let S : J → Set (Developed τ R) := fun j => Set.range fun y : τ j => mk ⟨(j, y.1), y.2⟩
    have hS : ∀ j, IsPreconnected (S j) := by
      intro j
      have hc : Continuous fun y : τ j => mk ⟨(j, y.1), y.2⟩ :=
        hmk.comp (Continuous.subtype_mk (continuous_const.prodMk continuous_subtype_val) _)
      have hcj : IsPreconnected (τ j) := (hconvex _ _ _).isPreconnected
      haveI := isPreconnected_iff_preconnectedSpace.mp hcj
      exact isPreconnected_range hc
    set x₀ := mk ⟨(j₀, _), hP₀⟩
    have key : ∀ c h (hr : CuspReach D.toGluing D.pair c₀ c h),
        S ⟨(c, h), hr⟩ ⊆ connectedComponent x₀ := by
      intro c h hr
      induction hr with
      | base => exact (hS j₀).subset_connectedComponent ⟨⟨_, hP₀⟩, rfl⟩
      | @step c h k hk hr ih =>
        set j : J := ⟨(c, h), hr⟩
        show S (linkCross j k hk) ⊆ _
        obtain ⟨hxm, -, hxk, -, -⟩ := linkEdge_ne j.1.1.2 k hk.symm
        set x := (linkEdge j.1.1.2 k).1
        have hPj := linkVertex_mem_linkTile D.vtx g₀ (hor j) x hxm
        obtain ⟨d, hd, hp⟩ := hpv j.1.1.1 k x hxk
        have hPj' := linkVertex_cross D.vtx g₀ j k hk x hd hp
        have hinj : ∀ a b, D.perm j.1.1.1 k a = D.perm j.1.1.1 k b → a = b := by
          obtain ⟨-, -, -, hinv, -⟩ := hwf
          intro a b hab
          rw [← hinv j.1.1.1 k a, ← hinv j.1.1.1 k b, hab]
        have hxm' : D.perm j.1.1.1 k x ≠ (linkCross j k hk).1.1.2 := fun e => hxm (hinj _ _ e)
        have hmem' := linkVertex_mem_linkTile D.vtx g₀ (hor (linkCross j k hk)) _ hxm'
        rw [hPj'] at hmem'
        have heq : mk ⟨(linkCross j k hk, linkVertex D.vtx g₀ j x), hmem'⟩ =
            mk ⟨(j, linkVertex D.vtx g₀ j x), hPj⟩ :=
          Quotient.sound (Relation.EqvGen.rel _ _ ⟨rfl, Relation.EqvGen.symm _ _
            (Relation.EqvGen.rel _ _ ⟨hPj, hmem', k, hk, rfl⟩)⟩)
        have hin : mk ⟨(linkCross j k hk, linkVertex D.vtx g₀ j x), hmem'⟩ ∈
            connectedComponent x₀ := by
          rw [heq]; exact ih ⟨⟨_, hPj⟩, rfl⟩
        rw [connectedComponent_eq hin]
        exact (hS _).subset_connectedComponent ⟨⟨_, hmem'⟩, rfl⟩
    have hU : Set.univ ⊆ connectedComponent x₀ := by
      intro q _
      induction q using Quotient.inductionOn with
      | h a =>
        obtain ⟨⟨⟨⟨c, h⟩, hr⟩, y⟩, hy⟩ := a
        exact key c h hr ⟨⟨y, hy⟩, rfl⟩
    exact ⟨by rw [← Set.univ_subset_iff.mp hU]; exact isPreconnected_connectedComponent⟩
  have hbij := devMap_bijective_of_cocompact τ R (fun y k k' h => linkRel_symm D.vtx g₀ y k k' h)
    hstar hiso hτ hR hfin.toFinset hA hcover
  refine ⟨hbij, fun z => ?_⟩
  obtain ⟨q, hq⟩ := hbij.2 z
  induction q using Quotient.inductionOn with
  | h a =>
    obtain ⟨⟨j, y⟩, hy⟩ := a
    change y = z at hq
    subst hq
    obtain ⟨St, U, hUo, hyU, -, hcov, -⟩ := hstar j y hy
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hUo y hyU
    exact ⟨St, r, hr, hball.trans hcov⟩

end QOU.Archimedean.IdealPoincareGlobalStep
