/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedTetStar
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.DevelopedSpace

/-!
# The developed tetrahedra form a connected space

Let `D` be a placed ideal gluing satisfying the hypotheses of Poincaré's theorem, developed
from its tetrahedron `0` (`placed_tet_star`). As subsets of `ℍ³` (the upper half-space with its
subspace topology) the developed tetrahedra are closed and connected, and the developed space
(the tiles glued along face crossings) is connected and nonempty. This is the connectedness
hypothesis of the covering theorem `bijective_of_uniform_sections` for `ℍ³`.

* **A tile is connected.** Put its vertex `0` at `∞`. The tile is then the chimney over its
  link triangle, cut off below by a hemisphere (`QOU.Core.CuspChimney`, `placed_bottom_face`).
  Every vertical ray of the chimney goes up to a height `T` above the whole hemisphere
  (`QOU.Core.CuspPrism.hemiFace_pos_high`), where the chimney is a copy of the convex link
  triangle; so the chimney is connected, and so is its image under the Poincaré extension
  (`continuousOn_poincareExt`).
* **A tile meets the tile across each face.** Put a vertex `m` of the face at `∞`. The two
  tiles are chimneys over link triangles sharing a side (`linkTile_cross_eq`); high above the
  midpoint of that side (`QOU.Core.CuspFrame.mid_mem_tri`) is a point of both, glued there by
  the face crossing.
* **The developed space is connected**, by induction along the walks of face crossings, as
  for the cusp link (`placed_link_tiling`).

Archimedean step: T3 placed_tet_connected

-- Ref: [ratcliffe] §11.2 (the glued space is connected); [thurston1978] Ch. 4
-/

namespace QOU.Archimedean.IdealPoincare.PlacedIdealGluing

open QOU.Core.QuaternionPoincare QOU.Core.DevelopedTets

variable {n : ℕ} [NeZero n] (D : PlacedIdealGluing n)

/-- The developed tetrahedron `j`, as a subset of `ℍ³`. -/
def devTile (j : TetIdx D.toGluing D.pair 0) : Set (upperHalf : Set (Fin 3 → ℝ)) :=
  {q | q.1 ∈ tetTile D.stdForms D.g 1 j}

/-- Two developed tetrahedra glued at a point of `ℍ³`. -/
def devRel (q : (upperHalf : Set (Fin 3 → ℝ))) (j j' : TetIdx D.toGluing D.pair 0) : Prop :=
  tetRel D.stdForms D.g 1 q.1 j j'

end QOU.Archimedean.IdealPoincare.PlacedIdealGluing

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.EdgeCycleDevelop QOU.Core.PlaneTriangle
open QOU.Core.CuspLinkTiles QOU.Core.CuspLinkOrient QOU.Core.CuspLinkCuspGroup QOU.Core.CuspWalk
open QOU.Core.CuspLinkShadow QOU.Core.CuspLinkTriangle QOU.Core.DevelopedTets
open QOU.Core.CuspChimney QOU.Core.CuspFrame QOU.Core.IdealTetSideForms QOU.Core.CuspPrism
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **The developed tetrahedra are closed and connected, and they glue to a connected,
nonempty space.** This holds for any topology on the tile indices (it is used with the discrete
one). -/
theorem placed_tet_connected {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.Conditions)
    [TopologicalSpace (TetIdx D.toGluing D.pair 0)] :
    (∀ j, IsClosed (D.devTile j) ∧ IsPreconnected (D.devTile j)) ∧
      PreconnectedSpace (Developed D.devTile D.devRel) ∧ Nonempty (Developed D.devTile D.devRel) := by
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
  -- evaluations of forms are continuous
  have hevc : ∀ H : HermForm ℝ, Continuous fun p : Fin 3 → ℝ => H.eval (emb p) := by
    intro H
    have e : (fun p : Fin 3 → ℝ => H.eval (emb p)) = fun p => H.A * (p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2) +
        2 * (H.β.re * p 0 + H.β.imI * p 1 + H.β.imJ * p 2) + H.D :=
      funext fun p => QOU.Core.EdgeWedge.eval_emb_expand H p
    rw [e]; fun_prop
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
    refine ⟨?_, ?_, ?_⟩ <;> rw [lin] <;> positivity
  -- **a chimney is connected**
  have chimPre : ∀ (a b c : ℂ) (B : HermForm ℝ), Horiz B.β → 0 < B.A →
      IsPreconnected {p : Fin 3 → ℝ | p ∈ upperHalf ∧ (⟨p 0, p 1⟩ : ℂ) ∈ tri a b c ∧
        0 ≤ B.eval (emb p)} := by
    intro a b c B hBβ hBA
    set C := {p : Fin 3 → ℝ | p ∈ upperHalf ∧ (⟨p 0, p 1⟩ : ℂ) ∈ tri a b c ∧
      0 ≤ B.eval (emb p)} with hCdef
    by_cases hne : (tri a b c).Nonempty
    swap
    · have : C = ∅ := by
        ext p
        simp only [hCdef, Set.mem_setOf_eq, Set.mem_empty_iff_false, iff_false]
        rintro ⟨-, hz, -⟩; exact hne ⟨_, hz⟩
      rw [this]; exact isPreconnected_empty
    obtain ⟨z₀, hz₀⟩ := hne
    -- a height above the whole hemisphere
    set X := B.β.re ^ 2 + B.β.imI ^ 2 - B.A * B.D
    set T : ℝ := max 1 (X / B.A ^ 2 + 1) with hTdef
    have hT1 : 1 ≤ T := le_max_left _ _
    have hA2 : 0 < B.A ^ 2 := by positivity
    have hTX : X < B.A ^ 2 * T ^ 2 := by
      have h1 : X / B.A ^ 2 + 1 ≤ T := le_max_right _ _
      have h2 : T ≤ T ^ 2 := by nlinarith
      have h3 : X / B.A ^ 2 < T ^ 2 := by linarith
      calc X = B.A ^ 2 * (X / B.A ^ 2) := by rw [mul_div_cancel₀ _ hA2.ne']
        _ < B.A ^ 2 * T ^ 2 := mul_lt_mul_of_pos_left h3 hA2
    have hhigh : ∀ p : Fin 3 → ℝ, T ≤ p 2 → 0 < B.eval (emb p) := fun p hp =>
      hemiFace_pos_high B hBβ hBA (lt_of_lt_of_le hTX (by
        have : T ^ 2 ≤ p 2 ^ 2 := pow_le_pow_left₀ (by linarith) hp 2
        exact mul_le_mul_of_nonneg_left this (sq_nonneg _)))
    -- points over the link plane
    let up : ℂ → ℝ → Fin 3 → ℝ := fun z t => ![z.re, z.im, t]
    have hup0 : ∀ z t, (⟨up z t 0, up z t 1⟩ : ℂ) = z := fun z t => by simp [up]
    have hup2 : ∀ z t, up z t 2 = t := fun z t => by simp [up]
    have hupc : Continuous fun q : ℂ × ℝ => up q.1 q.2 := by
      refine continuous_pi fun i => ?_
      fin_cases i
      · exact Complex.continuous_re.comp continuous_fst
      · exact Complex.continuous_im.comp continuous_fst
      · exact continuous_snd
    -- the slab at height `T`
    set S := (fun z => up z T) '' tri a b c with hSdef
    have hS : IsPreconnected S := (hconvex a b c).isPreconnected.image _
      (hupc.comp (continuous_id.prodMk continuous_const)).continuousOn
    have hSC : S ⊆ C := by
      rintro _ ⟨z, hz, rfl⟩
      refine ⟨?_, by rw [hup0]; exact hz, (hhigh _ (by show T ≤ up z T 2; rw [hup2])).le⟩
      show 0 < up z T 2
      rw [hup2]; linarith
    -- the vertical rays
    set R : ℂ → Set (Fin 3 → ℝ) := fun z =>
      (fun t => up z t) '' {t | 0 < t ∧ 0 ≤ B.eval (emb (up z t))} with hRdef
    have hR : ∀ z, IsPreconnected (R z) := by
      intro z
      have hoc : Set.OrdConnected {t : ℝ | 0 < t ∧ 0 ≤ B.eval (emb (up z t))} := by
        refine ⟨fun t₁ ht₁ t₂ _ t ht => ⟨lt_of_lt_of_le ht₁.1 ht.1, ?_⟩⟩
        have e : B.eval (emb (up z t)) = B.eval (emb (up z t₁)) + B.A * (t ^ 2 - t₁ ^ 2) := by
          simp [up, QOU.Core.EdgeWedge.eval_emb_expand, hBβ.1]
          ring
        rw [e]
        have : t₁ ^ 2 ≤ t ^ 2 := pow_le_pow_left₀ ht₁.1.le ht.1 2
        nlinarith [ht₁.2]
      exact hoc.isPreconnected.image _ (hupc.comp (continuous_const.prodMk continuous_id)).continuousOn
    refine isPreconnected_of_forall (up z₀ T) fun y hy => ?_
    set z : ℂ := ⟨y 0, y 1⟩
    have hyz : up z (y 2) = y := by funext i; fin_cases i <;> rfl
    refine ⟨S ∪ R z, Set.union_subset hSC ?_, Or.inl ⟨z₀, hz₀, rfl⟩,
      Or.inr ⟨y 2, ⟨hy.1, by rw [hyz]; exact hy.2.2⟩, hyz⟩, ?_⟩
    · rintro _ ⟨t, ht, rfl⟩
      refine ⟨by show 0 < up z t 2; rw [hup2]; exact ht.1, by rw [hup0]; exact hy.2.1, ht.2⟩
    · refine hS.union (up z T) ⟨z, hy.2.1, rfl⟩ ⟨T, ⟨by linarith, (hhigh _ (by rw [hup2])).le⟩, rfl⟩
        (hR z)
  -- a height above a hemisphere
  have exists_high : ∀ B : HermForm ℝ, Horiz B.β → 0 < B.A →
      ∃ T : ℝ, 0 < T ∧ ∀ p : Fin 3 → ℝ, T ≤ p 2 → 0 < B.eval (emb p) := by
    intro B hBβ hBA
    set X := B.β.re ^ 2 + B.β.imI ^ 2 - B.A * B.D
    set T : ℝ := max 1 (X / B.A ^ 2 + 1)
    have hT1 : 1 ≤ T := le_max_left _ _
    have hA2 : 0 < B.A ^ 2 := by positivity
    have hTX : X < B.A ^ 2 * T ^ 2 := by
      have h1 : X / B.A ^ 2 + 1 ≤ T := le_max_right _ _
      have h2 : T ≤ T ^ 2 := by nlinarith
      have h3 : X / B.A ^ 2 < T ^ 2 := by linarith
      calc X = B.A ^ 2 * (X / B.A ^ 2) := by rw [mul_div_cancel₀ _ hA2.ne']
        _ < B.A ^ 2 * T ^ 2 := mul_lt_mul_of_pos_left h3 hA2
    refine ⟨T, by linarith, fun p hp => hemiFace_pos_high B hBβ hBA (lt_of_lt_of_le hTX ?_)⟩
    have : T ^ 2 ≤ p 2 ^ 2 := pow_le_pow_left₀ (by linarith) hp 2
    exact mul_le_mul_of_nonneg_left this (sq_nonneg _)
  -- **each tile, with its vertex `0` at `∞`, is a chimney**
  have tileC : ∀ j : TetIdx D.toGluing D.pair 0, ∃ G : SL2C, ∃ a b c : ℂ, ∃ B : HermForm ℝ,
      Horiz B.β ∧ 0 < B.A ∧ ∀ p, p ∈ upperHalf →
        (p ∈ tetTile D.stdForms D.g G j ↔ (⟨p 0, p 1⟩ : ℂ) ∈ tri a b c ∧ 0 ≤ B.eval (emb p)) := by
    rintro ⟨⟨i, h⟩, hr⟩
    obtain ⟨G, μ, hμ, hG⟩ := exists_linSL_inf (hlin0 h i 0)
    have hH : linSL (G * h) (D.vtx (i, 0)) = (μ, 0) := by rw [linSL_mul, hG]
    obtain ⟨-, hch⟩ := frame i (G * h) 0 μ hμ hH
    obtain ⟨hBβ, hBA, -⟩ := placed_bottom_face D hC i (G * h) hH
      (pullSL (D.stdForms i 0) (G * h * D.g i)⁻¹) rfl
    refine ⟨G, shadow (linSL (G * h) (D.vtx (i, (linkCorners 0).1))),
      shadow (linSL (G * h) (D.vtx (i, (linkCorners 0).2.1))),
      shadow (linSL (G * h) (D.vtx (i, (linkCorners 0).2.2))),
      pullSL (D.stdForms i 0) (G * h * D.g i)⁻¹, hBβ, hBA, fun p hp => ?_⟩
    have hc := (hch p).1
    simp only [tetTile, Set.mem_setOf_eq]
    constructor
    · rintro ⟨-, hall⟩
      exact ⟨hc.1 fun f _ => hall f, hall 0⟩
    · rintro ⟨hz, hb⟩
      refine ⟨hp, fun f => ?_⟩
      by_cases hf : f = 0
      · subst hf; exact hb
      · exact hc.2 hz f hf
  -- **each tile is connected**
  have tilePre : ∀ j : TetIdx D.toGluing D.pair 0, IsPreconnected (tetTile D.stdForms D.g 1 j) := by
    intro j
    obtain ⟨G, a, b, c, B, hBβ, hBA, hiff⟩ := tileC j
    have e : tetTile D.stdForms D.g 1 j = poincareExt (G⁻¹ : SL2C) ''
        {p | p ∈ upperHalf ∧ (⟨p 0, p 1⟩ : ℂ) ∈ tri a b c ∧ 0 ≤ B.eval (emb p)} := by
      ext p
      constructor
      · intro hp
        have hq := poincareExt_mapsTo G.2 hp.1
        refine ⟨poincareExt G p, ⟨hq, (hiff _ hq).1 ?_⟩, poincareExt_inv_apply G hp.1⟩
        have := (mem_tetTile_poincareExt hβ G 1 j hp.1).1 hp
        rwa [mul_one] at this
      · rintro ⟨q, ⟨hq, hqc⟩, rfl⟩
        have hp := poincareExt_mapsTo (G⁻¹).2 hq
        rw [mem_tetTile_poincareExt hβ G 1 j hp, mul_one, poincareExt_apply_inv G hq]
        exact (hiff q hq).2 hqc
    rw [e]
    exact (chimPre a b c B hBβ hBA).image _ ((continuousOn_poincareExt G⁻¹).mono fun p hp => hp.1)
  -- **a tile meets the tile across each face**
  have share : ∀ (j : TetIdx D.toGluing D.pair 0) (k : Fin 4), ∃ y,
      y ∈ tetTile D.stdForms D.g 1 j ∧ y ∈ tetTile D.stdForms D.g 1 (tetCross j k) := by
    rintro ⟨⟨i, h⟩, hr⟩ k
    set m : Fin 4 := k + 1 with hm
    have hk : k ≠ m := by rw [hm]; simp
    obtain ⟨G₀, μ₀, hμ₀, hG₀⟩ := exists_linSL_inf (hlin0 h i m)
    set g₀ : SL2C := G₀ * h with hg₀def
    have hg₀ : linSL g₀ (D.vtx (i, m)) = (μ₀, 0) := by rw [hg₀def, linSL_mul, hG₀]
    set c₀ : Fin n × Fin 4 := (i, m) with hc₀
    have hr' : Reach D.toGluing D.pair 0 c₀.1 h := hr
    set ι : LinkIdx D.toGluing D.pair c₀ → TetIdx D.toGluing D.pair 0 := cuspTet hr' with hι
    have hinf : ∀ L : LinkIdx D.toGluing D.pair c₀, ∃ μ : ℂ, μ ≠ 0 ∧
        linSL (g₀ * L.1.2) (D.vtx (L.1.1.1, L.1.1.2)) = (μ, 0) :=
      fun L => link_cusp_inf D.vtx g₀ ψ hψ0 hpv' hμ₀ hg₀ L
    have hframe : ∀ L : LinkIdx D.toGluing D.pair c₀,
        G₀ * (ι L).1.2 * D.g (ι L).1.1 = g₀ * L.1.2 * D.g L.1.1.1 := by
      intro L; simp [hι, cuspTet, hg₀def, mul_assoc]
    have hor : ∀ L : LinkIdx D.toGluing D.pair c₀, LinkOriented D.vtx g₀ L := by
      intro L
      obtain ⟨μ, hμ, hμL⟩ := hinf L
      exact (frame _ _ _ μ hμ hμL).1
    -- a point high over a link tile is in its chimney
    have high : ∀ L : LinkIdx D.toGluing D.pair c₀, ∃ T : ℝ, 0 < T ∧ ∀ p : Fin 3 → ℝ,
        T ≤ p 2 → (⟨p 0, p 1⟩ : ℂ) ∈ linkTile D.vtx g₀ L →
          p ∈ tetTile D.stdForms D.g G₀ (ι L) := by
      intro L
      obtain ⟨μ, hμ, hμL⟩ := hinf L
      have hc := (frame _ _ _ μ hμ hμL).2
      obtain ⟨hBβ, hBA, -⟩ := placed_bottom_face D hC L.1.1.1 (g₀ * L.1.2) hμL
        (pullSL (D.stdForms L.1.1.1 L.1.1.2) (g₀ * L.1.2 * D.g L.1.1.1)⁻¹) rfl
      obtain ⟨T, hT, hTB⟩ := exists_high _ hBβ hBA
      refine ⟨T, hT, fun p hp hz => ?_⟩
      simp only [tetTile, Set.mem_setOf_eq, hframe L]
      refine ⟨lt_of_lt_of_le hT hp, fun f => ?_⟩
      by_cases hf : f = L.1.1.2
      · subst hf; exact (hTB p hp).le
      · exact ((hc p).1.2 hz) f hf
    set base : LinkIdx D.toGluing D.pair c₀ := ⟨(c₀, 1), CuspReach.base⟩ with hbase_def
    have hkb : k ≠ base.1.1.2 := hk
    set L1 := linkCross base k hkb
    have hbase : ι base = ⟨(i, h), hr⟩ := by
      apply Subtype.ext; simp [hι, hbase_def, cuspTet, hc₀]
    have hL1 : ι L1 = tetCross ⟨(i, h), hr⟩ k := by
      rw [← hbase, hι, cuspTet_linkCross]
    -- the midpoint of the shared side
    set sa := linkVertex D.vtx g₀ base (linkEdge base.1.1.2 k).1
    set sb := linkVertex D.vtx g₀ base (linkEdge base.1.1.2 k).2
    set z : ℂ := (sa + sb) / 2 with hz
    have h2z : 2 * z = sa + sb := by rw [hz]; ring
    have hz0 : z ∈ linkTile D.vtx g₀ base := by
      rw [linkTile_eq_edge D.vtx g₀ base k hkb]
      exact mid_mem_tri (linkOriented_edge D.vtx g₀ (hor base) k hkb) h2z
    have hz1 : z ∈ linkTile D.vtx g₀ L1 := by
      rw [linkTile_cross_eq D.vtx g₀ hwf base k hkb (hpv base.1.1.1 k)]
      refine mid_mem_tri ?_ (by rw [h2z, add_comm])
      have hwf' := hwf
      obtain ⟨-, -, hopp, hinv, -⟩ := hwf'
      have hk' : (D.partner base.1.1.1 k).2 ≠ L1.1.1.2 := by
        rw [← hopp]
        intro e
        apply hkb
        have h2 := congrArg (D.perm (D.partner base.1.1.1 k).1 (D.partner base.1.1.1 k).2) e
        change D.perm _ _ (D.perm base.1.1.1 k k) = D.perm _ _ (D.perm base.1.1.1 k base.1.1.2) at h2
        rwa [hinv, hinv] at h2
      have hh := linkOriented_edge D.vtx g₀ (hor L1) _ hk'
      obtain ⟨e1, e2⟩ := linkCross_edge D.vtx g₀ hwf base k hkb (hpv base.1.1.1 k)
      rw [e1, e2] at hh
      rw [hopp]
      exact hh
    obtain ⟨T0, hT0, hh0⟩ := high base
    obtain ⟨T1, hT1, hh1⟩ := high L1
    set P : Fin 3 → ℝ := ![z.re, z.im, max T0 T1] with hP
    have hPz : (⟨P 0, P 1⟩ : ℂ) = z := by simp [hP]
    have hP2 : P 2 = max T0 T1 := by simp [hP]
    have hPu : P ∈ upperHalf := by
      show 0 < P 2; rw [hP2]; exact lt_of_lt_of_le hT0 (le_max_left _ _)
    have hP0 := hh0 P (by rw [hP2]; exact le_max_left _ _) (by rw [hPz]; exact hz0)
    have hP1 := hh1 P (by rw [hP2]; exact le_max_right _ _) (by rw [hPz]; exact hz1)
    rw [hbase] at hP0
    rw [hL1] at hP1
    set y := poincareExt (G₀⁻¹ : SL2C) P
    have hyu : y ∈ upperHalf := poincareExt_mapsTo (G₀⁻¹).2 hPu
    have back : ∀ t : TetIdx D.toGluing D.pair 0, P ∈ tetTile D.stdForms D.g G₀ t →
        y ∈ tetTile D.stdForms D.g 1 t := by
      intro t ht
      rw [mem_tetTile_poincareExt hβ G₀ 1 t hyu, mul_one, poincareExt_apply_inv G₀ hPu]
      exact ht
    exact ⟨y, back _ hP0, back _ hP1⟩
  -- the tiles in `ℍ³`
  have hdevPre : ∀ j, IsPreconnected (D.devTile j) := by
    intro j
    have e : Subtype.val '' D.devTile j = tetTile D.stdForms D.g 1 j := by
      change Subtype.val '' (Subtype.val ⁻¹' tetTile D.stdForms D.g 1 j) = _
      rw [Subtype.image_preimage_coe]
      exact Set.inter_eq_right.mpr fun p hp => hp.1
    rw [← Topology.IsInducing.subtypeVal.isPreconnected_image, e]
    exact tilePre j
  have hdevClosed : ∀ j, IsClosed (D.devTile j) := by
    intro j
    have e : D.devTile j = ⋂ k, {q : (upperHalf : Set (Fin 3 → ℝ)) |
        0 ≤ (pullSL (D.stdForms j.1.1 k) (1 * j.1.2 * D.g j.1.1)⁻¹).eval (emb q.1)} := by
      ext q
      simp only [devTile, tetTile, Set.mem_setOf_eq, Set.mem_iInter]
      exact ⟨fun h => h.2, fun h => ⟨q.2, h⟩⟩
    rw [e]
    exact isClosed_iInter fun k => isClosed_le continuous_const ((hevc _).comp continuous_subtype_val)
  refine ⟨fun j => ⟨hdevClosed j, hdevPre j⟩, ?_⟩
  -- the base tile and a point of it
  set j₀ : TetIdx D.toGluing D.pair 0 := ⟨(0, 1), Reach.base⟩
  obtain ⟨y₀, hy₀, -⟩ := share j₀ 0
  set q₀ : (upperHalf : Set (Fin 3 → ℝ)) := ⟨y₀, hy₀.1⟩
  have hq₀ : q₀ ∈ D.devTile j₀ := hy₀
  letI : Setoid (TilePt D.devTile) := devSetoid D.devTile D.devRel
  let mk : TilePt D.devTile → Developed D.devTile D.devRel := Quotient.mk _
  have hmk : Continuous mk := continuous_quotient_mk'
  let S : TetIdx D.toGluing D.pair 0 → Set (Developed D.devTile D.devRel) :=
    fun j => Set.range fun y : D.devTile j => mk ⟨(j, y.1), y.2⟩
  have hS : ∀ j, IsPreconnected (S j) := by
    intro j
    have hc : Continuous fun y : D.devTile j => mk ⟨(j, y.1), y.2⟩ :=
      hmk.comp (Continuous.subtype_mk (continuous_const.prodMk continuous_subtype_val) _)
    haveI := isPreconnected_iff_preconnectedSpace.mp (hdevPre j)
    exact isPreconnected_range hc
  set x₀ := mk ⟨(j₀, q₀), hq₀⟩
  have key : ∀ i h (hr : Reach D.toGluing D.pair 0 i h),
      S ⟨(i, h), hr⟩ ⊆ connectedComponent x₀ := by
    intro i h hr
    induction hr with
    | base => exact (hS j₀).subset_connectedComponent ⟨⟨_, hq₀⟩, rfl⟩
    | @step i h k hr ih =>
      set j : TetIdx D.toGluing D.pair 0 := ⟨(i, h), hr⟩
      show S (tetCross j k) ⊆ _
      obtain ⟨y, hyj, hyc⟩ := share j k
      set q : (upperHalf : Set (Fin 3 → ℝ)) := ⟨y, hyj.1⟩
      have heq : mk ⟨(tetCross j k, q), hyc⟩ = mk ⟨(j, q), hyj⟩ :=
        Quotient.sound (Relation.EqvGen.rel _ _ ⟨rfl, Relation.EqvGen.symm _ _
          (Relation.EqvGen.rel _ _ ⟨hyj, hyc, k, rfl⟩)⟩)
      have hin : mk ⟨(tetCross j k, q), hyc⟩ ∈ connectedComponent x₀ := by
        rw [heq]; exact ih ⟨⟨_, hyj⟩, rfl⟩
      rw [connectedComponent_eq hin]
      exact (hS _).subset_connectedComponent ⟨⟨_, hyc⟩, rfl⟩
  have hU : Set.univ ⊆ connectedComponent x₀ := by
    intro e _
    induction e using Quotient.inductionOn with
    | h a =>
      obtain ⟨⟨⟨⟨i, h⟩, hr⟩, y⟩, hy⟩ := a
      exact key i h hr ⟨⟨y, hy⟩, rfl⟩
  exact ⟨⟨by rw [← Set.univ_subset_iff.mp hU]; exact isPreconnected_connectedComponent⟩, ⟨x₀⟩⟩

end QOU.Archimedean.IdealPoincareGlobalStep
