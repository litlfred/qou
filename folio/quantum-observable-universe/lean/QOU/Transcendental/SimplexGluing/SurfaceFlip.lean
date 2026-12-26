import QOU.Transcendental.SimplexGluing.Space
import QOU.Core.TriangleFlip
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Maps.Proper.Basic

/-!
# SimplexGluing: the tetrahedron on two triangles of a surface is a closed layer

`μ` is a triangulation of the surface `Z` by finitely many triangles without their vertices. A tetrahedron on
two of them is the layer of thickness `H` (`IsMarked.exists_flip`).

* `IsMarked.exists_layer`: the map `q` to the place under a point is proper, the thickness is continuous, and
  the triangles of the new triangulation are closed subspaces up to their edges, like the old ones.

Archimedean step: T3 `IsMarked.exists_layer`
-/

set_option autoImplicit false

open Topology Set Filter

namespace QOU.Core.SimplexGluing

open Point

/-- **A tetrahedron on two adjacent triangles of a surface is a layer.** -/
theorem IsMarked.exists_layer {S Z : Type*} [Finite S] [DecidableEq S] [TopologicalSpace Z]
    {μ : S → Point (Fin 3) ℝ 2 → Z} (hμ : IsMarked μ)
    (hc : ∀ s, Continuous (μ s)) (hp : ∀ s, IsProperMap (μ s)) {f g : S} (hfg : f ≠ g)
    (hadj : ∀ a, a.coord 2 = 0 → μ f a = μ g a) :
    ∃ (q : Point (Fin 4) ℝ 2 → Z) (H : Z → ℝ) (μ' : S → Point (Fin 3) ℝ 2 → Z),
      (Continuous q ∧ IsProperMap q ∧ Continuous H ∧ (∀ s, Continuous (μ' s)) ∧
        ∀ s, IsProperMap (μ' s)) ∧
      (∀ p a, face a = foot p → q p = μ f a) ∧ (∀ p a, (face a).map permB₂ = foot p → q p = μ g a) ∧
      (∀ p, H (q p) = thick p) ∧ (∀ z, (∀ p, q p ≠ z) → H z = 0) ∧
      (∀ s a, s ≠ f → s ≠ g → H (μ s a) = 0) ∧
      (∀ p p', q p = q p' → foot p = foot p' ∨ (thick p = 0 ∧ thick p' = 0)) ∧
      (∀ a, μ' f a = q ((face a).map permT₁)) ∧ (∀ a, μ' g a = q ((face a).map permT₀)) ∧
      (∀ s a, s ≠ f → s ≠ g → μ' s a = μ s a) ∧ IsMarked μ' := by
  obtain ⟨q, H, μ', q1, q2, h1, h2, h3, hq, m1, m2, m3, hμ'⟩ := hμ.exists_flip hfg hadj
  have ind3 : IsInducing (coord : Point (Fin 3) ℝ 2 → Fin 3 → ℝ) := ⟨rfl⟩
  have ind4 : IsInducing (coord : Point (Fin 4) ℝ 2 → Fin 4 → ℝ) := ⟨rfl⟩
  have hco : ∀ i, Continuous fun p : Point (Fin 4) ℝ 2 => p.coord i := fun i =>
    (continuous_apply i).comp ind4.continuous
  have hco3 : ∀ i, Continuous fun p : Point (Fin 3) ℝ 2 => p.coord i := fun i =>
    (continuous_apply i).comp ind3.continuous
  have hmap : ∀ σ : Equiv.Perm (Fin 4), Continuous fun p : Point (Fin 4) ℝ 2 => p.map σ := fun σ =>
    ind4.continuous_iff.2 (continuous_pi fun i => hco (σ.symm i))
  have hmin : Continuous fun p : Point (Fin 4) ℝ 2 => min (p.coord 2) (p.coord 3) :=
    (hco 2).min (hco 3)
  have cfoot : Continuous (foot (R := ℝ)) := ind4.continuous_iff.2 (continuous_pi fun i => by
    fin_cases i
    · exact (hco 0).add hmin
    · exact (hco 1).add hmin
    · exact (hco 2).sub hmin
    · exact (hco 3).sub hmin)
  -- The face is a closed subspace.
  have cface : Continuous (face (R := ℝ)) := ind4.continuous_iff.2 (continuous_pi fun i => by
    fin_cases i
    · exact hco3 0
    · exact hco3 1
    · exact hco3 2
    · exact continuous_const)
  have eface : IsClosedEmbedding (face (R := ℝ)) := by
    refine ⟨⟨⟨le_antisymm (continuous_iff_le_induced.1 cface) ?_⟩, face_injective⟩, ?_⟩
    · rw [ind3.eq_induced]
      refine continuous_iff_le_induced.1 ?_
      refine @continuous_pi _ _ _ (_) _ _ fun i => ?_
      have : ∀ j, @Continuous _ _ (TopologicalSpace.induced (face (R := ℝ)) inferInstance) _
          fun a : Point (Fin 3) ℝ 2 => (face a).coord j := fun j =>
        @Continuous.comp _ _ _ (_) _ _ _ _ (hco j) continuous_induced_dom
      fin_cases i
      · exact this 0
      · exact this 1
      · exact this 2
    · have : range (face (R := ℝ)) = {p | p.coord 3 = 0} := by
        ext p
        exact ⟨fun ⟨a, h⟩ => by rw [← h]; rfl, fun h => exists_face p h⟩
      rw [this]
      exact isClosed_eq (hco 3) continuous_const
  have emap : ∀ σ : Equiv.Perm (Fin 4), IsClosedEmbedding fun a : Point (Fin 3) ℝ 2 =>
      (face a).map σ := fun σ => by
    let e : Point (Fin 4) ℝ 2 ≃ₜ Point (Fin 4) ℝ 2 := ⟨⟨fun p => p.map σ, fun p => p.map σ⁻¹,
      fun p => Point.ext (funext fun i => congrArg p.coord (σ.symm_apply_apply i)),
      fun p => Point.ext (funext fun i => congrArg p.coord (σ.apply_symm_apply i))⟩, hmap _, hmap _⟩
    exact e.isClosedEmbedding.comp eface
  -- Going down to the bottom is proper.
  have pfoot : IsProperMap (foot (R := ℝ)) := by
    refine isProperMap_iff_ultrafilter.2 ⟨cfoot, fun 𝒰 b hb => ?_⟩
    have hb' : ∀ i, Tendsto (fun p => (foot p).coord i) 𝒰 (𝓝 (b.coord i)) := fun i =>
      ((hco i).tendsto b).comp hb
    obtain ⟨m, -, hm⟩ := (isCompact_Icc (a := (0 : ℝ)) (b := 1)).ultrafilter_le_nhds
      (𝒰.map fun p => min (p.coord 2) (p.coord 3)) (by
        rw [le_principal_iff]
        exact Filter.mem_map.2 <| Filter.univ_mem' fun p : Point (Fin 4) ℝ 2 => ⟨le_min (p.nonneg 2) (p.nonneg 3),
          (min_le_left _ _).trans (p.coord_lt_one 2).le⟩)
    have hm : Tendsto (fun p : Point (Fin 4) ℝ 2 => min (p.coord 2) (p.coord 3)) 𝒰 (𝓝 m) := hm
    have lim : ∀ i, Tendsto (fun p : Point (Fin 4) ℝ 2 => p.coord i) 𝒰
        (𝓝 ((![b.coord 0 - m, b.coord 1 - m, b.coord 2 + m, b.coord 3 + m] : Fin 4 → ℝ) i)) := by
      intro i
      fin_cases i
      · exact ((hb' 0).sub hm).congr fun p => add_sub_cancel_right _ _
      · exact ((hb' 1).sub hm).congr fun p => add_sub_cancel_right _ _
      · exact ((hb' 2).add hm).congr fun p => sub_add_cancel _ _
      · exact ((hb' 3).add hm).congr fun p => sub_add_cancel _ _
    have l0 := fun i => ge_of_tendsto' (lim i) fun p => p.nonneg i
    have m0 : 0 ≤ m := ge_of_tendsto' hm fun p => le_min (p.nonneg 2) (p.nonneg 3)
    have s0 := b.sum_eq
    rw [Fin.sum_univ_four] at s0
    have b2 : min (b.coord 2) (b.coord 3) = 0 :=
      tendsto_nhds_unique (((hb' 2).min (hb' 3)).congr fun p => foot_bottom p) tendsto_const_nhds
    have z0 : 0 ≤ b.coord 0 - m := l0 0
    have z1 : 0 ≤ b.coord 1 - m := l0 1
    let p₀ : Point (Fin 4) ℝ 2 := ofLt _ l0 (by
      rw [Fin.sum_univ_four]
      change b.coord 0 - m + (b.coord 1 - m) + (b.coord 2 + m) + (b.coord 3 + m) = 1
      linarith) fun i => by
        have k2 := b.nonneg 2
        have k3 := b.nonneg 3
        have key : ∀ j, j = 2 ∨ j = 3 → b.coord j + m < 1 := fun j hj => by
          rcases m0.eq_or_lt with h | h
          · rw [← h, add_zero]; exact b.coord_lt_one j
          · rcases hj with rfl | rfl <;> linarith
        fin_cases i
        · change b.coord 0 - m < 1; linarith [b.coord_lt_one 0]
        · change b.coord 1 - m < 1; linarith [b.coord_lt_one 1]
        · exact key 2 (.inl rfl)
        · exact key 3 (.inr rfl)
    have hp₀ : (𝒰 : Filter _) ≤ 𝓝 p₀ := by
      rw [ind4.nhds_eq_comap, ← map_le_iff_le_comap]
      exact tendsto_pi_nhds.2 lim
    refine ⟨p₀, Point.ext (funext fun i => ?_), hp₀⟩
    exact tendsto_nhds_unique (((hco i).comp cfoot).tendsto p₀ |>.mono_left hp₀) (hb' i)
  have q_foot : ∀ p, q (foot p) = q p := fun p => by
    have hf : foot (foot p) = foot p := foot_of_bottom (foot_bottom p)
    rcases min_choice ((foot p).coord 2) ((foot p).coord 3) with h | h
    · obtain ⟨a, ha⟩ := exists_face ((foot p).map permB₂) (h.symm.trans (foot_bottom p))
      have : (face a).map permB₂ = foot p := by
        rw [ha]; exact Point.ext (funext fun i => congrArg (foot p).coord (by revert i; decide))
      exact (q2 _ a (this.trans hf.symm)).trans (q2 p a this).symm
    · obtain ⟨a, ha⟩ := exists_face _ (h.symm.trans (foot_bottom p))
      exact (q1 _ a (ha.trans hf.symm)).trans (q1 p a ha).symm
  -- An ultrafilter on the tetrahedron comes from one of the two triangles.
  have hU : ∀ 𝒰 : Ultrafilter (Point (Fin 4) ℝ 2), ∃ (s : S) (j : Point (Fin 3) ℝ 2 → Point (Fin 4) ℝ 2)
      (𝒱 : Ultrafilter (Point (Fin 3) ℝ 2)), IsClosedEmbedding j ∧ (∀ a p, j a = foot p → q p = μ s a) ∧
        map foot (𝒰 : Filter _) = map j 𝒱 ∧ map q (𝒰 : Filter _) = map (μ s) 𝒱 := by
    intro 𝒰
    have hmem : ∀ p : Point (Fin 4) ℝ 2, foot p ∈ range (face (R := ℝ)) ∨
        foot p ∈ range fun a : Point (Fin 3) ℝ 2 => (face a).map permB₂ := fun p => by
      rcases min_choice ((foot p).coord 2) ((foot p).coord 3) with h | h
      · obtain ⟨a, ha⟩ := exists_face ((foot p).map permB₂) (h.symm.trans (foot_bottom p))
        exact .inr ⟨a, by
          change (face a).map permB₂ = _
          rw [ha]; exact Point.ext (funext fun i => congrArg (foot p).coord (by revert i; decide))⟩
      · exact .inl (exists_face _ (h.symm.trans (foot_bottom p)))
    have key : ∀ (s : S) (j : Point (Fin 3) ℝ 2 → Point (Fin 4) ℝ 2), IsClosedEmbedding j →
        (∀ a p, j a = foot p → q p = μ s a) → range j ∈ 𝒰.map foot → (∀ a, foot (j a) = j a) →
          ∃ 𝒱 : Ultrafilter (Point (Fin 3) ℝ 2), map foot (𝒰 : Filter _) = map j 𝒱 ∧
            map q (𝒰 : Filter _) = map (μ s) 𝒱 := by
      intro s j hj hjq hr hf
      let 𝒱 := (𝒰.map foot).comap hj.injective hr
      have h1 : map foot (𝒰 : Filter _) = map j 𝒱 := by
        rw [Ultrafilter.coe_comap, map_comap_of_mem hr]; rfl
      refine ⟨𝒱, h1, ?_⟩
      have e1 : map q (𝒰 : Filter _) = map q (map foot (𝒰 : Filter _)) := by
        rw [map_map]; exact congrArg (fun k => Filter.map k (𝒰 : Filter _)) (funext fun p => (q_foot p).symm)
      rw [e1, h1, map_map]
      exact congrArg (fun k => Filter.map k (𝒱 : Filter _)) (funext fun a => hjq a _ (hf a).symm)
    have hB : ∀ (σ : Equiv.Perm (Fin 4)) (a : Point (Fin 3) ℝ 2),
        (((face a).map σ).coord 2 = 0 ∨ ((face a).map σ).coord 3 = 0) →
          foot ((face a).map σ) = (face a).map σ := fun σ a h => foot_of_bottom (by
      rcases h with h | h
      · rw [h]; exact min_eq_left (Point.nonneg _ _)
      · rw [h]; exact min_eq_right (Point.nonneg _ _))
    rcases Ultrafilter.eventually_or.1 (Filter.Eventually.of_forall hmem : ∀ᶠ p in (𝒰 : Filter _), _)
      with h | h
    · obtain ⟨𝒱, h⟩ := key f face eface (fun a p h => q1 p a h) h fun a =>
        foot_of_bottom (min_eq_right (a.nonneg 2))
      exact ⟨f, face, 𝒱, eface, fun a p h => q1 p a h, h⟩
    · obtain ⟨𝒱, h⟩ := key g _ (emap permB₂) (fun a p h => q2 p a h) h fun a => hB _ a (.inl rfl)
      exact ⟨g, _, 𝒱, emap permB₂, fun a p h => q2 p a h, h⟩
  have cq : Continuous q := continuous_iff_ultrafilter.2 fun p 𝒰 hp => by
    obtain ⟨s, j, 𝒱, hj, hjq, e1, e2⟩ := hU 𝒰
    have h1 : map j (𝒱 : Filter _) ≤ 𝓝 (foot p) := e1 ▸ (cfoot.tendsto p).mono_left hp
    obtain ⟨a, ha, hV⟩ := (isProperMap_iff_ultrafilter.1 hj.isProperMap).2 h1
    change map q (𝒰 : Filter _) ≤ _
    rw [e2, hjq a p ha]
    exact ((hc s).tendsto a).mono_left hV
  have pq : IsProperMap q := isProperMap_iff_ultrafilter.2 ⟨cq, fun 𝒰 z hz => by
    obtain ⟨s, j, 𝒱, hj, hjq, e1, e2⟩ := hU 𝒰
    have hz : map q (𝒰 : Filter _) ≤ 𝓝 z := hz
    rw [e2] at hz
    obtain ⟨a, ha, hV⟩ := (isProperMap_iff_ultrafilter.1 (hp s)).2 hz
    have h1 : map foot (𝒰 : Filter _) ≤ 𝓝 (j a) := e1 ▸ (hj.continuous.tendsto a).mono_left hV
    obtain ⟨p, hp, hU⟩ := (isProperMap_iff_ultrafilter.1 pfoot).2 h1
    exact ⟨p, (hjq a p hp.symm).trans ha, hU⟩⟩
  have pμ' : ∀ s, IsProperMap (μ' s) := fun s => by
    by_cases hf : s = f
    · rw [hf, show μ' f = q ∘ fun a => (face a).map permT₁ from funext m1]
      exact pq.comp (emap _).isProperMap
    · by_cases hg : s = g
      · rw [hg, show μ' g = q ∘ fun a => (face a).map permT₀ from funext m2]
        exact pq.comp (emap _).isProperMap
      · rw [show μ' s = μ s from funext fun a => m3 s a hf hg]
        exact hp s
  have cH : Continuous H := by
    have hs : ∀ s, Continuous fun a => H (μ s a) := fun s => by
      have hm : Continuous fun a : Point (Fin 3) ℝ 2 => min (a.coord 0) (a.coord 1) :=
        (hco3 0).min (hco3 1)
      by_cases hf : s = f
      · refine hm.congr fun a => ?_
        rw [hf, ← q1 (face a) a (foot_of_bottom (min_eq_right (a.nonneg 2))).symm, h1]
        exact ((congrArg (_ + ·) (min_eq_right (a.nonneg 2))).trans (add_zero _)).symm
      · by_cases hg : s = g
        · refine hm.congr fun a => ?_
          rw [hg, ← q2 ((face a).map permB₂) a (foot_of_bottom (min_eq_left (a.nonneg 2))).symm, h1]
          exact ((congrArg (_ + ·) (min_eq_left (a.nonneg 2))).trans (add_zero _)).symm
        · exact continuous_const.congr fun a => (h3 s a hf hg).symm
    refine continuous_iff_isClosed.2 fun C hC => ?_
    have : H ⁻¹' C = ⋃ s, μ s '' ((fun a => H (μ s a)) ⁻¹' C) := by
      ext z
      rw [mem_iUnion]
      constructor
      · intro hz
        obtain ⟨s, a, rfl⟩ := hμ.surj z
        exact ⟨s, a, hz, rfl⟩
      · rintro ⟨s, a, ha, rfl⟩
        exact ha
    rw [this]
    exact isClosed_iUnion_of_finite fun s => (hp s).isClosedMap _ (hC.preimage (hs s))
  exact ⟨q, H, μ', ⟨cq, pq, cH, fun s => (pμ' s).continuous, pμ'⟩, q1, q2, h1, h2, h3, hq, m1, m2, m3,
    hμ'⟩

end QOU.Core.SimplexGluing
