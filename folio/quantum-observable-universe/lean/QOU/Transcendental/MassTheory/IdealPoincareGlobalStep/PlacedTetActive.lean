/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedCuspChart

/-!
# The faces of a developed tetrahedron through a point of `ℍ³`

Let `D` be a placed ideal gluing satisfying the hypotheses of Poincaré's theorem, and `y ∈ ℍ³`.
Say that the face `k` of a developed tetrahedron `j` is **active** at `y` if both `j` and the
tetrahedron across `k` contain `y`. Then

* no three faces of `j` are active: with the fourth vertex at `∞` one of the three is strictly
  positive at `y`, and a point strictly inside a face is not in the tetrahedron across it;
* if `k ≠ l` are active, then after crossing `k` the face that `l` becomes is active too. Put at
  `∞` a vertex whose opposite face is strictly positive at `y`. The shadow of `y` lies on the two
  sides `k` and `l` of the link triangle of `j`, so it is their common corner. That corner stays
  where it is under both crossings, so the third link triangle contains it, and the hemisphere
  below stays below `y` (`QOU.Core.CuspBottomStep.bottom_step`).

These are two of the three rules of `QOU.Core.EdgeLoopFree.ActiveFaces`; the third, that a face is
active from both of its sides, is `QOU.Core.DevelopedTets.tetCross_back`.

Archimedean step: T3 placed_tet_active

-- Ref: [ratcliffe] §11.2 (the cycle of an edge)
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.EdgeCycleDevelop QOU.Core.PlaneTriangle
open QOU.Core.CuspLinkTiles QOU.Core.CuspLinkOrient QOU.Core.CuspLinkCuspGroup QOU.Core.CuspWalk
open QOU.Core.DevelopedTets QOU.Core.CuspBottomStep
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing
open QOU.Archimedean.IdealPoincareFaceStep

/-- **The faces through a point.** No three faces of a developed tetrahedron are active at a
point, and two active faces stay active after crossing one of them. -/
theorem placed_tet_active {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.Conditions)
    (y : Fin 3 → ℝ) (j : TetIdx D.toGluing D.pair 0) (hy : y ∈ tetTile D.stdForms D.g 1 j) :
    (∀ a b c, y ∈ tetTile D.stdForms D.g 1 (tetCross j a) →
      y ∈ tetTile D.stdForms D.g 1 (tetCross j b) →
      y ∈ tetTile D.stdForms D.g 1 (tetCross j c) → a = b ∨ a = c ∨ b = c) ∧
    ∀ k l, k ≠ l → y ∈ tetTile D.stdForms D.g 1 (tetCross j k) →
      y ∈ tetTile D.stdForms D.g 1 (tetCross j l) →
      y ∈ tetTile D.stdForms D.g 1 (tetCross (tetCross j k) (D.perm j.1.1 k l)) := by
  have hwf := hC.wellFormed
  have hpp := hC.pair_partner
  obtain ⟨⟨ψ, hψ0, hpvψ⟩, -, -⟩ := D.placed_link_data hC
  have hpv : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (D.pair i k) (D.vtx (i, x)) =
      d • D.vtx ((D.partner i k).1, D.perm i k x) := fun i k x hx => by
    obtain ⟨d, hd, h1, -⟩ := hpvψ i k x hx; exact ⟨d, hd, h1⟩
  have hβ : ∀ i k, Horiz (D.stdForms i k).β := fun i k => horiz_tetForms_β _ _ _ k
  have hfs : FaceStep D.toGluing D.pair D.stdForms D.g := fun i k p hp =>
    faceStep_of_conditions D hC i k hp
  have hyu : y ∈ upperHalf := hy.1
  have memT : ∀ (G₀ : SL2C) (t : TetIdx D.toGluing D.pair 0),
      y ∈ tetTile D.stdForms D.g 1 t ↔ poincareExt (G₀ : SL2C) y ∈ tetTile D.stdForms D.g G₀ t := by
    intro G₀ t; rw [mem_tetTile_poincareExt hβ G₀ 1 t hyu, mul_one]
  -- away from any vertex `m`, some face is not active
  have hpos : ∀ m, ∃ f, f ≠ m ∧ y ∉ tetTile D.stdForms D.g 1 (tetCross j f) := by
    intro m
    obtain ⟨G₀, B, -, -, -, -, hf⟩ := placed_cusp_chart D hC j m
    obtain ⟨f, hfm, h⟩ := hf _ (poincareExt_mapsTo G₀.2 hyu)
    exact ⟨f, hfm, fun hmem => not_mem_tetCross hwf hpp hβ hfs G₀ j f h ((memT G₀ _).1 hmem)⟩
  refine ⟨fun a b c ha hb hc => ?_, fun k l hkl hk hl => ?_⟩
  · by_contra hne
    push_neg at hne
    have hfin : ∀ a b c : Fin 4, a ≠ b → a ≠ c → b ≠ c →
        ∃ m, ∀ f, f ≠ m → f = a ∨ f = b ∨ f = c := by decide
    obtain ⟨m, hm⟩ := hfin a b c hne.1 hne.2.1 hne.2.2
    obtain ⟨f, hfm, hf⟩ := hpos m
    rcases hm f hfm with rfl | rfl | rfl <;> exact hf (by assumption)
  -- a face `m ∉ {k, l}` that is strictly positive at `y`; its vertex goes to `∞`
  obtain ⟨m, hml, hkm, hmpos⟩ : ∃ m, m ≠ l ∧ k ≠ m ∧ ∀ G₀ : SL2C,
      0 < (pullSL (D.stdForms j.1.1 m) (G₀ * j.1.2 * D.g j.1.1)⁻¹).eval
        (emb (poincareExt (G₀ : SL2C) y)) := by
    obtain ⟨G₁, -, -, -, -, -, hf⟩ := placed_cusp_chart D hC j l
    obtain ⟨m, hml, h⟩ := hf _ (poincareExt_mapsTo G₁.2 hyu)
    refine ⟨m, hml, ?_, fun G₀ => ?_⟩
    · rintro rfl
      exact not_mem_tetCross hwf hpp hβ hfs G₁ j _ h ((memT G₁ _).1 hk)
    · rw [mul_assoc, (sign_pullSL_mul _ (hβ _ _) _ _ (poincareExt_mapsTo G₀.2 hyu)).1,
        poincareExt_inv_apply G₀ hyu]
      rwa [mul_assoc, (sign_pullSL_mul _ (hβ _ _) _ _ (poincareExt_mapsTo G₁.2 hyu)).1,
        poincareExt_inv_apply G₁ hyu] at h
  obtain ⟨G₀, B, hor, hbot, chim, hB0, -⟩ := placed_cusp_chart D hC j m
  set g₀ : SL2C := G₀ * j.1.2
  set p := poincareExt (G₀ : SL2C) y with hp
  have hpu : p ∈ upperHalf := poincareExt_mapsTo G₀.2 hyu
  set base : LinkIdx D.toGluing D.pair (j.1.1, m) := ⟨((j.1.1, m), 1), CuspReach.base⟩
    with hbase_def
  have hbase : cuspTet (c₀ := (j.1.1, m)) j.2 base = j := by
    apply Subtype.ext; simp [hbase_def, cuspTet]
  have hkb : k ≠ base.1.1.2 := hkm
  have hlb : l ≠ base.1.1.2 := Ne.symm hml
  have hinj : Function.Injective (D.perm j.1.1 k) := fun a b h => by
    rw [← hwf.2.2.2.1 j.1.1 k a, ← hwf.2.2.2.1 j.1.1 k b, h]
  set c1 := linkCross base k hkb with hc1
  have hf1 : D.perm j.1.1 k l ≠ c1.1.1.2 := fun h => hlb (hinj h)
  set c2 := linkCross c1 (D.perm j.1.1 k l) hf1 with hc2
  have hc1t : cuspTet (c₀ := (j.1.1, m)) j.2 c1 = tetCross j k := by
    rw [hc1, cuspTet_linkCross, hbase]
  have hc2t : cuspTet (c₀ := (j.1.1, m)) j.2 c2 =
      tetCross (tetCross j k) (D.perm j.1.1 k l) := by
    rw [hc2, cuspTet_linkCross, hc1t]
  have z0 := (chim base p hpu).1 (by rw [hbase]; exact (memT G₀ _).1 hy)
  have z1 := (chim c1 p hpu).1 (by rw [hc1t]; exact (memT G₀ _).1 hk)
  have zl := (chim (linkCross base l hlb) p hpu).1 (by
    rw [cuspTet_linkCross, hbase]; exact (memT G₀ _).1 hl)
  set z : ℂ := ⟨p 0, p 1⟩ with hz
  -- the shadow lies on the sides `k` and `l`
  have side0 : ∀ f (hf : f ≠ base.1.1.2), z ∈ linkTile D.vtx g₀ (linkCross base f hf) →
      cross (linkVertex D.vtx g₀ base (linkEdge m f).2 - linkVertex D.vtx g₀ base (linkEdge m f).1)
        (z - linkVertex D.vtx g₀ base (linkEdge m f).1) = 0 := by
    intro f hf hzf
    have h1 := z0.1
    rw [linkTile_eq_edge D.vtx g₀ base f hf] at h1
    refine le_antisymm (not_lt.1 fun hlt => ?_) h1.1
    exact not_mem_linkTile_cross D.vtx g₀ hwf base f hf (hpv _ f) hlt hzf
  have sk := side0 k hkb z1.1
  have sl := side0 l hlb zl.1
  -- so it is their common corner `e`
  obtain ⟨e, hem, hek, hel, hze⟩ : ∃ e, e ≠ m ∧ e ≠ k ∧ e ≠ l ∧
      z = linkVertex D.vtx g₀ base e := by
    have hok := linkOriented_edge D.vtx g₀ (hor base) k hkb
    obtain ⟨n1, n2, n3, n4, -⟩ := linkEdge_ne m k (Ne.symm hkm)
    obtain ⟨-, -, n5, n6, -⟩ := linkEdge_ne m l hml
    rcases linkEdge_other m k l hkm hlb (Ne.symm hkl) with h | h
    · refine ⟨(linkEdge m k).2, n2, n4, by rw [h] at n5; exact n5, ?_⟩
      rw [h] at sl
      refine sub_eq_zero.1 (eq_zero_of_cross_eq_zero (u := linkVertex D.vtx g₀ base
        (linkEdge m k).2 - linkVertex D.vtx g₀ base (linkEdge m k).1) ?_ sl ?_)
      · simp only [cross, Complex.sub_re, Complex.sub_im] at sk ⊢; linarith
      · have e : base.1.1.2 = m := rfl
        rw [e] at hok
        apply ne_of_gt
        simp only [cross, Complex.sub_re, Complex.sub_im] at hok ⊢; linarith
    · refine ⟨(linkEdge m k).1, n1, n3, by rw [h] at n6; exact n6, ?_⟩
      rw [h] at sl
      refine sub_eq_zero.1 (eq_zero_of_cross_eq_zero sk (v := linkVertex D.vtx g₀ base
        (linkEdge m k).1 - linkVertex D.vtx g₀ base k) ?_ ?_)
      · simp only [cross, Complex.sub_re, Complex.sub_im] at sl ⊢; linarith
      · have e : base.1.1.2 = m := rfl
        rw [e] at hok
        apply ne_of_lt
        simp only [cross, Complex.sub_re, Complex.sub_im] at hok ⊢; linarith
  -- the corner stays where it is under both crossings
  have v1 : linkVertex D.vtx g₀ c1 (D.perm j.1.1 k e) = z := by
    obtain ⟨d, hd, h⟩ := hpv j.1.1 k e hek
    rw [hze]; exact linkVertex_cross D.vtx g₀ base k hkb e hd h
  have hinj2 : Function.Injective (D.perm c1.1.1.1 (D.perm j.1.1 k l)) := fun a b h => by
    rw [← hwf.2.2.2.1 c1.1.1.1 (D.perm j.1.1 k l) a,
      ← hwf.2.2.2.1 c1.1.1.1 (D.perm j.1.1 k l) b, h]
  have v2 : linkVertex D.vtx g₀ c2
      (D.perm c1.1.1.1 (D.perm j.1.1 k l) (D.perm j.1.1 k e)) = z := by
    obtain ⟨d, hd, h⟩ := hpv c1.1.1.1 (D.perm j.1.1 k l) (D.perm j.1.1 k e)
      (fun h => hel (hinj h))
    rw [← v1]; exact linkVertex_cross D.vtx g₀ c1 _ hf1 _ hd h
  have z2 : z ∈ linkTile D.vtx g₀ c2 := by
    have h := linkVertex_mem_linkTile D.vtx g₀ (hor c2)
      (D.perm c1.1.1.1 (D.perm j.1.1 k l) (D.perm j.1.1 k e))
      (fun h => hem (hinj (hinj2 h)))
    rwa [v2] at h
  -- the hemisphere below stays below
  have hstep := bottom_step D.vtx g₀ hwf hpv hor B (fun k => (hbot k).1) (fun k => (hbot k).2.1)
    (fun k => (hbot k).2.2)
  have hBpos : 0 < (B c2).eval (emb p) :=
    (hstep c1 _ hf1 p z1.1 z2).1 ((hstep base k hkb p z0.1 z1.1).1 ((hB0 p hpu).2 (hmpos G₀)))
  rw [memT G₀, ← hc2t]
  exact (chim c2 p hpu).2 ⟨z2, hBpos.le⟩

end QOU.Archimedean.IdealPoincareGlobalStep
