/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Crosscut.IsPolygonalUpperSides

/-!
# The crosscut theorem for an arbitrary arc: `exists_homeomorph_tame_pair`

One step of `QOU.Transcendental.MathlibExt.Rado.Crosscut`.

Archimedean step: T3 `exists_homeomorph_tame_pair`
-/

namespace MathlibExt.Rado

open Set Schoenflies Bornology unitInterval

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

end MathlibExt.Rado
