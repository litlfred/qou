/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspLinkTiles
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.TriangleEdgeStarSide

/-!
# The local star of the developed cusp link at an inner point of an edge

Let `x` lie strictly inside the edge `PQ` of a tile `j` (the edge opposite the corner `k`,
`(P, Q) = linkEdge m k`; the side function of `PQ` vanishes at `x`, the other two are
positive). The tile `j'` across the face `k` is the triangle `Q P C'`
(`QOU.Core.CuspLinkTiles.linkTile_cross_eq`). Both are positively oriented. Then the star
of the covering theorem at `x` is `{j, j'}`: a disc round `x` lies in their union
(`tri_edge_star_side`); on it the two tiles meet only on the line `PQ`, where one face
crossing glues them; and no other tile is glued to them there, because the disc misses the
other sides of both (`QOU.Core.CuspLinkTiles.not_mem_linkTile_cross_other`).

Archimedean step: T3 cuspLink_star_edge

-- Ref: [ratcliffe] §11.2 (local finiteness at a side); [epstein-petronio1994]
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open QOU.Core.IdealGluingCombinatorics QOU.Core.PlacedTetSides QOU.Core.QuaternionPoincare
open QOU.Core.PlaneTriangle QOU.Core.CuspLinkTiles

/-- **The star at an inner point of an edge** is the two tiles on that edge, on a disc. -/
theorem cuspLink_star_edge {n : ℕ} {G : Gluing n} {pair : Fin n → Fin 4 → SL2C}
    {c₀ : Fin n × Fin 4} (W : Fin n × Fin 4 → ℂ × ℂ) (g₀ : SL2C) (hwf : G.WellFormed)
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    (hpv : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (pair i k) (W (i, x)) =
      d • W ((G.partner i k).1, G.perm i k x))
    (j : LinkIdx G pair c₀) (k : Fin 4) (hk : k ≠ j.1.1.2)
    (ho : 0 < cross (linkVertex W g₀ j (linkEdge j.1.1.2 k).2 -
        linkVertex W g₀ j (linkEdge j.1.1.2 k).1)
      (linkVertex W g₀ j k - linkVertex W g₀ j (linkEdge j.1.1.2 k).1))
    (ho' : 0 < cross (linkVertex W g₀ j (linkEdge j.1.1.2 k).1 -
        linkVertex W g₀ j (linkEdge j.1.1.2 k).2)
      (linkVertex W g₀ (linkCross j k hk) (G.perm j.1.1.1 k k) -
        linkVertex W g₀ j (linkEdge j.1.1.2 k).2))
    {x : ℂ}
    (hx0 : cross (linkVertex W g₀ j (linkEdge j.1.1.2 k).2 -
        linkVertex W g₀ j (linkEdge j.1.1.2 k).1) (x - linkVertex W g₀ j (linkEdge j.1.1.2 k).1)
      = 0)
    (hx1 : 0 < cross (linkVertex W g₀ j k - linkVertex W g₀ j (linkEdge j.1.1.2 k).2)
      (x - linkVertex W g₀ j (linkEdge j.1.1.2 k).2))
    (hx2 : 0 < cross (linkVertex W g₀ j (linkEdge j.1.1.2 k).1 - linkVertex W g₀ j k)
      (x - linkVertex W g₀ j k)) :
    ∃ St : Finset (LinkIdx G pair c₀), ∃ r > 0, (∀ k ∈ St, x ∈ linkTile W g₀ k) ∧
      (Metric.ball x r ⊆ ⋃ k ∈ St, linkTile W g₀ k) ∧
      (∀ k ∈ St, ∀ k' ∈ St, ∀ y ∈ Metric.ball x r, y ∈ linkTile W g₀ k →
        y ∈ linkTile W g₀ k' → linkRel W g₀ y k k') ∧
      (∀ k ∈ St, ∀ y ∈ Metric.ball x r, y ∈ linkTile W g₀ k →
        ∀ k', linkRel W g₀ y k k' → k' ∈ St) ∧
      (∀ k ∈ St, linkRel W g₀ x j k) := by
  set P := linkVertex W g₀ j (linkEdge j.1.1.2 k).1 with hP
  set Q := linkVertex W g₀ j (linkEdge j.1.1.2 k).2 with hQ
  set C := linkVertex W g₀ j k with hC
  set j' := linkCross j k hk with hj'
  set C' := linkVertex W g₀ j' (G.perm j.1.1.1 k k) with hC'
  have hτ : linkTile W g₀ j = tri P Q C := linkTile_eq_edge W g₀ j k hk
  have hτ' : linkTile W g₀ j' = tri Q P C' := linkTile_cross_eq W g₀ hwf j k hk (hpv _ k)
  obtain ⟨-, r, hr, hcov, hstr⟩ := tri_edge_star_side ho ho' hx0 hx1 hx2
  have hxr : x ∈ Metric.ball x r := Metric.mem_ball_self hr
  have hswap : ∀ z, cross (P - Q) (z - Q) = -cross (Q - P) (z - P) := by
    intro z; simp only [cross, Complex.sub_re, Complex.sub_im]; ring
  have hxj : x ∈ linkTile W g₀ j := by rw [hτ]; exact ⟨hx0.ge, hx1.le, hx2.le⟩
  have hxj' : x ∈ linkTile W g₀ j' := by
    rw [hτ']; exact ⟨by rw [hswap, hx0, neg_zero], (hstr x hxr).2.1.le, (hstr x hxr).2.2.le⟩
  -- the two tiles are different: the corner `C` of `j` is not in `j'`
  have hne : j ≠ j' := by
    intro h
    have hCj : C ∈ linkTile W g₀ j := by
      rw [hτ]
      refine ⟨ho.le, le_of_eq ?_, le_of_eq ?_⟩ <;>
        simp only [cross, sub_self, Complex.zero_re, Complex.zero_im] <;> ring
    rw [h] at hCj
    exact not_mem_linkTile_cross W g₀ hwf j k hk (hpv _ k) ho hCj
  -- the only neighbour of `j` containing a point of the disc is `j'`, and conversely
  have nbj : ∀ y ∈ Metric.ball x r, ∀ k'' (hk'' : k'' ≠ j.1.1.2),
      y ∈ linkTile W g₀ (linkCross j k'' hk'') → linkCross j k'' hk'' = j' := by
    intro y hy k'' hk'' hyin
    by_contra hcon
    have hk2 : k'' ≠ k := fun h => hcon (by subst h; rfl)
    exact not_mem_linkTile_cross_other W g₀ hwf hpv j k hk (hstr y hy).1.1 (hstr y hy).1.2
      k'' hk'' hk2 hyin
  have hedge := linkCross_edge W g₀ hwf j k hk (hpv _ k)
  have hwf' := hwf
  obtain ⟨-, -, hopp, hinv, -⟩ := hwf'
  have hinj : Function.Injective (G.perm j.1.1.1 k) := fun a b h => by
    rw [← hinv j.1.1.1 k a, ← hinv j.1.1.1 k b, h]
  have hkb : (G.partner j.1.1.1 k).2 ≠ j'.1.1.2 := by
    rw [← hopp]; exact fun h => hk (hinj h)
  have hback : linkCross j' (G.partner j.1.1.1 k).2 hkb = j := linkCross_back hwf hpp j k hk hkb
  have hC'eq : linkVertex W g₀ j' (G.partner j.1.1.1 k).2 = C' := by rw [hC', ← hopp]
  have nbj' : ∀ y ∈ Metric.ball x r, ∀ k'' (hk'' : k'' ≠ j'.1.1.2),
      y ∈ linkTile W g₀ (linkCross j' k'' hk'') → linkCross j' k'' hk'' = j := by
    intro y hy k'' hk'' hyin
    by_contra hcon
    have hk2 : k'' ≠ (G.partner j.1.1.1 k).2 := fun h => hcon (by subst h; exact hback)
    refine not_mem_linkTile_cross_other W g₀ hwf hpv j' (G.partner j.1.1.1 k).2 hkb ?_ ?_
      k'' hk'' hk2 hyin
    · rw [hedge.2, hC'eq]; exact (hstr y hy).2.1
    · rw [hedge.1, hC'eq]; exact (hstr y hy).2.2
  refine ⟨Finset.cons j {j'} (by simpa using hne), r, hr, ?_, ?_, ?_, ?_, ?_⟩
  · intro k₁ hk₁
    rcases Finset.mem_cons.mp hk₁ with rfl | hk₁
    · exact hxj
    · rw [Finset.mem_singleton.mp hk₁]; exact hxj'
  · intro y hy
    rcases hcov hy with h | h
    · exact Set.mem_biUnion (Finset.mem_cons_self _ _) (hτ ▸ h)
    · exact Set.mem_biUnion (Finset.mem_cons.mpr (Or.inr (Finset.mem_singleton_self _)))
        (hτ' ▸ h)
  · intro k₁ hk₁ k₂ hk₂ y _ hy1 hy2
    rcases Finset.mem_cons.mp hk₁ with rfl | hk₁ <;>
      rcases Finset.mem_cons.mp hk₂ with rfl | hk₂
    · exact Relation.EqvGen.refl _
    · rw [Finset.mem_singleton.mp hk₂] at hy2 ⊢
      exact Relation.EqvGen.rel _ _ ⟨hy1, hy2, k, hk, rfl⟩
    · rw [Finset.mem_singleton.mp hk₁] at hy1 ⊢
      exact Relation.EqvGen.symm _ _ (Relation.EqvGen.rel _ _ ⟨hy2, hy1, k, hk, rfl⟩)
    · rw [Finset.mem_singleton.mp hk₁, Finset.mem_singleton.mp hk₂]
      exact Relation.EqvGen.refl _
  · intro k₁ hk₁ y hy _ k' hrel
    have hmem : ∀ a b, linkStep W g₀ y a b →
        (a ∈ Finset.cons j {j'} (by simpa using hne) ↔ b ∈ Finset.cons j {j'} (by simpa using hne)) := by
      intro a b hab
      simp only [Finset.mem_cons, Finset.mem_singleton]
      obtain ⟨hya, hyb, kk, hkk, hb⟩ := hab
      obtain ⟨kk', hkk', ha⟩ := linkStep_back W g₀ hwf hpp ⟨hya, hyb, kk, hkk, hb⟩
      constructor
      · rintro (rfl | rfl)
        · right; rw [hb]; exact nbj y hy kk hkk (hb ▸ hyb)
        · left; rw [hb]; exact nbj' y hy kk hkk (hb ▸ hyb)
      · rintro (rfl | rfl)
        · right; rw [ha]; exact nbj y hy kk' hkk' (ha ▸ hya)
        · left; rw [ha]; exact nbj' y hy kk' hkk' (ha ▸ hya)
    exact (eqvGen_iff_of_step hmem hrel).mp hk₁
  · intro k₁ hk₁
    rcases Finset.mem_cons.mp hk₁ with rfl | hk₁
    · exact Relation.EqvGen.refl _
    · rw [Finset.mem_singleton.mp hk₁]
      exact Relation.EqvGen.rel _ _ ⟨hxj, hxj', k, hk, rfl⟩

end QOU.Archimedean.IdealPoincareGlobalStep
