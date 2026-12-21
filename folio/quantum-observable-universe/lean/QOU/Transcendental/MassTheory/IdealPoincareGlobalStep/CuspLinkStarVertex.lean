/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspLinkTiles
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.TriangleVertexStar

/-!
# The local star of the developed cusp link at a vertex

Round a vertex `v` of the developed cusp link the tiles `j 0, …, j (N − 1)` follow each other
by face crossings (`j (s + 1)` is across a face of `j s`, and `j N = j 0`); the tile `j s` is
the triangle `v, p s, p (s + 1)`, and the points `p s` turn round `v` by angles in `(0, π)`
adding up to `2π` (the polar data of `tri_vertex_star`). Every face of `j s` either leads to
another tile of the ring or is the far side `p s p (s + 1)`, whose crossing misses every point
strictly on the near side of it.

Then the star of the covering theorem at `v` is the ring: a disc round `v` lies in its
union; on the disc, two tiles of the ring that share a point are glued at it (through `v`
when the point is `v`, by one face crossing otherwise); and no tile outside the ring is
glued to them there, because the disc lies strictly inside every far side.

Archimedean step: T3 cuspLink_star_vertex

-- Ref: [ratcliffe] §11.2 (local finiteness at a vertex; the cycle condition);
--   [thurston1978] Ch. 4
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open QOU.Core.IdealGluingCombinatorics QOU.Core.PlacedTetSides QOU.Core.QuaternionPoincare
open QOU.Core.PlaneTriangle QOU.Core.CuspLinkTiles Real

/-- **The star at a vertex of the cusp link** is the ring of tiles round it, on a disc. -/
theorem cuspLink_star_vertex {n : ℕ} {G : Gluing n} {pair : Fin n → Fin 4 → SL2C}
    {c₀ : Fin n × Fin 4} (W : Fin n × Fin 4 → ℂ × ℂ) (g₀ : SL2C) (hwf : G.WellFormed)
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    {N : ℕ} (hN : 0 < N) (v : ℂ) (ρ φ : ℕ → ℝ) (hρ : ∀ s, 0 < ρ s)
    (hmono : ∀ s < N, φ s < φ (s + 1)) (hlt : ∀ s < N, φ (s + 1) - φ s < π)
    (hsum : φ N = φ 0 + 2 * π) (p : ℕ → ℂ)
    (hp : ∀ s, p s = v + (ρ s : ℂ) * ⟨Real.cos (φ s), Real.sin (φ s)⟩)
    (j : ℕ → LinkIdx G pair c₀)
    (hτ : ∀ s < N, linkTile W g₀ (j s) = tri v (p s) (p (s + 1)))
    (hnext : ∀ s < N, ∃ f, ∃ hf : f ≠ (j s).1.1.2, j (s + 1) = linkCross (j s) f hf)
    (hjN : j N = j 0)
    (hfaces : ∀ s < N, ∀ f (hf : f ≠ (j s).1.1.2), (∃ s' < N, linkCross (j s) f hf = j s') ∨
      ∀ y, 0 < cross (p (s + 1) - p s) (y - p s) → y ∉ linkTile W g₀ (linkCross (j s) f hf)) :
    ∃ St : Finset (LinkIdx G pair c₀), ∃ r > 0, (∀ k ∈ St, v ∈ linkTile W g₀ k) ∧
      (Metric.ball v r ⊆ ⋃ k ∈ St, linkTile W g₀ k) ∧
      (∀ k ∈ St, ∀ k' ∈ St, ∀ y ∈ Metric.ball v r, y ∈ linkTile W g₀ k →
        y ∈ linkTile W g₀ k' → linkRel W g₀ y k k') ∧
      (∀ k ∈ St, ∀ y ∈ Metric.ball v r, y ∈ linkTile W g₀ k →
        ∀ k', linkRel W g₀ y k k' → k' ∈ St) ∧
      (∀ k ∈ St, linkRel W g₀ v (j 0) k) := by
  obtain ⟨r, hr, hball⟩ := tri_vertex_star hN v ρ φ hρ hmono hlt hsum p hp
  have hfin : (Set.range fun s : Fin N => j s).Finite := Set.finite_range _
  set St := hfin.toFinset with hSt
  have hmem : ∀ k, k ∈ St ↔ ∃ s < N, j s = k := by
    intro k
    rw [hSt, Set.Finite.mem_toFinset]
    exact ⟨fun ⟨s, hs⟩ => ⟨s, s.2, hs⟩, fun ⟨s, hs, e⟩ => ⟨⟨s, hs⟩, e⟩⟩
  -- `v` is in every tile of the ring
  have hvt : ∀ s < N, v ∈ linkTile W g₀ (j s) := by
    intro s hs
    rw [hτ s hs]
    have hb := (hball v (Metric.mem_ball_self hr)).2.1 s hs
    refine ⟨le_of_eq ?_, hb.le, le_of_eq ?_⟩ <;>
      simp only [cross, sub_self, Complex.zero_re, Complex.zero_im] <;> ring
  -- all tiles of the ring are glued at `v`
  have hchain : ∀ s ≤ N, linkRel W g₀ v (j 0) (j s) := by
    intro s hs
    induction s with
    | zero => exact Relation.EqvGen.refl _
    | succ s ih =>
      obtain ⟨f, hf, he⟩ := hnext s (by omega)
      have hv1 : v ∈ linkTile W g₀ (j (s + 1)) := by
        rcases Nat.lt_or_ge (s + 1) N with h | h
        · exact hvt _ h
        · have : s + 1 = N := by omega
          rw [this, hjN]; exact hvt 0 hN
      exact Relation.EqvGen.trans _ _ _ (ih (by omega))
        (Relation.EqvGen.rel _ _ ⟨hvt s (by omega), hv1, f, hf, he⟩)
  have hglue_v : ∀ s < N, ∀ s' < N, linkRel W g₀ v (j s) (j s') := fun s hs s' hs' =>
    Relation.EqvGen.trans _ _ _ (Relation.EqvGen.symm _ _ (hchain s hs.le)) (hchain s' hs'.le)
  -- a step from a tile of the ring at a point of the disc stays in the ring
  have hstay : ∀ y ∈ Metric.ball v r, ∀ s < N, ∀ f (hf : f ≠ (j s).1.1.2),
      y ∈ linkTile W g₀ (linkCross (j s) f hf) → linkCross (j s) f hf ∈ St := by
    intro y hy s hs f hf hyin
    rcases hfaces s hs f hf with ⟨s', hs', he⟩ | hno
    · exact (hmem _).2 ⟨s', hs', he.symm⟩
    · exact absurd hyin (hno y ((hball y hy).2.1 s hs))
  refine ⟨St, r, hr, ?_, ?_, ?_, ?_, ?_⟩
  · intro k hk
    obtain ⟨s, hs, rfl⟩ := (hmem k).1 hk
    exact hvt s hs
  · intro y hy
    obtain ⟨s, hs, hys⟩ := (hball y hy).1
    exact Set.mem_biUnion ((hmem _).2 ⟨s, hs, rfl⟩) ((hτ s hs).symm ▸ hys)
  · intro k hk k' hk' y hy hyk hyk'
    obtain ⟨s, hs, rfl⟩ := (hmem k).1 hk
    obtain ⟨s', hs', rfl⟩ := (hmem k').1 hk'
    -- adjacent tiles are glued by one step; otherwise the point is `v`
    have adj : ∀ a < N, ∀ b < N, y ∈ linkTile W g₀ (j a) → y ∈ linkTile W g₀ (j b) →
        (b = a + 1 ∨ (a = 0 ∧ b = N - 1)) → linkRel W g₀ y (j a) (j b) := by
      intro a ha b hb hya hyb hab
      rcases hab with rfl | ⟨rfl, rfl⟩
      · obtain ⟨f, hf, he⟩ := hnext a ha
        exact Relation.EqvGen.rel _ _ ⟨hya, he ▸ hyb, f, hf, he⟩
      · obtain ⟨f, hf, he⟩ := hnext (N - 1) (by omega)
        have e : N - 1 + 1 = N := by omega
        rw [e, hjN] at he
        exact Relation.EqvGen.symm _ _ (Relation.EqvGen.rel _ _ ⟨hyb, he ▸ hya, f, hf, he⟩)
    have hv_case : y = v → linkRel W g₀ y (j s) (j s') := fun e => e ▸ hglue_v s hs s' hs'
    rcases lt_trichotomy s s' with hlt' | heq | hgt
    · rw [hτ s hs] at hyk; rw [hτ s' hs'] at hyk'
      rcases (hball y hy).2.2 s hs s' hs' hlt' hyk hyk' with e | ⟨e, -⟩ | ⟨e1, e2, -⟩
      · exact hv_case e
      · rw [← hτ s hs] at hyk; rw [← hτ s' hs'] at hyk'
        exact adj s hs s' hs' hyk hyk' (Or.inl e)
      · rw [← hτ s hs] at hyk; rw [← hτ s' hs'] at hyk'
        exact adj s hs s' hs' hyk hyk' (Or.inr ⟨e1, e2⟩)
    · subst heq; exact Relation.EqvGen.refl _
    · rw [hτ s hs] at hyk; rw [hτ s' hs'] at hyk'
      rcases (hball y hy).2.2 s' hs' s hs hgt hyk' hyk with e | ⟨e, -⟩ | ⟨e1, e2, -⟩
      · exact hv_case e
      · rw [← hτ s hs] at hyk; rw [← hτ s' hs'] at hyk'
        exact Relation.EqvGen.symm _ _ (adj s' hs' s hs hyk' hyk (Or.inl e))
      · rw [← hτ s hs] at hyk; rw [← hτ s' hs'] at hyk'
        exact Relation.EqvGen.symm _ _ (adj s' hs' s hs hyk' hyk (Or.inr ⟨e1, e2⟩))
  · intro k hk y hy _ k' hrel
    have hstep : ∀ a b, linkStep W g₀ y a b → (a ∈ St ↔ b ∈ St) := by
      intro a b hab
      obtain ⟨hya, hyb, f, hf, hb⟩ := hab
      obtain ⟨f', hf', ha⟩ := linkStep_back W g₀ hwf hpp ⟨hya, hyb, f, hf, hb⟩
      constructor
      · intro haS
        obtain ⟨s, hs, rfl⟩ := (hmem a).1 haS
        rw [hb]; exact hstay y hy s hs f hf (hb ▸ hyb)
      · intro hbS
        obtain ⟨s, hs, rfl⟩ := (hmem b).1 hbS
        rw [ha]; exact hstay y hy s hs f' hf' (ha ▸ hya)
    exact (eqvGen_iff_of_step hstep hrel).mp hk
  · intro k hk
    obtain ⟨s, hs, rfl⟩ := (hmem k).1 hk
    exact hchain s hs.le

end QOU.Archimedean.IdealPoincareGlobalStep
