/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.ChimneyStar
import QOU.Core.CuspLinkCuspGroup
import QOU.Core.CuspBottomStep
import QOU.Core.CuspFrame
import QOU.Core.DevelopedTets
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedBottomFace
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedVerticalFace
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedLinkStar
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedLinkOrientation
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PoincareExtContinuous

/-!
# Local stars of the developed tetrahedra in `ℍ³`

Let `D` be a placed ideal gluing satisfying the hypotheses of Poincaré's theorem. Develop its
tetrahedra from tetrahedron `0` along face crossings (`QOU.Core.DevelopedTets`): the tile
`(i, h)` is the closed tetrahedron `h g_i · T_i`, where `T_i` is cut out by the face forms
`D.stdForms i` of the placed chimney. Then every point `y` of every tile has a **local star**:
finitely many tiles through `y`, over an open neighbourhood `U` of `y`, that cover `U`, are
glued (by face crossings through tiles containing the point) at every point of `U` they share,
contain every tile glued to one of them at a point of `U`, and are all glued to the given
tile at `y`. This is the hypothesis of
`QOU.Archimedean.IdealPoincareGlobalStep.devMap_isLocalHomeomorph_isSeparatedMap` for `ℍ³`.

The star is read off a star of a cusp link, so the face and edge cases need no separate
treatment:

* a positively oriented triangle has no point on all three of its sides
  (`QOU.Core.CuspFrame.exists_edge_pos`), so with a vertex of the tile at `∞` one of the three
  faces through it is strictly positive at `y`; its opposite vertex `m` is the cusp used;
* put `m` at `∞` by `G₀` (`QOU.Core.CuspFrame.exists_linSL_inf`). The tiles round that cusp
  are chimneys over the developed link tiles (`placed_vertical_face`, `placed_bottom_face`,
  `QOU.Core.CuspChimney.chimney_iff`), each cut off below by a hemisphere through its link
  vertices;
* `y` is strictly above the bottom face of its own tile, hence of every link tile glued to it
  at the shadow of `y` (`QOU.Core.CuspBottomStep.bottom_pos_of_linkRel`);
* a star of the link at that shadow (`placed_link_star`) gives the star in `ℍ³`
  (`QOU.Core.ChimneyStar.chimney_star`): no crossing through a bottom face happens near `y`
  (`QOU.Core.DevelopedTets.not_mem_tetCross`, from the face step P1);
* moving back by `G₀⁻¹` (`continuousOn_poincareExt`, `mem_tetTile_poincareExt`,
  `tetRel_poincareExt`) gives the star at `y`.

Archimedean step: T3 placed_tet_star

-- Ref: [ratcliffe] §11.2 (the developed polyhedra are locally finite and glue to a
-- manifold); [thurston1978] Ch. 4 (near a cusp, the developed tetrahedra are chimneys over
-- the developed cusp link)
-/

namespace QOU.Archimedean.IdealPoincare.PlacedIdealGluing

open Complex QOU.Core.IdealTetHermitianFaces

variable {n : ℕ} (D : PlacedIdealGluing n)

/-- The face forms of tetrahedron `i` in its standard position: the placed chimney with
vertices `∞, e^{it}, e^{i(t+2γ)}, e^{i(t+2γ+2α)}`. -/
noncomputable def stdForms (i : Fin n) : Fin 4 → QOU.Core.GeodesicHermitianForm.HermForm ℝ :=
  tetForms ((Complex.exp (D.t i * Complex.I)).re, (Complex.exp (D.t i * Complex.I)).im)
    ((Complex.exp ((D.t i + 2 * D.γ i : ℝ) * Complex.I)).re,
      (Complex.exp ((D.t i + 2 * D.γ i : ℝ) * Complex.I)).im)
    ((Complex.exp ((D.t i + 2 * D.γ i + 2 * D.α i : ℝ) * Complex.I)).re,
      (Complex.exp ((D.t i + 2 * D.γ i + 2 * D.α i : ℝ) * Complex.I)).im)

end QOU.Archimedean.IdealPoincare.PlacedIdealGluing

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.EdgeCycleDevelop QOU.Core.PlaneTriangle
open QOU.Core.CuspLinkTiles QOU.Core.CuspLinkOrient QOU.Core.CuspLinkCuspGroup QOU.Core.CuspWalk
open QOU.Core.CuspLinkShadow QOU.Core.CuspLinkTriangle QOU.Core.DevelopedTets QOU.Core.ChimneyStar
open QOU.Core.CuspChimney QOU.Core.CuspBottomStep QOU.Core.CuspFrame QOU.Core.IdealTetSideForms
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing
open QOU.Archimedean.IdealPoincareFaceStep

/-- **Every point of a developed tetrahedron has a local star in `ℍ³`.** -/
theorem placed_tet_star {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.Conditions)
    (j : TetIdx D.toGluing D.pair 0) (y : Fin 3 → ℝ) (hy : y ∈ tetTile D.stdForms D.g 1 j) :
    ∃ St : Finset (TetIdx D.toGluing D.pair 0), ∃ U : Set (Fin 3 → ℝ), IsOpen U ∧ y ∈ U ∧
      (∀ k ∈ St, y ∈ tetTile D.stdForms D.g 1 k) ∧
      (U ⊆ ⋃ k ∈ St, tetTile D.stdForms D.g 1 k) ∧
      (∀ k ∈ St, ∀ k' ∈ St, ∀ z ∈ U, z ∈ tetTile D.stdForms D.g 1 k →
        z ∈ tetTile D.stdForms D.g 1 k' → tetRel D.stdForms D.g 1 z k k') ∧
      (∀ k ∈ St, ∀ z ∈ U, z ∈ tetTile D.stdForms D.g 1 k → ∀ k',
        tetRel D.stdForms D.g 1 z k k' → k' ∈ St) ∧
      (∀ k ∈ St, tetRel D.stdForms D.g 1 y j k) := by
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
  have hβ : ∀ i k, Horiz (D.stdForms i k).β := fun i k => horiz_tetForms_β _ _ _ k
  have hfs : FaceStep D.toGluing D.pair D.stdForms D.g := fun i k p hp =>
    faceStep_of_conditions D hC i k hp
  -- every vertex vector is nonzero
  have hv0 : ∀ i m, D.vtx (i, m) ≠ 0 := by
    intro i m h0
    obtain ⟨m', hm'⟩ : ∃ m', m' ≠ m := ⟨m + 1, by simp⟩
    apply hdet i m m' hm'.symm
    rw [h0]; simp [vdet]
  -- **the chimney picture** of a developed tetrahedron with its vertex `m` at `∞`
  have frame : ∀ (i : Fin n) (H : SL2C) (m : Fin 4) (μ : ℂ), μ ≠ 0 →
      linSL H (D.vtx (i, m)) = (μ, 0) →
      0 < cross (shadow (linSL H (D.vtx (i, (linkCorners m).2.1))) -
          shadow (linSL H (D.vtx (i, (linkCorners m).1))))
        (shadow (linSL H (D.vtx (i, (linkCorners m).2.2))) -
          shadow (linSL H (D.vtx (i, (linkCorners m).1)))) ∧
      ∀ p : Fin 3 → ℝ,
        ((∀ k, k ≠ m → 0 ≤ (pullSL (D.stdForms i k) (H * D.g i)⁻¹).eval (emb p)) ↔
          (⟨p 0, p 1⟩ : ℂ) ∈ tri (shadow (linSL H (D.vtx (i, (linkCorners m).1))))
            (shadow (linSL H (D.vtx (i, (linkCorners m).2.1))))
            (shadow (linSL H (D.vtx (i, (linkCorners m).2.2))))) ∧
        ((∀ k, k ≠ m → 0 < (pullSL (D.stdForms i k) (H * D.g i)⁻¹).eval (emb p)) ↔
          (⟨p 0, p 1⟩ : ℂ) ∈ triInt (shadow (linSL H (D.vtx (i, (linkCorners m).1))))
            (shadow (linSL H (D.vtx (i, (linkCorners m).2.1))))
            (shadow (linSL H (D.vtx (i, (linkCorners m).2.2))))) := by
    intro i H m μ hμ hm
    have hor : 0 < cross (shadow (linSL H (D.vtx (i, (linkCorners m).2.1))) -
          shadow (linSL H (D.vtx (i, (linkCorners m).1))))
        (shadow (linSL H (D.vtx (i, (linkCorners m).2.2))) -
          shadow (linSL H (D.vtx (i, (linkCorners m).1)))) := by
      obtain ⟨κ, hκ, hvk⟩ := hform i
      simp only [hvk] at hm ⊢
      exact placed_link_tile_oriented (D.g _) H (D.t _) (D.α _) (D.β _) (D.γ _)
        (hC.α_pos _) (hC.β_pos _) (hC.γ_pos _) (hC.angle_sum _) κ hκ m μ hμ hm
    refine ⟨hor, fun p => chimney_iff (fun k => pullSL (D.stdForms i k) (H * D.g i)⁻¹)
      (fun x => shadow (linSL H (D.vtx (i, x)))) m hor (fun k hk => ?_) p⟩
    exact placed_vertical_face D hC i H (Ne.symm hk) hμ hm
  have hlin0 : ∀ (H : SL2C) i m, linSL H (D.vtx (i, m)) ≠ 0 := by
    intro H i m h0
    obtain ⟨m', hm'⟩ : ∃ m', m' ≠ m := ⟨m + 1, by simp⟩
    apply hdet i m m' hm'.symm
    rw [← vdet_linSL H, h0]; simp [vdet]
  obtain ⟨⟨i, h⟩, hr⟩ := j
  have hyu : y ∈ upperHalf := hy.1
  -- **a face strictly positive at `y`**: look at the tile with its vertex `0` at `∞`
  obtain ⟨m', hm'pos⟩ : ∃ m' : Fin 4,
      0 < (pullSL (D.stdForms i m') (1 * h * D.g i)⁻¹).eval (emb y) := by
    obtain ⟨G₁, μ₁, hμ₁, hG₁⟩ := exists_linSL_inf (hlin0 h i 0)
    have hH₁ : linSL (G₁ * h) (D.vtx (i, 0)) = (μ₁, 0) := by rw [linSL_mul, hG₁]
    obtain ⟨hor₁, -⟩ := frame i (G₁ * h) 0 μ₁ hμ₁ hH₁
    set y₁ := poincareExt (G₁ : SL2C) y with hy₁
    obtain ⟨k, hk, hkpos⟩ := exists_edge_pos (fun x => shadow (linSL (G₁ * h) (D.vtx (i, x)))) 0
      hor₁ ⟨y₁ 0, y₁ 1⟩
    obtain ⟨c, N, hc, hN, hev⟩ := placed_vertical_face D hC i (G₁ * h) (Ne.symm hk) hμ₁ hH₁
    have hek := edge_cross_pos (fun x => shadow (linSL (G₁ * h) (D.vtx (i, x)))) 0 hor₁ k hk
    have h1 : 0 < c * (pullSL (D.stdForms i k) (G₁ * h * D.g i)⁻¹).eval (emb y₁) := by
      change 0 < c * (pullSL (tetForms _ _ _ k) (G₁ * h * D.g i)⁻¹).eval (emb y₁)
      rw [hev y₁, ← mul_assoc]
      exact mul_pos (mul_pos hN hek) hkpos
    have h2 : 0 < (pullSL (D.stdForms i k) (G₁ * h * D.g i)⁻¹).eval (emb y₁) :=
      pos_of_mul_pos_right h1 hc.le
    refine ⟨k, ?_⟩
    rw [mul_assoc] at h2
    have h3 := ((sign_pullSL_mul _ (hβ i k) G₁ (h * D.g i)
      (poincareExt_mapsTo G₁.2 hyu)).1.1 h2)
    rw [poincareExt_inv_apply G₁ hyu] at h3
    rwa [one_mul]
  -- **put the vertex `m'` at `∞`**
  obtain ⟨G₀, μ₀, hμ₀, hG₀⟩ := exists_linSL_inf (hlin0 h i m')
  set g₀ : SL2C := G₀ * h with hg₀def
  have hg₀ : linSL g₀ (D.vtx (i, m')) = (μ₀, 0) := by rw [hg₀def, linSL_mul, hG₀]
  set c₀ : Fin n × Fin 4 := (i, m') with hc₀
  have hr' : Reach D.toGluing D.pair 0 c₀.1 h := hr
  set ι : LinkIdx D.toGluing D.pair c₀ → TetIdx D.toGluing D.pair 0 := cuspTet hr' with hι
  have hinf : ∀ k : LinkIdx D.toGluing D.pair c₀, ∃ μ : ℂ, μ ≠ 0 ∧
      linSL (g₀ * k.1.2) (D.vtx (k.1.1.1, k.1.1.2)) = (μ, 0) :=
    fun k => link_cusp_inf D.vtx g₀ ψ hψ0 hpv' hμ₀ hg₀ k
  have hframe : ∀ k : LinkIdx D.toGluing D.pair c₀,
      G₀ * (ι k).1.2 * D.g (ι k).1.1 = g₀ * k.1.2 * D.g k.1.1.1 := by
    intro k; simp [hι, cuspTet, hg₀def, mul_assoc]
  have hor : ∀ k : LinkIdx D.toGluing D.pair c₀, LinkOriented D.vtx g₀ k := by
    intro k
    obtain ⟨μ, hμ, hμk⟩ := hinf k
    exact (frame _ _ _ μ hμ hμk).1
  -- the bottom faces
  set B : LinkIdx D.toGluing D.pair c₀ → HermForm ℝ :=
    fun k => pullSL (D.stdForms k.1.1.1 k.1.1.2) (g₀ * k.1.2 * D.g k.1.1.1)⁻¹ with hB
  have hbot : ∀ k, Horiz (B k).β ∧ 0 < (B k).A ∧
      ∀ a, a ≠ k.1.1.2 → qb (B k) (linkVertex D.vtx g₀ k a, 1) = 0 := by
    intro k
    obtain ⟨μ, hμ, hμk⟩ := hinf k
    exact placed_bottom_face D hC k.1.1.1 (g₀ * k.1.2) hμk (B k) rfl
  -- **the chimney picture** of the tiles round the cusp
  have chim : ∀ k p, p ∈ upperHalf →
      (p ∈ tetTile D.stdForms D.g G₀ (ι k) ↔
        (⟨p 0, p 1⟩ : ℂ) ∈ linkTile D.vtx g₀ k ∧ 0 ≤ (B k).eval (emb p)) := by
    intro k p hp
    obtain ⟨μ, hμ, hμk⟩ := hinf k
    have hc := ((frame _ _ _ μ hμ hμk).2 p).1
    simp only [tetTile, Set.mem_setOf_eq, hframe k]
    constructor
    · rintro ⟨-, hall⟩
      exact ⟨hc.1 fun f _ => hall f, hall _⟩
    · rintro ⟨hz, hb⟩
      refine ⟨hp, fun f => ?_⟩
      by_cases hf : f = k.1.1.2
      · subst hf; exact hb
      · exact hc.2 hz f hf
  -- the tile itself, seen from the cusp
  set base : LinkIdx D.toGluing D.pair c₀ := ⟨(c₀, 1), CuspReach.base⟩ with hbase_def
  have hbase : ι base = ⟨(i, h), hr⟩ := by apply Subtype.ext; simp [hι, hbase_def, cuspTet, hc₀]
  have memT : ∀ (t : TetIdx D.toGluing D.pair 0) p, p ∈ upperHalf → (p ∈ tetTile D.stdForms D.g 1 t ↔
      poincareExt (G₀ : SL2C) p ∈ tetTile D.stdForms D.g G₀ t) := by
    intro t p hp; rw [mem_tetTile_poincareExt hβ G₀ 1 t hp, mul_one]
  have relT : ∀ p, p ∈ upperHalf → ∀ t t' : TetIdx D.toGluing D.pair 0, tetRel D.stdForms D.g 1 p t t' ↔
      Relation.EqvGen (tetStep D.stdForms D.g G₀ (poincareExt (G₀ : SL2C) p)) t t' := by
    intro p hp t t'; rw [tetRel_poincareExt hβ G₀ 1 hp, mul_one]; rfl
  set y' := poincareExt (G₀ : SL2C) y with hy'def
  have hy'u : y' ∈ upperHalf := poincareExt_mapsTo G₀.2 hyu
  have hy' : y' ∈ tetTile D.stdForms D.g G₀ (ι base) := by
    rw [hbase]; exact (memT _ y hyu).1 hy
  have hz := ((chim base y' hy'u).1 hy').1
  have hbase_pos : 0 < (B base).eval (emb y') := by
    have e : g₀ * base.1.2 * D.g base.1.1.1 = G₀ * (h * D.g i) := by
      simp [hbase_def, hg₀def, mul_assoc, hc₀]
    change 0 < (pullSL (D.stdForms i m') (g₀ * base.1.2 * D.g base.1.1.1)⁻¹).eval (emb y')
    rw [e, (sign_pullSL_mul _ (hβ i m') G₀ (h * D.g i) hy'u).1, hy'def,
      poincareExt_inv_apply G₀ hyu, ← one_mul h]
    exact hm'pos
  -- **a star of the link at the shadow of `y'`**
  obtain ⟨St, UL, hULo, hzU, -, hcovL, hglueL, hclL, hjoinL⟩ :=
    placed_link_star D hC g₀ hμ₀ hg₀ base _ hz
  have hBpos : ∀ k ∈ St, 0 < (B k).eval (emb y') := fun k hk =>
    (bottom_pos_of_linkRel D.vtx g₀ hwf hpv hor B (fun k => (hbot k).1) (fun k => (hbot k).2.1)
      (fun k => (hbot k).2.2) y' (hjoinL k hk)).1 hbase_pos
  set V : Set (Fin 3 → ℝ) := {p | p ∈ upperHalf ∧ (⟨p 0, p 1⟩ : ℂ) ∈ UL ∧
    ∀ k ∈ St, 0 < (B k).eval (emb p)} with hV
  obtain ⟨hyV, h1, h2, h3, h4, h5⟩ := chimney_star ι (linkTile D.vtx g₀) (linkStep D.vtx g₀)
    (tetTile D.stdForms D.g G₀) (tetStep D.stdForms D.g G₀) (fun k p => (B k).eval (emb p)) chim
    (fun z k k' h => ⟨h.1, h.2.1⟩)
    (fun p k k' hl hp hp' => by
      obtain ⟨-, -, f, hf, e⟩ := hl
      exact ⟨hp, hp', f, by rw [e, hι, cuspTet_linkCross]⟩)
    (fun p k t' hpu ht hBk => by
      obtain ⟨hpk, hpt, f, e⟩ := ht
      by_cases hf : f = k.1.1.2
      · exfalso
        subst hf
        have hpos : 0 < (pullSL (D.stdForms (ι k).1.1 k.1.1.2)
            (G₀ * (ι k).1.2 * D.g (ι k).1.1)⁻¹).eval (emb p) := by
          rw [hframe k]; exact hBk
        exact not_mem_tetCross hwf hpp hβ hfs G₀ (ι k) _ hpos (e ▸ hpt)
      · have e' : t' = ι (linkCross k f hf) := by rw [e, hι, cuspTet_linkCross]
        refine ⟨linkCross k f hf, e', ((chim k p hpu).1 hpk).1, ?_, f, hf, rfl⟩
        exact ((chim _ p hpu).1 (e' ▸ hpt)).1)
    (fun p a b h => tetStep_symm hwf hpp G₀ h) hy'u hzU hcovL hglueL hclL hjoinL hBpos V
    (fun p => Iff.rfl) ((St.finite_toSet.image ι).toFinset)
    (fun t => by simp [Set.Finite.mem_toFinset])
  -- **the open neighbourhood**, moved back by `G₀⁻¹`
  have hshc : Continuous fun p : Fin 3 → ℝ => (⟨p 0, p 1⟩ : ℂ) := by
    have e : (fun p : Fin 3 → ℝ => (⟨p 0, p 1⟩ : ℂ)) =
        fun p => (p 0 : ℂ) + (p 1 : ℂ) * Complex.I :=
      funext fun p => Complex.mk_eq_add_mul_I _ _
    rw [e]; fun_prop
  have hevc : ∀ H : HermForm ℝ, Continuous fun p : Fin 3 → ℝ => H.eval (emb p) := by
    intro H
    have e : (fun p : Fin 3 → ℝ => H.eval (emb p)) = fun p => H.A * (p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2) +
        2 * (H.β.re * p 0 + H.β.imI * p 1 + H.β.imJ * p 2) + H.D :=
      funext fun p => QOU.Core.EdgeWedge.eval_emb_expand H p
    rw [e]; fun_prop
  have hUH : IsOpen (upperHalf : Set (Fin 3 → ℝ)) := isOpen_lt continuous_const (continuous_apply 2)
  have hVo : IsOpen V := by
    have e : V = upperHalf ∩ (fun p : Fin 3 → ℝ => (⟨p 0, p 1⟩ : ℂ)) ⁻¹' UL ∩
        ⋂ k ∈ St, {p | 0 < (B k).eval (emb p)} := by
      ext p
      simp only [hV, Set.mem_setOf_eq, Set.mem_inter_iff, Set.mem_preimage, Set.mem_iInter]
      exact ⟨fun ⟨a, b, c⟩ => ⟨⟨a, b⟩, c⟩, fun ⟨⟨a, b⟩, c⟩ => ⟨a, b, c⟩⟩
    rw [e]
    exact (hUH.inter (hULo.preimage hshc)).inter
      (isOpen_biInter_finset fun k _ => isOpen_lt continuous_const (hevc (B k)))
  refine ⟨(St.finite_toSet.image ι).toFinset, upperHalf ∩ poincareExt (G₀ : SL2C) ⁻¹' V,
    (continuousOn_poincareExt G₀).isOpen_inter_preimage hUH hVo, ⟨hyu, hyV⟩, ?_, ?_, ?_, ?_, ?_⟩
  · intro t ht; exact (memT t y hyu).2 (h1 t ht)
  · rintro p ⟨hpu, hpV⟩
    obtain ⟨t, ht, hpt⟩ := Set.mem_iUnion₂.mp (h2 hpV)
    exact Set.mem_iUnion₂.mpr ⟨t, ht, (memT t p hpu).2 hpt⟩
  · rintro t ht t' ht' p ⟨hpu, hpV⟩ hpt hpt'
    exact (relT p hpu t t').2 (h3 t ht t' ht' _ hpV ((memT t p hpu).1 hpt) ((memT t' p hpu).1 hpt'))
  · rintro t ht p ⟨hpu, hpV⟩ hpt t' hrel
    exact h4 t ht _ hpV ((memT t p hpu).1 hpt) t' ((relT p hpu t t').1 hrel)
  · intro t ht
    have := h5 t ht
    rw [hbase] at this
    exact (relT y hyu _ t).2 this

end QOU.Archimedean.IdealPoincareGlobalStep
