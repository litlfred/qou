/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.SimplyConnectedCocycle
import QOU.Core.EdgeLoopFree
import QOU.Core.IdealGluingCyclesMap
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedTetActive
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedTetTiling

/-!
# Poincaré's polyhedron theorem: the side and cycle relations present the holonomy group

Let `D` be a placed ideal gluing satisfying the hypotheses of Poincaré's theorem, `H` any group
with a homomorphism `φ : H → SL(2, ℂ)`, and `p i k ∈ H` lifts of the face pairings that satisfy
the side relations `p (partner x) = (p x)⁻¹` and the cycle relation of every edge. Then a closed
walk of face crossings has holonomy `1` in `H` as soon as its holonomy in `SL(2, ℂ)` is `1`; more
generally the holonomy in `H` of a walk depends only on the developed tetrahedron it ends in
(`placed_presentation`). For the group `H` with the pairings as generators and these relations
only, this is the presentation part of Poincaré's theorem.

* At a point `x ∈ ℍ³`, two developed tetrahedra through `x` are joined by crossings of faces
  through `x` (`placed_tet_tiling`), and the label in `H` of such a chain does not depend on the
  chain: this is where the cycle relations enter (`QOU.Core.EdgeLoopFree.eq_of_activeRel`,
  `placed_tet_active`).
* These labels form a locally constant cocycle on the tiling of `ℍ³`. Since `ℍ³` is simply
  connected, they are differences of labels of the tetrahedra (`exists_label_of_cocycle`), and
  the label of the end of a walk is the holonomy of the walk.

Archimedean step: T3 placed_presentation

-- Ref: [ratcliffe] §11.2 (Poincaré's fundamental polyhedron theorem, the presentation);
-- [epstein-petronio1994]; [maskit1971]
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.EdgeLoopFree
open QOU.Core.QuaternionPoincare QOU.Core.DevelopedTets
open QOU.Core.GeodesicHermitianMobius
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **The holonomy of a walk in any group with the side and cycle relations depends only on the
developed tetrahedron in which it ends.** -/
theorem placed_presentation {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.Conditions)
    {H : Type*} [Group H] (φ : H →* SL2C) (p : Fin n → Fin 4 → H)
    (hφ : ∀ i k, φ (p i k) = D.pair i k)
    (hpp : ∀ i k, p (D.partner i k).1 (D.partner i k).2 = (p i k)⁻¹)
    (hcyc : ∀ f : Flag n, f.2.1 ≠ f.2.2 → ∃ N, 0 < N ∧ D.toGluing.next^[N] f = f ∧
      (∀ m, 0 < m → m < N → D.toGluing.next^[m] f ≠ f) ∧
        cycleHol D.toGluing (fun x => p x.1 x.2) f N = 1)
    {i : Fin n} {h h' : H} (hr : Reach D.toGluing p 0 i h) (hr' : Reach D.toGluing p 0 i h')
    (e : φ h = φ h') : h = h' := by
  have hwf := hC.wellFormed
  have hpp' := hC.pair_partner
  let J := TetIdx D.toGluing D.pair 0
  let X := (upperHalf : Set (Fin 3 → ℝ))
  -- the crossing of a labelled tetrahedron, seen from the tile `j`
  have cross : ∀ (j : J) (s : Fin n × H) (t : J) (f : Fin 4), t.1 = (s.1, j.1.2 * φ s.2) →
      (tetCross t f).1 = ((hCross D.toGluing p s f).1,
        j.1.2 * φ (hCross D.toGluing p s f).2) := by
    rintro j s ⟨t, ht⟩ f rfl
    simp only [tetCross, hCross, map_mul, map_inv, hφ, mul_assoc]
  -- active faces at `x`, for labels relative to the tile `j`
  let Act : X → J → Fin n × H → Fin 4 → Prop := fun x j s f =>
    ∃ t : J, t.1 = (s.1, j.1.2 * φ s.2) ∧ x ∈ D.devTile t ∧ x ∈ D.devTile (tetCross t f)
  have hAct : ∀ x j, ActiveFaces D.toGluing p (Act x j) := by
    intro x j
    refine ⟨?_, ?_, ?_⟩
    · rintro s k ⟨t, ht, h1, h2⟩
      refine ⟨tetCross t k, cross j s t k ht, h2, ?_⟩
      have h3 : (D.partner s.1 k).2 = (D.partner t.1.1 k).2 := by rw [ht]
      rw [h3, tetCross_back hwf hpp']; exact h1
    · rintro s k l ⟨t, ht, h1, h2⟩ ⟨t', ht', -, h3⟩ hkl
      obtain rfl : t = t' := Subtype.ext (ht.trans ht'.symm)
      refine ⟨tetCross t k, cross j s t k ht, h2, ?_⟩
      have h4 : D.perm s.1 k l = D.perm t.1.1 k l := by rw [ht]
      rw [h4]
      exact (placed_tet_active D hC.toEdgeConditions x.1 t h1).2 k l hkl h2 h3
    · rintro s a b c ⟨t, ht, h1, h2⟩ ⟨t', ht', -, h3⟩ ⟨t'', ht'', -, h4⟩
      obtain rfl : t = t' := Subtype.ext (ht.trans ht'.symm)
      obtain rfl : t = t'' := Subtype.ext (ht.trans ht''.symm)
      exact (placed_tet_active D hC.toEdgeConditions x.1 t h1).1 a b c h2 h3 h4
  -- `w` is the label of a chain from `j` to `k` at `x`
  let P : X → J → J → H → Prop := fun x j k w =>
    k.1.2 = j.1.2 * φ w ∧ ActiveRel D.toGluing p (Act x j) (j.1.1, 1) (k.1.1, w)
  have uniq : ∀ x j k w w', P x j k w → P x j k w' → w = w' := by
    rintro x j k w w' ⟨h1, h2⟩ ⟨h3, h4⟩
    have h5 := eq_of_activeRel hwf hpp hcyc (hAct x j)
      (Relation.EqvGen.trans _ _ _ (Relation.EqvGen.symm _ _ h2) h4) rfl (by
        rintro f ⟨t, ht, h⟩
        refine ⟨t, ht.trans ?_, h⟩
        change (k.1.1, j.1.2 * φ w) = (k.1.1, j.1.2 * φ w')
        rw [← h1, ← h3])
    exact congrArg Prod.snd h5
  -- moving a chain to a chain seen from another tile
  have move : ∀ x (i j : J) (w : H), j.1.2 = i.1.2 * φ w → ∀ s s',
      ActiveRel D.toGluing p (Act x j) s s' →
      ActiveRel D.toGluing p (Act x i) (s.1, w * s.2) (s'.1, w * s'.2) := by
    intro x i j w hw s s' h
    induction h with
    | rel a b h =>
      obtain ⟨k, ⟨t, ht, h1⟩, rfl⟩ := h
      refine Relation.EqvGen.rel _ _ ⟨k, ⟨t, ?_, h1⟩, ?_⟩
      · rw [ht, hw, map_mul, mul_assoc]
      · simp only [hCross, mul_assoc]
    | refl => exact Relation.EqvGen.refl _
    | symm _ _ _ ih => exact Relation.EqvGen.symm _ _ ih
    | trans _ _ _ _ _ ih₁ ih₂ => exact Relation.EqvGen.trans _ _ _ ih₁ ih₂
  have Ptrans : ∀ x i j k w w', P x i j w → P x j k w' → P x i k (w * w') := by
    rintro x i j k w w' ⟨h1, h2⟩ ⟨h3, h4⟩
    refine ⟨by rw [h3, h1, map_mul, mul_assoc], Relation.EqvGen.trans _ _ _ h2 ?_⟩
    have := move x i j w h1 _ _ h4
    rwa [mul_one] at this
  have Psymm : ∀ x j k w, P x j k w → P x k j w⁻¹ := by
    rintro x j k w ⟨h1, h2⟩
    have h3 : j.1.2 = k.1.2 * φ w⁻¹ := by rw [h1, map_inv, mul_inv_cancel_right]
    refine ⟨h3, Relation.EqvGen.symm _ _ ?_⟩
    have := move x k j w⁻¹ h3 _ _ h2
    rwa [mul_one, inv_mul_cancel] at this
  have Pstep : ∀ x (j : J) f, x ∈ D.devTile j → x ∈ D.devTile (tetCross j f) →
      P x j (tetCross j f) (p j.1.1 f)⁻¹ := by
    intro x j f h1 h2
    refine ⟨by rw [map_inv, hφ]; rfl, Relation.EqvGen.rel _ _
      ⟨f, ⟨j, by rw [map_one, mul_one], h1, h2⟩, by simp [hCross, tetCross]⟩⟩
  letI : TopologicalSpace J := ⊥
  haveI : DiscreteTopology J := ⟨rfl⟩
  obtain ⟨⟨hinj, hsurj⟩, -, -⟩ := placed_tet_tiling D hC
  -- two tiles through a point are glued there
  have glued : ∀ x (j k : J), x ∈ D.devTile j → x ∈ D.devTile k → D.devRel x j k := by
    intro x j k hj hk
    have h1 : (Quotient.mk (devSetoid D.devTile D.devRel) ⟨(j, x), hj⟩) =
        Quotient.mk (devSetoid D.devTile D.devRel) ⟨(k, x), hk⟩ := hinj rfl
    have h2 : ∀ a b : TilePt D.devTile, Relation.EqvGen (tileRel D.devTile D.devRel) a b →
        a.1.2 = b.1.2 ∧ D.devRel a.1.2 a.1.1 b.1.1 := by
      intro a b h
      induction h with
      | rel _ _ h => exact h
      | refl => exact ⟨rfl, Relation.EqvGen.refl _⟩
      | symm a b _ ih => exact ⟨ih.1.symm, ih.1 ▸ Relation.EqvGen.symm _ _ ih.2⟩
      | trans a b c _ _ ih₁ ih₂ =>
        refine ⟨ih₁.1.trans ih₂.1, Relation.EqvGen.trans _ _ _ ih₁.2 ?_⟩
        rw [ih₁.1]; exact ih₂.2
    exact (h2 _ _ (Quotient.exact h1)).2
  have Pex : ∀ x (j k : J), x ∈ D.devTile j → x ∈ D.devTile k → ∃ w, P x j k w := by
    intro x j k hj hk
    have h := glued x j k hj hk
    clear hj hk
    induction h with
    | rel a b h => obtain ⟨h1, h2, f, rfl⟩ := h; exact ⟨_, Pstep x a f h1 h2⟩
    | refl a => exact ⟨1, by rw [map_one, mul_one], Relation.EqvGen.refl _⟩
    | symm _ _ _ ih => obtain ⟨w, hw⟩ := ih; exact ⟨_, Psymm _ _ _ _ hw⟩
    | trans _ _ _ _ _ ih₁ ih₂ =>
      obtain ⟨w, hw⟩ := ih₁
      obtain ⟨w', hw'⟩ := ih₂
      exact ⟨_, Ptrans _ _ _ _ _ _ hw hw'⟩
  have Pall : ∀ x (j k : J), ∃ w, x ∈ D.devTile j → x ∈ D.devTile k → P x j k w := by
    intro x j k
    by_cases h : x ∈ D.devTile j ∧ x ∈ D.devTile k
    · obtain ⟨w, hw⟩ := Pex x j k h.1 h.2; exact ⟨w, fun _ _ => hw⟩
    · exact ⟨1, fun h1 h2 => absurd ⟨h1, h2⟩ h⟩
  choose lab hlab using Pall
  -- every point is in a tile
  have hcov : ∀ x : X, ∃ j, x ∈ D.devTile j := by
    intro x
    obtain ⟨a, ha⟩ := hsurj x
    obtain ⟨⟨⟨j, y⟩, hy⟩, rfl⟩ := Quotient.exists_rep a
    exact ⟨j, ha ▸ hy⟩
  -- the tiles near `x` pass through `x`, and labels at nearby points agree
  have star : ∀ x : X, ∃ U, IsOpen U ∧ x ∈ U ∧ ∀ y ∈ U, ∀ k, y ∈ D.devTile k → x ∈ D.devTile k ∧
      ∀ k', y ∈ D.devTile k' → lab y k k' = lab x k k' := by
    intro x
    obtain ⟨j, hj⟩ := hcov x
    obtain ⟨St, U, hUo, hxU, h1, h2, -, h4, -⟩ := placed_tet_star D hC.toEdgeConditions j x.1 hj
    have near : ∀ y : X, y.1 ∈ U → ∀ k : J, y ∈ D.devTile k → x ∈ D.devTile k := by
      intro y hy k hk
      obtain ⟨k₀, hk₀, hyk⟩ := Set.mem_iUnion₂.mp (h2 hy)
      exact h1 k (h4 k₀ hk₀ y.1 hy hyk k (glued y k₀ k hyk hk))
    refine ⟨Subtype.val ⁻¹' U, hUo.preimage continuous_subtype_val, hxU, fun y hy k hk =>
      ⟨near y hy k hk, fun k' hk' => ?_⟩⟩
    refine uniq x k k' _ _ ?_ (hlab x k k' (near y hy k hk) (near y hy k' hk'))
    obtain ⟨h5, h6⟩ := hlab y k k' hk hk'
    refine ⟨h5, ?_⟩
    generalize ((k.1.1, 1) : Fin n × H) = a, ((k'.1.1, lab y k k') : Fin n × H) = b at h6 ⊢
    refine Relation.EqvGen.mono ?_ _ _ h6
    rintro a b ⟨f, ⟨t, ht, h7, h8⟩, rfl⟩
    exact ⟨f, ⟨t, ht, near y hy _ h7, near y hy _ h8⟩, rfl⟩
  -- `ℍ³` is simply connected
  have hUo : IsOpen (upperHalf : Set (Fin 3 → ℝ)) := isOpen_lt continuous_const (continuous_apply 2)
  haveI : LocallyPathConnectedSpace X := hUo.locPathConnectedSpace
  have hconv : Convex ℝ (upperHalf : Set (Fin 3 → ℝ)) :=
    convex_halfSpace_gt (LinearMap.isLinear (LinearMap.proj (2 : Fin 3))) 0
  haveI : ContractibleSpace X :=
    hconv.contractibleSpace ⟨![0, 0, 1], by
      show (0 : ℝ) < ![(0 : ℝ), 0, 1] 2
      simp⟩
  obtain ⟨L, hL⟩ := exists_label_of_cocycle D.devTile (fun j => ((placed_tet_connected D hC.toEdgeConditions).1 j).2)
    hcov lab (fun x i j k hi hj hk => uniq x i k _ _
      (Ptrans x i j k _ _ (hlab x i j hi hj) (hlab x j k hj hk)) (hlab x i k hi hk)) star
  -- the label of the end of a walk is its holonomy
  have walk : ∀ i h, Reach D.toGluing p 0 i h → ∀ t : J, t.1 = (i, φ h) →
      L t = L ⟨(0, 1), Reach.base⟩ * h := by
    intro i h hr
    induction hr with
    | base =>
      intro t ht
      rw [mul_one]; congr 1; exact Subtype.ext (by rw [ht, map_one])
    | @step i h k hr ih =>
      intro t ht
      have hr1 : Reach D.toGluing D.pair 0 i (φ h) := by
        have := hr.map φ
        simp only [hφ] at this
        exact this
      set s : J := ⟨(i, φ h), hr1⟩ with hs
      obtain rfl : t = tetCross s k := Subtype.ext (by
        rw [ht, map_mul, map_inv, hφ]; rfl)
      obtain ⟨y, hy1, hy2⟩ := placed_tet_share D hC.toEdgeConditions s k
      let x : X := ⟨y, hy1.1⟩
      have hl : lab x s (tetCross s k) = (p i k)⁻¹ :=
        uniq x s _ _ _ (hlab x s _ hy1 hy2) (Pstep x s k hy1 hy2)
      rw [hL x s (tetCross s k) hy1 hy2, hl, ih s rfl, mul_assoc]
  have hr1 : Reach D.toGluing D.pair 0 i (φ h) := by
    have := hr.map φ
    simp only [hφ] at this
    exact this
  exact mul_left_cancel ((walk i h hr ⟨(i, φ h), hr1⟩ rfl).symm.trans
    (walk i h' hr' ⟨(i, φ h), hr1⟩ (congrArg (Prod.mk i) e)))

end QOU.Archimedean.IdealPoincareGlobalStep
