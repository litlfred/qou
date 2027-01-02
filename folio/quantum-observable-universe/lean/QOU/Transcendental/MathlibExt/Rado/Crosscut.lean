/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Crosscut.ExistsHomeomorphTamePair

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

The earlier results, one per module, are in `Crosscut/`.

Archimedean step: T3 `crosscut_theorem_general`
-/

namespace MathlibExt.Rado

open Set Schoenflies Bornology unitInterval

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
