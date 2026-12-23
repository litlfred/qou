/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedCuspChart

/-!
# A developed tetrahedron meets the tetrahedron across each of its faces

Let `D` be a placed ideal gluing satisfying the hypotheses of Poincaré's theorem. Put a vertex of
the face `k` of a developed tetrahedron at `∞`. The two tetrahedra glued along `k` are chimneys
over link triangles that share a side (`QOU.Core.CuspLinkTiles.linkTile_cross_eq`), and a point
high above the midpoint of that side is in both.

Archimedean step: T3 placed_tet_share

-- Ref: [ratcliffe] §11.2 (side pairings)
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.PlaneTriangle
open QOU.Core.CuspLinkTiles QOU.Core.CuspLinkOrient QOU.Core.CuspWalk
open QOU.Core.DevelopedTets QOU.Core.CuspFrame QOU.Core.CuspPrism
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **Tetrahedra glued along a face have a common point.** -/
theorem placed_tet_share {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.Conditions)
    (j : TetIdx D.toGluing D.pair 0) (k : Fin 4) :
    ∃ y, y ∈ tetTile D.stdForms D.g 1 j ∧ y ∈ tetTile D.stdForms D.g 1 (tetCross j k) := by
  have hwf := hC.wellFormed
  obtain ⟨⟨ψ, -, hpvψ⟩, -, -⟩ := D.placed_link_data hC
  have hpv : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (D.pair i k) (D.vtx (i, x)) =
      d • D.vtx ((D.partner i k).1, D.perm i k x) := fun i k x hx => by
    obtain ⟨d, hd, h1, -⟩ := hpvψ i k x hx; exact ⟨d, hd, h1⟩
  have hβ : ∀ i k, Horiz (D.stdForms i k).β := fun i k => horiz_tetForms_β _ _ _ k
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
  set m : Fin 4 := k + 1 with hm
  have hk : k ≠ m := by rw [hm]; simp
  obtain ⟨G₀, B, hor, hbot, chim, -, -⟩ := placed_cusp_chart D hC j m
  set g₀ : SL2C := G₀ * j.1.2
  set base : LinkIdx D.toGluing D.pair (j.1.1, m) := ⟨((j.1.1, m), 1), CuspReach.base⟩
    with hbase_def
  have hbase : cuspTet (c₀ := (j.1.1, m)) j.2 base = j := by
    apply Subtype.ext; simp [hbase_def, cuspTet]
  have hkb : k ≠ base.1.1.2 := hk
  set L1 := linkCross base k hkb with hL1_def
  have hL1 : cuspTet (c₀ := (j.1.1, m)) j.2 L1 = tetCross j k := by
    rw [hL1_def, cuspTet_linkCross, hbase]
  -- the midpoint of the shared side
  set z : ℂ := (linkVertex D.vtx g₀ base (linkEdge base.1.1.2 k).1 +
    linkVertex D.vtx g₀ base (linkEdge base.1.1.2 k).2) / 2 with hz
  have h2z : 2 * z = linkVertex D.vtx g₀ base (linkEdge base.1.1.2 k).1 +
      linkVertex D.vtx g₀ base (linkEdge base.1.1.2 k).2 := by rw [hz]; ring
  have hz0 : z ∈ linkTile D.vtx g₀ base := by
    rw [linkTile_eq_edge D.vtx g₀ base k hkb]
    exact mid_mem_tri (linkOriented_edge D.vtx g₀ (hor base) k hkb) h2z
  have hz1 : z ∈ linkTile D.vtx g₀ L1 := by
    rw [linkTile_cross_eq D.vtx g₀ hwf base k hkb (hpv base.1.1.1 k)]
    refine mid_mem_tri ?_ (by rw [h2z, add_comm])
    have hk' : (D.partner base.1.1.1 k).2 ≠ L1.1.1.2 := by
      rw [← hwf.2.2.1]
      intro e
      apply hkb
      rw [← hwf.2.2.2.1 base.1.1.1 k k, ← hwf.2.2.2.1 base.1.1.1 k base.1.1.2]
      exact congrArg _ e
    have hh := linkOriented_edge D.vtx g₀ (hor L1) _ hk'
    obtain ⟨e1, e2⟩ := linkCross_edge D.vtx g₀ hwf base k hkb (hpv base.1.1.1 k)
    rw [e1, e2] at hh
    rw [hwf.2.2.1]
    exact hh
  obtain ⟨T0, hT0, hh0⟩ := exists_high _ (hbot base).1 (hbot base).2.1
  obtain ⟨T1, -, hh1⟩ := exists_high _ (hbot L1).1 (hbot L1).2.1
  set P : Fin 3 → ℝ := ![z.re, z.im, max T0 T1] with hP
  have hPz : (⟨P 0, P 1⟩ : ℂ) = z := by simp [hP]
  have hP2 : P 2 = max T0 T1 := by simp [hP]
  have hPu : P ∈ upperHalf := by
    show 0 < P 2; rw [hP2]; exact lt_of_lt_of_le hT0 (le_max_left _ _)
  have hP0 := (chim base P hPu).2
    ⟨by rw [hPz]; exact hz0, (hh0 P (by rw [hP2]; exact le_max_left _ _)).le⟩
  have hP1 := (chim L1 P hPu).2
    ⟨by rw [hPz]; exact hz1, (hh1 P (by rw [hP2]; exact le_max_right _ _)).le⟩
  rw [hbase] at hP0
  rw [hL1] at hP1
  have hyu : poincareExt (G₀⁻¹ : SL2C) P ∈ upperHalf := poincareExt_mapsTo (G₀⁻¹).2 hPu
  have back : ∀ t : TetIdx D.toGluing D.pair 0, P ∈ tetTile D.stdForms D.g G₀ t →
      poincareExt (G₀⁻¹ : SL2C) P ∈ tetTile D.stdForms D.g 1 t := by
    intro t ht
    rw [mem_tetTile_poincareExt hβ G₀ 1 t hyu, mul_one, poincareExt_apply_inv G₀ hPu]
    exact ht
  exact ⟨_, back _ hP0, back _ hP1⟩

end QOU.Archimedean.IdealPoincareGlobalStep
