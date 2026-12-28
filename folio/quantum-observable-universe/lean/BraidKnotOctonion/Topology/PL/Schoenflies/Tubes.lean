/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.Filled
import BraidKnotOctonion.Topology.PL.Schoenflies.Stack

set_option autoImplicit false

/-!
# Spheres built from tubes and horizontal faces

Levels `g 0 < g 1 < …` are given, and finitely many **tubes**. A tube is a drum between two consecutive levels: a lower disc `L i`,
an upper disc `U i` and a wall `W i` (`Tubes`). The walls of one layer are disjoint, and the discs are nested or apart.

`Tubes.isStandard`: a triangulated sphere that consists between the levels of the walls of some of the tubes is standard.

**Why.** Induction on the number of tubes. Take a disc of a tube at a level such that no wall goes through its interior. The sphere
contains this disc, or it does not meet its interior. In the second case the sphere can be cut along the disc
(`exists_cut_disc`), and both parts have fewer tubes. So suppose that all such discs are contained in the sphere. Start with an
innermost lower disc at the lowest level. Go up along its tube. If some tube starts inside the upper disc, continue with an
innermost one. Otherwise the upper disc is contained in the sphere too, and the sphere is this drum (`eq_of_drum`).
-/

namespace QOU.MathlibExt.PL

open Finset Shelling Topology

variable {ι : Type} {b : AffineBasis (Option (Option (Fin 2))) ℝ (Fin 3 → ℝ)} {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {g : ℕ → ℝ} {lv : ι → ℕ}
  {L U W γ δ : ι → Set (Fin 3 → ℝ)}

/-- The set `D` is a triangulated disc with the boundary `J`. -/
def IsTriDisc (D J : Set (Fin 3 → ℝ)) : Prop :=
  ∃ (T : Type) (_ : Fintype T) (_ : DecidableEq T) (Δ : Triangles T), Δ.TriDisc ∧ area ℝ Δ.P univ = D ∧
    edgeUnion ℝ (bd Δ.P univ) = J

/-- **A system of tubes** between consecutive levels. -/
structure Tubes (b : AffineBasis (Option (Option (Fin 2))) ℝ (Fin 3 → ℝ)) (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (g : ℕ → ℝ) (lv : ι → ℕ)
    (L U W γ δ : ι → Set (Fin 3 → ℝ)) : Prop where
  mono : StrictMono g
  drum : ∀ i, IsDrum b φ (g (lv i)) (g (lv i + 1)) (L i) (U i) (W i) (γ i) (δ i)
  discL : ∀ i, IsTriDisc (L i) (γ i)
  discU : ∀ i, IsTriDisc (U i) (δ i)
  closed : ∀ i, IsClosed (W i)
  conn : ∀ i, IsPreconnected {x ∈ W i | g (lv i) < φ x ∧ φ x < g (lv i + 1)}
  dense : ∀ i, W i ⊆ closure {x ∈ W i | g (lv i) < φ x ∧ φ x < g (lv i + 1)}
  disj : ∀ i j, i ≠ j → lv i = lv j → Disjoint (W i) (W j)
  nestL : ∀ i j, i ≠ j → lv i = lv j → (γ j ∩ L i).Nonempty → L j ⊂ L i
  nestU : ∀ i j, i ≠ j → lv i = lv j → (δ j ∩ U i).Nonempty → U j ⊆ U i
  nest : ∀ i j, lv i = lv j → U j ⊆ U i → L j ⊆ L i
  cross : ∀ i j, lv j = lv i + 1 → (γ j ∩ (U i \ δ i)).Nonempty → L j ⊆ U i
  inner : ∀ i j, lv j = lv i + 1 → L j ⊆ U i → Disjoint (δ i) (L j \ γ j)

/-- **A sphere that consists of walls of the tubes `I` and horizontal faces.** -/
structure Layered (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (g : ℕ → ℝ) (W γ δ : ι → Set (Fin 3 → ℝ)) {S : Type} [Fintype S] [DecidableEq S]
    (Q : Triangles S) (I : Finset ι) : Prop where
  sphere : Q.TriSphere
  off : ∀ x ∈ area ℝ Q.P univ, (∀ k, φ x ≠ g k) → ∃ i ∈ I, x ∈ W i
  wall : ∀ i ∈ I, W i ⊆ area ℝ Q.P univ
  opened : ∀ t, ∀ i ∈ I, Disjoint (openTri (Q.P t)) (γ i ∪ δ i)

namespace Tubes

variable (H : Tubes b φ g lv L U W γ δ)
include H

lemma level_cases {i : ι} {x : Fin 3 → ℝ} {k : ℕ} (hx : x ∈ W i) (hk : φ x = g k) :
    (k = lv i ∧ x ∈ γ i) ∨ (k = lv i + 1 ∧ x ∈ δ i) := by
  obtain ⟨h1, h2⟩ := (H.drum i).mem x hx
  rw [hk] at h1 h2
  have h1 := H.mono.le_iff_le.1 h1
  have h2 := H.mono.le_iff_le.1 h2
  rcases (show k = lv i ∨ k = lv i + 1 by omega) with rfl | rfl
  exacts [Or.inl ⟨rfl, ((H.drum i).bot x).2 ⟨hx, hk⟩⟩, Or.inr ⟨rfl, ((H.drum i).top x).2 ⟨hx, hk⟩⟩]

lemma γ_sub (i : ι) : γ i ⊆ W i := fun x hx => (((H.drum i).bot x).1 hx).1

lemma δ_sub (i : ι) : δ i ⊆ W i := fun x hx => (((H.drum i).top x).1 hx).1

lemma strict {i : ι} {x : Fin 3 → ℝ} (h1 : g (lv i) < φ x) (h2 : φ x < g (lv i + 1)) (k : ℕ) : φ x ≠ g k := fun h => by
  rw [h] at h1 h2
  have := H.mono.lt_iff_lt.1 h1
  have := H.mono.lt_iff_lt.1 h2
  omega

lemma γ_nonempty (i : ι) : (γ i).Nonempty := by
  obtain ⟨T, _, _, Δ, hΔ, -, h⟩ := H.discL i
  obtain ⟨e, he⟩ := hΔ.bdne
  rw [← h]
  exact ⟨e.1, Set.mem_iUnion₂.2 ⟨e, he, left_mem_segment ℝ _ _⟩⟩

lemma open_nonempty (i : ι) : {x ∈ W i | g (lv i) < φ x ∧ φ x < g (lv i + 1)}.Nonempty := by
  obtain ⟨x, hx⟩ := H.γ_nonempty i
  exact closure_nonempty_iff.1 ⟨x, H.dense i (H.γ_sub i hx)⟩

variable {S : Type} [Fintype S] [DecidableEq S] {Q : Triangles S} {I : Finset ι}

/-- Near a point of a level that is on no wall the sphere is flat. -/
lemma near (hQ : Layered φ g W γ δ Q I) {x : Fin 3 → ℝ} {k : ℕ} (hk : φ x = g k) (hx : ∀ i ∈ I, x ∉ W i) :
    ∀ᶠ y in 𝓝 x, y ∈ area ℝ Q.P univ → φ y = g k := by
  have cφ := φ.continuous_of_finiteDimensional
  have h1 : ∀ᶠ y in 𝓝 x, ∀ i ∈ I, y ∉ W i := by
    rw [Filter.eventually_all_finset]
    exact fun i hi => (H.closed i).isOpen_compl.mem_nhds (hx i hi)
  have h2 : ∀ᶠ y in 𝓝 x, φ y < g (k + 1) := cφ.continuousAt.eventually_lt_const (by rw [hk]; exact H.mono (Nat.lt_succ_self k))
  have h3 : ∀ᶠ y in 𝓝 x, ∀ k' < k, g k' < φ y := by
    have : ∀ᶠ y in 𝓝 x, ∀ k' ∈ Finset.range k, g k' < φ y := by
      rw [Filter.eventually_all_finset]
      exact fun k' hk' => cφ.continuousAt.eventually_const_lt (by rw [hk]; exact H.mono (Finset.mem_range.1 hk'))
    filter_upwards [this] with y hy k' hk' using hy k' (Finset.mem_range.2 hk')
  filter_upwards [h1, h2, h3] with y g1 g2 g3 hy
  by_contra hcon
  obtain ⟨k', hk'⟩ : ∃ k', φ y = g k' := by
    by_contra h
    push_neg at h
    obtain ⟨i, hi, h'⟩ := hQ.off y hy h
    exact g1 i hi h'
  rw [hk'] at g2 hcon
  have a1 := H.mono.lt_iff_lt.1 g2
  rcases (show k' = k ∨ k' < k by omega) with rfl | h
  · exact hcon rfl
  · exact lt_irrefl _ (hk' ▸ g3 k' h)

/-- A layered sphere has a tube. -/
lemma nonempty {e : Fin 3 → ℝ} (he : φ e = 1) (hQ : Layered φ g W γ δ Q I) : I.Nonempty := by
  by_contra h
  rw [not_nonempty_iff_eq_empty] at h
  subst h
  have lev : ∀ x ∈ area ℝ Q.P univ, ∃ k, φ x = g k := fun x hx => by
    by_contra h
    push_neg at h
    obtain ⟨i, hi, -⟩ := hQ.off x hx h
    exact notMem_empty i hi
  have hA : ∀ u, convexHull ℝ (Set.range (Q.P u)) ⊆ area ℝ Q.P univ := fun u =>
    Set.subset_biUnion_of_mem (u := fun j => convexHull ℝ (Set.range (Q.P j))) (mem_univ u)
  -- each triangle is at one level
  have one : ∀ t k l, φ (Q.P t k) = φ (Q.P t l) := by
    intro t k l
    obtain ⟨x, hx⟩ : ∃ x, x = Q.P t k := ⟨_, rfl⟩
    have hx' : x ∈ convexHull ℝ (Set.range (Q.P t)) := hx ▸ subset_convexHull ℝ _ ⟨k, rfl⟩
    obtain ⟨n, hn⟩ := lev x (hA t hx')
    have := Triangles.level_of_near (H.near hQ hn fun i hi => (notMem_empty i hi).elim) hx'
    exact (this _ (subset_convexHull ℝ _ ⟨k, rfl⟩)).trans (this _ (subset_convexHull ℝ _ ⟨l, rfl⟩)).symm
  obtain ⟨t₀, -⟩ := hQ.sphere.conn.1
  have hX := Set.toFinite {t | φ (Q.P t 0) = φ (Q.P t₀ 0)}
  have := hQ.sphere.conn.2 hX.toFinset (subset_univ _) ⟨t₀, hX.mem_toFinset.2 rfl⟩ fun u hu v _ ⟨k, l, h⟩ => by
    have h1 : Q.P u k = Q.P v (l + 1) := (Prod.ext_iff.1 h).1
    refine hX.mem_toFinset.2 ?_
    change φ (Q.P v 0) = _
    rw [one v 0 (l + 1), ← h1, one u k 0]
    exact hX.mem_toFinset.1 hu
  refine hQ.sphere.not_flat he (c := φ (Q.P t₀ 0)) fun t k => (one t k 0).trans ?_
  exact hX.mem_toFinset.1 (this ▸ mem_univ t)

/-- **Cutting off tubes.** Let the disc `D` at a level have its boundary on the sphere, and let no wall go through its interior. If the
sphere does not contain `D`, it is standard as soon as all spheres with fewer tubes are standard. -/
lemma filled_or_isStandard {e : Fin 3 → ℝ} (he : φ e = 1) (hQ : Layered φ g W γ δ Q I)
    (ih : ∀ (S' : Type) (_ : Fintype S') (_ : DecidableEq S') (Q' : Triangles S') (I' : Finset ι), I'.card < I.card →
      Layered φ g W γ δ Q' I' → IsStandard b (area ℝ Q'.P univ))
    {D J : Set (Fin 3 → ℝ)} (hD : IsTriDisc D J) {k : ℕ} (hk : ∀ x ∈ D, φ x = g k) (hJ : J ⊆ area ℝ Q.P univ)
    (hW : ∀ i ∈ I, Disjoint (W i) (D \ J)) (hJo : ∀ t, Disjoint (openTri (Q.P t)) J) :
    D ⊆ area ℝ Q.P univ ∨ IsStandard b (area ℝ Q.P univ) := by
  obtain ⟨T, _, _, Δ, hΔ, rfl, rfl⟩ := hD
  have hT : ∀ t, convexHull ℝ (Set.range (Δ.P t)) ⊆ area ℝ Δ.P univ := fun u =>
    Set.subset_biUnion_of_mem (u := fun j => convexHull ℝ (Set.range (Δ.P j))) (mem_univ u)
  rcases hQ.sphere.free_or_filled hΔ he (fun t l => hk _ (hT t (subset_convexHull ℝ _ ⟨l, rfl⟩))) hJo (fun x _ hx hxJ =>
      H.near hQ (hk x hx) fun i hi h => Set.disjoint_left.1 (hW i hi) h ⟨hx, hxJ⟩) with hfree | h
  swap
  · exact Or.inl h
  right
  obtain ⟨S₁, S₂, S₃, S₄, _, _, _, _, _, _, _, _, X, Y, Q₁, Q₂, dX, dY, hQ₁, hQ₂, hXY, hI, bX, bY, a₁, a₂, o₁, o₂⟩ :=
    hQ.sphere.exists_cut_disc hΔ hJ hfree
  have hJk : ∀ x ∈ edgeUnion ℝ (bd Δ.P univ), φ x = g k := fun x hx => hk x (hΔ.isBallPair.subset hx)
  -- each wall is on one side
  have side : ∀ i ∈ I, W i ⊆ area ℝ X.P univ ∨ W i ⊆ area ℝ Y.P univ := by
    intro i hi
    have hsub : {x ∈ W i | g (lv i) < φ x ∧ φ x < g (lv i + 1)} ⊆ area ℝ X.P univ ∪ area ℝ Y.P univ := fun x hx => by
      rw [hXY]; exact hQ.wall i hi hx.1
    have cl : ∀ {A : Set (Fin 3 → ℝ)}, IsClosed A → {x ∈ W i | g (lv i) < φ x ∧ φ x < g (lv i + 1)} ⊆ A → W i ⊆ A :=
      fun hA h => (H.dense i).trans (closure_minimal h hA)
    by_cases h1 : ({x ∈ W i | g (lv i) < φ x ∧ φ x < g (lv i + 1)} ∩ area ℝ X.P univ).Nonempty
    · by_cases h2 : ({x ∈ W i | g (lv i) < φ x ∧ φ x < g (lv i + 1)} ∩ area ℝ Y.P univ).Nonempty
      · obtain ⟨x, hx, hx'⟩ := isPreconnected_closed_iff.1 (H.conn i) _ _ (isClosed_area _ _) (isClosed_area _ _) hsub h1 h2
        exact (H.strict hx.2.1 hx.2.2 k (hJk x (hI hx'))).elim
      · exact Or.inl (cl (isClosed_area _ _) fun x hx => (hsub hx).resolve_right fun h => h2 ⟨x, hx, h⟩)
    · exact Or.inr (cl (isClosed_area _ _) fun x hx => (hsub hx).resolve_left fun h => h1 ⟨x, hx, h⟩)
  -- one of the two new spheres
  have half : ∀ (S' : Type) (_ : Fintype S') (_ : DecidableEq S') (Q' : Triangles S') (A B : Set (Fin 3 → ℝ)), Q'.TriSphere →
      A ∪ B = area ℝ Q.P univ → A ∩ B ⊆ edgeUnion ℝ (bd Δ.P univ) → (∀ i ∈ I, W i ⊆ A ∨ W i ⊆ B) →
      area ℝ Q'.P univ = A ∪ area ℝ Δ.P univ →
      (∀ t, (∃ u, openTri (Q'.P t) ⊆ openTri (Q.P u)) ∨ ∃ u, openTri (Q'.P t) ⊆ openTri (Δ.P u)) →
      ∃ I' ⊆ I, Layered φ g W γ δ Q' I' ∧ ∀ i ∈ I, i ∈ I' ↔ W i ⊆ A := by
    intro S' _ _ Q' A B hQ' hAB hI' hs hA' ho
    have hf : {i | i ∈ I ∧ W i ⊆ A}.Finite := I.finite_toSet.subset fun i hi => hi.1
    have mf : ∀ {i}, i ∈ hf.toFinset ↔ i ∈ I ∧ W i ⊆ A := fun {i} => hf.mem_toFinset
    refine ⟨hf.toFinset, fun i hi => (mf.1 hi).1, ⟨hQ', fun x hx hl => ?_, fun i hi => ?_, fun t i hi => ?_⟩,
      fun i hi => ⟨fun h => (mf.1 h).2, fun h => mf.2 ⟨hi, h⟩⟩⟩
    · rw [hA'] at hx
      have hxA := hx.resolve_right fun h => hl k (hk x h)
      obtain ⟨i, hi, hxi⟩ := hQ.off x (hAB ▸ Or.inl hxA) hl
      exact ⟨i, mf.2 ⟨hi, (hs i hi).resolve_right fun h => hl k (hJk x (hI' ⟨hxA, h hxi⟩))⟩, hxi⟩
    · rw [hA']; exact (mf.1 hi).2.trans Set.subset_union_left
    · rcases ho t with ⟨u, hu⟩ | ⟨u, hu⟩
      · exact (hQ.opened u i (mf.1 hi).1).mono_left hu
      · have h1 : openTri (Δ.P u) ⊆ area ℝ Δ.P univ \ edgeUnion ℝ (bd Δ.P univ) :=
          Set.subset_diff.2 ⟨(openTri_subset _).trans (hT u), Δ.openTri_disjoint_edgeUnion u fun e h => (mem_bd.1 h).1⟩
        exact ((hW i (mf.1 hi).1).symm.mono_left (hu.trans h1)).mono_right (Set.union_subset (H.γ_sub i) (H.δ_sub i))
  obtain ⟨I₁, i₁, l₁, m₁⟩ := half S₃ _ _ Q₁ _ _ hQ₁ hXY hI side a₁ o₁
  obtain ⟨I₂, i₂, l₂, m₂⟩ := half S₄ _ _ Q₂ _ _ hQ₂ (by rw [Set.union_comm]; exact hXY) (by rw [Set.inter_comm]; exact hI)
    (fun i hi => (side i hi).symm) a₂ o₂
  have no : ∀ i ∈ I₁, i ∉ I₂ := fun i h1 h2 => by
    obtain ⟨x, hx⟩ := H.open_nonempty i
    exact H.strict hx.2.1 hx.2.2 k (hJk x (hI ⟨(m₁ i (i₁ h1)).1 h1 hx.1, (m₂ i (i₂ h2)).1 h2 hx.1⟩))
  obtain ⟨p, hp⟩ := H.nonempty he l₁
  obtain ⟨q, hq⟩ := H.nonempty he l₂
  have s₁ := ih _ _ _ Q₁ I₁ (card_lt_card ⟨i₁, fun h => no q (h (i₂ hq)) hq⟩) l₁
  have s₂ := ih _ _ _ Q₂ I₂ (card_lt_card ⟨i₂, fun h => no p hp (h (i₁ hp))⟩) l₂
  rw [a₁] at s₁
  rw [a₂] at s₂
  rw [← hXY]
  have pX := dX.isBallPair
  have pY := dY.isBallPair
  rw [bX] at pX
  rw [bY] at pY
  exact s₁.surgery pX pY hΔ.isBallPair hI ((Set.inter_subset_inter_left _ (hXY ▸ Set.subset_union_left)).trans hfree)
    ((Set.inter_subset_inter_left _ (hXY ▸ Set.subset_union_right)).trans hfree) s₂

/-- The sphere is a drum when it contains a wall and the two discs of a tube. -/
lemma eq_drum {e : Fin 3 → ℝ} (he : φ e = 1) (hQ : Layered φ g W γ δ Q I) {i : ι} (hi : i ∈ I) (hL : L i ⊆ area ℝ Q.P univ)
    (hU : U i ⊆ area ℝ Q.P univ) (hWL : ∀ j ∈ I, Disjoint (W j) (L i \ γ i)) (hWU : ∀ j ∈ I, Disjoint (W j) (U i \ δ i)) :
    IsStandard b (area ℝ Q.P univ) := by
  have dr := H.drum i
  have cφ := φ.continuous_of_finiteDimensional
  have clos : ∀ {D J}, IsTriDisc D J → IsClosed D ∧ J ⊆ D ∧ D ⊆ closure (D \ J) ∧
      ∀ {c}, (∀ x ∈ D, φ x = c) → ∀ x ∈ D, x ∉ J → ∀ᶠ y in 𝓝 x, φ y = c → y ∈ D := by
    rintro D J ⟨T, _, _, Δ, hΔ, rfl, rfl⟩
    refine ⟨isClosed_area _ _, hΔ.isBallPair.subset, Δ.subset_closure_interior, fun hc x hx hxJ => ?_⟩
    exact area_nhds he (fun t k => hc _ (Set.mem_iUnion₂.2 ⟨t, mem_univ _, subset_convexHull ℝ _ ⟨k, rfl⟩⟩)) hΔ.simple hx hxJ
  obtain ⟨cL, sL, dL, nL⟩ := clos (H.discL i)
  obtain ⟨cU, sU, dU, nU⟩ := clos (H.discU i)
  have hst := dr.lt
  have key := hQ.sphere.eq_of_drum (B := L i ∪ U i ∪ W i) (γ := γ i) (δ := δ i) (φ := φ) hst ((cL.union cU).union (H.closed i))
    (Set.union_subset (Set.union_subset hL hU) (hQ.wall i hi)) (fun x hx => dr.levL x (sL hx)) (fun x hx => dr.levM x (sU hx))
    (fun t => hQ.opened t i hi) ?_ ?_ ?_ ?_ ?_ ?_
  · rw [key]; exact dr.std
  · rintro x hx hxJ
    rw [Set.mem_union, not_or] at hxJ
    by_cases hxL : x ∈ L i
    · filter_upwards [H.near hQ (dr.levL x hxL) fun j hj h => Set.disjoint_left.1 (hWL j hj) h ⟨hxL, hxJ.1⟩,
        nL dr.levL x hxL hxJ.1] with y h1 h2 h3 using Or.inl (Or.inl (h2 (h1 h3)))
    by_cases hxU : x ∈ U i
    · filter_upwards [H.near hQ (dr.levM x hxU) fun j hj h => Set.disjoint_left.1 (hWU j hj) h ⟨hxU, hxJ.2⟩,
        nU dr.levM x hxU hxJ.2] with y h1 h2 h3 using Or.inl (Or.inr (h2 (h1 h3)))
    have hxW : x ∈ W i := hx.resolve_left fun h => h.elim hxL hxU
    obtain ⟨h1, h2⟩ := dr.mem x hxW
    have h1 := h1.lt_of_ne fun h => hxJ.1 ((dr.bot x).2 ⟨hxW, h.symm⟩)
    have h2 := h2.lt_of_ne fun h => hxJ.2 ((dr.top x).2 ⟨hxW, h⟩)
    have h3 : ∀ᶠ y in 𝓝 x, ∀ j ∈ I, j ≠ i → y ∉ W j := by
      rw [Filter.eventually_all_finset]
      intro j hj
      by_cases hji : j = i
      · exact Filter.Eventually.of_forall fun _ h => (h hji).elim
      have hxj : x ∉ W j := fun h => by
        obtain ⟨h3, h4⟩ := (H.drum j).mem x h
        have a1 := H.mono.lt_iff_lt.1 (h3.trans_lt h2)
        have a2 := H.mono.lt_iff_lt.1 (h1.trans_le h4)
        exact Set.disjoint_left.1 (H.disj j i hji (by omega)) h hxW
      filter_upwards [(H.closed j).isOpen_compl.mem_nhds hxj] with y hy _ using hy
    filter_upwards [h3, cφ.continuousAt.eventually_const_lt h1, cφ.continuousAt.eventually_lt_const h2] with y g1 g2 g3 hy
    obtain ⟨j, hj, hyj⟩ := hQ.off y hy (H.strict g2 g3)
    by_cases hji : j = i
    · exact Or.inr (hji ▸ hyj)
    · exact (g1 j hj hji hyj).elim
  · intro x hx; refine closure_mono ?_ (dL (sL hx)); exact fun y hy => ⟨⟨Or.inl (Or.inl hy.1), hy.2⟩, dr.levL y hy.1⟩
  · intro x hx; refine closure_mono ?_ (H.dense i (H.γ_sub i hx)); exact fun y hy => ⟨Or.inr hy.1, hy.2.1.ne', hy.2.2.ne⟩
  · intro x hx; refine closure_mono ?_ (dU (sU hx)); exact fun y hy => ⟨⟨Or.inl (Or.inr hy.1), hy.2⟩, dr.levM y hy.1⟩
  · intro x hx; refine closure_mono ?_ (H.dense i (H.δ_sub i hx)); exact fun y hy => ⟨Or.inr hy.1, hy.2.1.ne', hy.2.2.ne⟩
  · obtain ⟨x, hx⟩ := H.open_nonempty i
    exact ⟨x, Or.inr hx.1, fun h => h.elim (fun h => hx.2.1.ne' (dr.levL x (sL h))) fun h => hx.2.2.ne (dr.levM x (sU h))⟩

/-- **A sphere that is built from tubes and horizontal faces is standard.** -/
theorem isStandard [Finite ι] {e : Fin 3 → ℝ} (he : φ e = 1) (hQ : Layered φ g W γ δ Q I) : IsStandard b (area ℝ Q.P univ) := by
  obtain ⟨n, hn⟩ : ∃ n, I.card = n := ⟨_, rfl⟩
  induction n using Nat.strong_induction_on generalizing S I with
  | _ n ihn =>
  have ih : ∀ (S' : Type) (_ : Fintype S') (_ : DecidableEq S') (Q' : Triangles S') (I' : Finset ι), I'.card < I.card →
      Layered φ g W γ δ Q' I' → IsStandard b (area ℝ Q'.P univ) := fun S' _ _ Q' I' h hQ' => ihn _ (hn ▸ h) hQ' rfl
  have JW : ∀ {i j x}, x ∈ W j → φ x = g (lv i) → (lv j = lv i ∧ x ∈ γ j) ∨ (lv i = lv j + 1 ∧ x ∈ δ j) := fun h1 h2 =>
    (H.level_cases h1 h2).imp (fun h => ⟨h.1.symm, h.2⟩) id
  -- the way up
  have walk : ∀ m i, i ∈ I → (∀ j ∈ I, lv j < lv i + m) → (∀ j ∈ I, j ≠ i → lv j = lv i → Disjoint (γ j) (L i)) →
      (∀ l ∈ I, lv i = lv l + 1 → Disjoint (δ l) (L i \ γ i)) → IsStandard b (area ℝ Q.P univ) := by
    intro m
    induction m with
    | zero => intro i hi h; exact absurd (h i hi) (by omega)
    | succ m ihm =>
      intro i hi hm hA hB
      have dr := H.drum i
      have hWL : ∀ j ∈ I, Disjoint (W j) (L i \ γ i) := fun j hj => Set.disjoint_left.2 fun x h1 h2 => by
        rcases JW h1 (dr.levL x h2.1) with ⟨h3, h4⟩ | ⟨h3, h4⟩
        · by_cases hji : j = i
          · exact h2.2 (hji ▸ h4)
          · exact Set.disjoint_left.1 (hA j hj hji h3) h4 h2.1
        · exact Set.disjoint_left.1 (hB j hj h3) h4 h2
      rcases H.filled_or_isStandard he hQ ih (H.discL i) dr.levL ((H.γ_sub i).trans (hQ.wall i hi)) hWL
        (fun t => (hQ.opened t i hi).mono_right Set.subset_union_left) with hL | h
      swap
      · exact h
      -- the other tubes of the layer do not end in the upper disc
      have hC : ∀ l ∈ I, l ≠ i → lv l = lv i → Disjoint (δ l) (U i) := fun l hl hli hlv => by
        by_contra h
        have h1 := H.nest i l hlv.symm (H.nestU i l hli.symm hlv.symm (Set.not_disjoint_iff_nonempty_inter.1 h))
        obtain ⟨x, hx⟩ := H.γ_nonempty l
        exact Set.disjoint_left.1 (hA l hl hli hlv) hx (h1 ((H.drum l).ballL.subset hx))
      by_cases hN : ∃ j ∈ I, lv j = lv i + 1 ∧ (γ j ∩ (U i \ δ i)).Nonempty
      · -- continue with an innermost tube that starts in the upper disc
        obtain ⟨j, hj, hjl, hjn⟩ := hN
        have hf := Set.toFinite {j | j ∈ I ∧ lv j = lv i + 1 ∧ L j ⊆ U i}
        obtain ⟨j', hj', hmin⟩ := hf.exists_minimalFor L _ ⟨j, hj, hjl, H.cross i j hjl hjn⟩
        obtain ⟨j1, j2, j3⟩ := hj'
        refine ihm j' j1 (fun l hl => by have := hm l hl; omega) (fun l hl hlj hlv => ?_) fun l hl hlv => ?_
        · by_contra h
          have h1 := H.nestL j' l hlj.symm hlv.symm (Set.not_disjoint_iff_nonempty_inter.1 h)
          exact h1.2 (hmin ⟨hl, hlv.trans j2, h1.1.trans j3⟩ h1.1)
        · have hli : lv l = lv i := by omega
          by_cases h : l = i
          · subst h; exact H.inner l j' j2 j3
          · exact (hC l hl h hli).mono_right (Set.diff_subset.trans j3)
      · push_neg at hN
        have hWU : ∀ j ∈ I, Disjoint (W j) (U i \ δ i) := fun j hj => Set.disjoint_left.2 fun x h1 h2 => by
          rcases H.level_cases h1 (dr.levM x h2.1) with ⟨h3, h4⟩ | ⟨h3, h4⟩
          · exact Set.notMem_empty x (hN j hj h3.symm ▸ ⟨h4, h2⟩)
          · by_cases hji : j = i
            · exact h2.2 (hji ▸ h4)
            · exact Set.disjoint_left.1 (hC j hj hji (by omega)) h4 h2.1
        rcases H.filled_or_isStandard he hQ ih (H.discU i) dr.levM ((H.δ_sub i).trans (hQ.wall i hi)) hWU
          (fun t => (hQ.opened t i hi).mono_right Set.subset_union_right) with hU | h
        exacts [H.eq_drum he hQ hi hL hU hWL hWU, h]
  -- the start
  obtain ⟨i₀, hi₀, hlow⟩ := I.exists_min_image lv (H.nonempty he hQ)
  obtain ⟨i₁, -, hhigh⟩ := I.exists_max_image lv (H.nonempty he hQ)
  have hf := Set.toFinite {j | j ∈ I ∧ lv j = lv i₀}
  obtain ⟨i, ⟨i1, i2⟩, hmin⟩ := hf.exists_minimalFor L _ ⟨i₀, hi₀, rfl⟩
  refine walk (lv i₁ + 1) i i1 (fun j hj => by have := hhigh j hj; omega) (fun l hl hli hlv => ?_) fun l hl hlv => ?_
  · by_contra h
    have h1 := H.nestL i l hli.symm hlv.symm (Set.not_disjoint_iff_nonempty_inter.1 h)
    exact h1.2 (hmin ⟨hl, hlv.trans i2⟩ h1.1)
  · have := hlow l hl; omega

end Tubes

end QOU.MathlibExt.PL
