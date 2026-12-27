import QOU.Transcendental.MathlibExt.KhesinClosed.BrokenChords.MemAffineSpanOfMeet

/-!
# Broken chords with independent break points are disjoint: `volume_affineSpan_eq_zero`

One step towards `ae_disjoint_brokenChord`; see `BrokenChords.lean`.

Archimedean step: T2 volume_affineSpan_eq_zero
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set

/-- The affine span of a finite set of at most three points is a null set of `ℝ³`. -/
lemma volume_affineSpan_eq_zero (s : Finset R3) (hs : s.card ≤ 3) :
    volume (affineSpan ℝ (s : Set R3) : Set R3) = 0 := by
  refine Measure.addHaar_affineSubspace volume _ fun h => ?_
  rcases s.eq_empty_or_nonempty with rfl | hne
  · simp at h
  have h1 : vectorSpan ℝ (s : Set R3) = ⊤ := by
    rw [← direction_affineSpan, h, AffineSubspace.direction_top]
  have h3 : Module.finrank ℝ (vectorSpan ℝ (s : Set R3)) + 1 ≤ s.card := by
    have hp := hne.card_pos
    have h2 := finrank_vectorSpan_image_finset_le ℝ (id : R3 → R3) s
      (n := s.card - 1) (by omega)
    rw [Finset.image_id] at h2
    omega
  rw [h1, finrank_top, Module.finrank_fin_fun] at h3
  omega

end MathlibExt.KhesinClosed
