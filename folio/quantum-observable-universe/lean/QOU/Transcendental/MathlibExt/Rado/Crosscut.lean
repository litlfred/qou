/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Schoenflies.JordanSchoenflies
import Schoenflies.JordanClosed
import Schoenflies.ModelCurve

/-!
# The crosscut theorem for an arbitrary arc

`Schoenflies.crosscut_theorem` splits a Jordan domain along a *polygonal* crosscut. Radó's
construction cuts along arcs that come from other charts, which are not polygonal. This file
removes the polygonal hypothesis.

The idea is that a crosscut `P` together with one arc `A₁` of the curve is itself a Jordan
curve. The Jordan–Schoenflies theorem extends a homeomorphism of `A₁ ∪ P` onto the boundary of
the square, sending `P` to two of its sides, to a homeomorphism `F` of the whole plane. Then
`F '' P` is polygonal, `Schoenflies.crosscut_theorem` applies to the curve `F '' C`, and every
conclusion pulls back along `F`.

## Main declarations

* `exists_homeomorph_tame_pair`: two arcs between the same endpoints, meeting only there, are
  carried by a homeomorphism of the plane onto the two halves of the square.
* `image_inside`: a homeomorphism of the plane carries `inside K` onto `inside (F '' K)`.
* `crosscut_theorem_general`: the crosscut theorem for an arbitrary arc.
-/

namespace MathlibExt.Rado

open Set Schoenflies Bornology unitInterval

/-! ### Homeomorphisms of the plane and the inside of a set -/

/-- A homeomorphism of the plane carries bounded sets to bounded sets. -/
theorem isBounded_image_homeomorph (F : Plane ≃ₜ Plane) {S : Set Plane} (hS : IsBounded S) :
    IsBounded (F '' S) :=
  ((hS.isCompact_closure).image F.continuous).isBounded.subset (image_mono subset_closure)

/-- A homeomorphism of the plane maps the complement of `K` onto the complement of `F '' K`. -/
theorem image_compl_homeomorph (F : Plane ≃ₜ Plane) (K : Set Plane) : F '' Kᶜ = (F '' K)ᶜ :=
  F.toEquiv.image_compl K

/-- One direction of `image_inside`. -/
theorem image_inside_subset (F : Plane ≃ₜ Plane) (K : Set Plane) :
    F '' inside K ⊆ inside (F '' K) := by
  rintro _ ⟨x, ⟨hxK, hb⟩, rfl⟩
  refine ⟨fun h => hxK ((F.injective.mem_set_image).1 h), ?_⟩
  have hx : x ∈ Kᶜ := hxK
  have := F.image_connectedComponentIn hx
  rw [image_compl_homeomorph] at this
  rw [← this]
  exact isBounded_image_homeomorph F hb

/-- **A homeomorphism of the plane carries the inside of a set onto the inside of its image.** -/
theorem image_inside (F : Plane ≃ₜ Plane) (K : Set Plane) : F '' inside K = inside (F '' K) := by
  refine (image_inside_subset F K).antisymm ?_
  have h := image_inside_subset F.symm (F '' K)
  have e : (F.symm : Plane → Plane) '' ((F : Plane → Plane) '' K) = K := by ext; simp
  rw [e] at h
  intro y hy
  exact ⟨F.symm y, h ⟨y, hy, rfl⟩, F.apply_symm_apply y⟩

/-- The image of a Jordan curve under a homeomorphism of the plane is a Jordan curve. -/
theorem isJordanCurve_image_homeomorph {C : Set Plane} (hC : IsJordanCurve C)
    (F : Plane ≃ₜ Plane) : IsJordanCurve (F '' C) := by
  obtain ⟨f, hf, rfl⟩ := hC
  refine ⟨F ∘ f, ⟨F.continuous.comp_continuousOn hf.continuousOn, ?_, ?_⟩, by rw [image_comp]⟩
  · simp [hf.closes]
  · exact F.injective.comp_injOn hf.injOn

/-- The image of an arc under a homeomorphism of the plane is an arc. -/
theorem isArcBetween_image_homeomorph {A : Set Plane} {p q : Plane} (hA : IsArcBetween A p q)
    (F : Plane ≃ₜ Plane) : IsArcBetween (F '' A) (F p) (F q) := by
  obtain ⟨f, hfc, hfi, hfim, hf0, hf1⟩ := hA
  exact ⟨F ∘ f, F.continuous.comp_continuousOn hfc, F.injective.comp_injOn hfi,
    by rw [image_comp, hfim], by simp [hf0], by simp [hf1]⟩

/-! ### Taming a pair of arcs -/

/-- The upper half of the square boundary is polygonal. -/
theorem isPolygonal_upperSides : IsPolygonal (sideTop ∪ sideLeft) :=
  ⟨[cornerNE, cornerNW, cornerSW], by
    simp only [sideTop, sideLeft, poly_cons_cons, poly_singleton]
    rw [union_eq_self_of_subset_right (singleton_subset_iff.2 (right_mem_segment ℝ _ _))]⟩

/-- **Two arcs between the same two points, meeting only there, are tame as a pair.** There is
a homeomorphism of the plane sending the first arc onto the lower half of the square boundary
and the second onto the upper half, which is polygonal. -/
theorem exists_homeomorph_tame_pair {A P : Set Plane} {p q : Plane}
    (hA : IsArcBetween A p q) (hP : IsArcBetween P p q)
    (hmeet : ∀ z ∈ A, z ∈ P → z = p ∨ z = q) :
    ∃ F : Plane ≃ₜ Plane, F '' A = sideBottom ∪ sideRight ∧ F '' P = sideTop ∪ sideLeft := by
  -- the source loop: `A` from `p` to `q`, then `P` back from `q` to `p`
  obtain ⟨f, hfc, hfi, hfim, hf0, hf1⟩ := hA
  obtain ⟨g, hgc, hgi, hgim, hg0, hg1⟩ := hP.reverse
  have hmid : f 1 = g 0 := by rw [hf1, hg0]
  have hclose : g 1 = f 0 := by rw [hg1, hf0]
  have hmeet' : ∀ z ∈ f '' I, z ∈ g '' I → z = f 0 ∨ z = f 1 := by
    intro z hz hz'
    rw [hfim] at hz
    rw [hgim] at hz'
    rw [hf0, hf1]
    exact hmeet z hz hz'
  have hL := IsLoop.concatenate hfc hfi hgc hgi hmid hclose hmeet'
  -- the target loop: the lower half from `NE` to `SW`, then the upper half back
  obtain ⟨f', hfc', hfi', hfim', hf0', hf1'⟩ := isArcBetween_lowerSides.reverse
  obtain ⟨g', hgc', hgi', hgim', hg0', hg1'⟩ := isArcBetween_upperSides.reverse
  have hmid' : f' 1 = g' 0 := by rw [hf1', hg0']
  have hclose' : g' 1 = f' 0 := by rw [hg1', hf0']
  have hmeet'' : ∀ z ∈ f' '' I, z ∈ g' '' I → z = f' 0 ∨ z = f' 1 := by
    intro z hz hz'
    rw [hfim'] at hz
    rw [hgim'] at hz'
    rw [hf0', hf1']
    rcases upperSides_meet_lowerSides z hz' hz with h | h
    · exact Or.inl h
    · exact Or.inr h
  have hL' := IsLoop.concatenate hfc' hfi' hgc' hgi' hmid' hclose' hmeet''
  -- matched homeomorphism of the two curves, extended to the plane by Schoenflies
  obtain ⟨h, hh⟩ := hL.exists_homeomorph hL'
  obtain ⟨F, hF⟩ := jordan_schoenflies_of_homeomorph ⟨_, hL, rfl⟩ ⟨_, hL', rfl⟩ h
  have hFL : ∀ t ∈ I, F (concatenate f g t) = concatenate f' g' t := by
    intro t ht
    have := hF ⟨concatenate f g t, mem_image_of_mem _ ht⟩
    rw [this, hh t ht]
  refine ⟨F, ?_, ?_⟩
  · rw [← hfim, ← hfim', ← image_comp]
    refine EqOn.image_eq fun s hs => ?_
    have hs2 : s / 2 ∈ I := ⟨by linarith [hs.1], by linarith [hs.2]⟩
    have hle : s / 2 ≤ 1 / 2 := by linarith [hs.2]
    have e1 := hFL (s / 2) hs2
    rw [concatenate_of_le hle, concatenate_of_le hle] at e1
    simpa [show 2 * (s / 2) = s by ring] using e1
  · rw [← hgim, ← hgim', ← image_comp]
    refine EqOn.image_eq fun s hs => ?_
    have hs2 : (s + 1) / 2 ∈ I := ⟨by linarith [hs.1], by linarith [hs.2]⟩
    have hup : (s + 1) / 2 ∈ upperHalf := ⟨by linarith [hs.1], by linarith [hs.2]⟩
    have e1 := hFL ((s + 1) / 2) hs2
    rw [concatenate_upperHalf hmid hup, concatenate_upperHalf hmid' hup] at e1
    simpa [show 2 * ((s + 1) / 2) - 1 = s by ring] using e1

/-! ### The crosscut theorem for an arbitrary arc -/

/-- **The crosscut theorem for an arbitrary arc.** An arc `P` from `p` to `q`, with `p, q` on a
Jordan curve `C` and all its other points inside `C`, cuts the inside of `C` into the insides of
the two Jordan curves `A₁ ∪ P` and `A₂ ∪ P`, where `A₁, A₂` are the two arcs of `C` from `p`
to `q`. The two pieces are disjoint, and the closure of each meets `C` in its own arc. -/
theorem crosscut_theorem_general {C P A₁ A₂ : Set Plane} {p q : Plane}
    (hP : IsArcBetween P p q) (hsub : P \ {p, q} ⊆ inside C)
    (hcut : IsCutPair C p q A₁ A₂) :
    inside C \ P = inside (A₁ ∪ P) ∪ inside (A₂ ∪ P) ∧
      Disjoint (inside (A₁ ∪ P)) (inside (A₂ ∪ P)) ∧
      closure (inside (A₁ ∪ P)) ∩ C = A₁ ∧ closure (inside (A₂ ∪ P)) ∩ C = A₂ := by
  have hA₁C : A₁ ⊆ C := hcut.fst_subset
  have hA₂C : A₂ ⊆ C := by rw [← hcut.union_eq]; exact subset_union_right
  have hpA : p ∈ A₁ := by
    obtain ⟨f, -, -, hfim, hf0, -⟩ := hcut.fst
    rw [← hfim]; exact ⟨0, ⟨le_rfl, zero_le_one⟩, hf0⟩
  have hqA : q ∈ A₁ := by
    obtain ⟨f, -, -, hfim, -, hf1⟩ := hcut.fst
    rw [← hfim]; exact ⟨1, ⟨zero_le_one, le_rfl⟩, hf1⟩
  have hPC : ∀ z ∈ P, z ∈ C → z = p ∨ z = q := by
    intro z hzP hzC
    by_contra hne
    push_neg at hne
    have hz : z ∈ P \ {p, q} := ⟨hzP, by simp [hne.1, hne.2]⟩
    exact disjoint_left.1 (disjoint_curve_inside C) hzC (hsub hz)
  -- tame the pair `A₁, P`
  obtain ⟨F, hFA, hFP⟩ := exists_homeomorph_tame_pair hcut.fst hP
    (fun z hzA hzP => hPC z hzP (hA₁C hzA))
  -- the transported configuration
  have hcutF : IsCutPair (F '' C) (F p) (F q) (F '' A₁) (F '' A₂) :=
    ⟨isArcBetween_image_homeomorph hcut.fst F, isArcBetween_image_homeomorph hcut.snd F,
      by rw [← image_union, hcut.union_eq],
      by rw [← image_inter F.injective, hcut.inter_eq, image_pair]⟩
  have hcross : IsCrosscut (F '' C) (F '' P) (F p) (F q) := by
    refine ⟨?_, isArcBetween_image_homeomorph hP F, by rw [hFP]; exact isPolygonal_upperSides,
      mem_image_of_mem F (hA₁C hpA), mem_image_of_mem F (hA₁C hqA), ?_⟩
    · rw [← hcut.union_eq, image_union]
      exact isJordanCurve_union (isArcBetween_image_homeomorph hcut.fst F)
        (isArcBetween_image_homeomorph hcut.snd F)
        (fun z hz1 hz2 => by
          have : z ∈ F '' A₁ ∩ F '' A₂ := ⟨hz1, hz2⟩
          rw [← image_inter F.injective, hcut.inter_eq, image_pair] at this
          simpa using this)
    · rw [← image_pair, ← image_sdiff F.injective, ← image_inside]
      exact image_mono hsub
  obtain ⟨h1, h2, -, -, -, -, -, -, h9, h10⟩ := crosscut_theorem hcross hcutF
  simp only [← image_union, ← image_inside, ← image_sdiff F.injective,
    ← image_inter F.injective, ← F.image_closure] at h1 h2 h9 h10
  refine ⟨F.injective.image_injective h1, (disjoint_image_iff F.injective).1 h2,
    F.injective.image_injective h9, F.injective.image_injective h10⟩

end MathlibExt.Rado
