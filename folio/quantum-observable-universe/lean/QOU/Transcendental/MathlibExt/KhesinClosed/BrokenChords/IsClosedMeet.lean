import QOU.Transcendental.MathlibExt.KhesinClosed.BrokenChords.VolumeAffineSpanEqZero

/-!
# Broken chords with independent break points are disjoint: `isClosed_meet`

One step towards `ae_disjoint_brokenChord`; see `BrokenChords.lean`.

Archimedean step: T2 isClosed_meet
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set

lemma isClosed_meet (u w : R3) :
    IsClosed {p : R3 × R3 | ¬ Disjoint (segment ℝ u p.1) (segment ℝ w p.2)} := by
  have h : {p : R3 × R3 | ¬ Disjoint (segment ℝ u p.1) (segment ℝ w p.2)} =
      Prod.snd '' {r : (Icc (0 : ℝ) 1 × Icc (0 : ℝ) 1) × (R3 × R3) |
        AffineMap.lineMap u r.2.1 (r.1.1 : ℝ) = AffineMap.lineMap w r.2.2 (r.1.2 : ℝ)} := by
    ext p
    simp only [mem_setOf_eq, not_disjoint_iff, segment_eq_image_lineMap, mem_image, Prod.exists,
      Subtype.exists]
    constructor
    · rintro ⟨q, ⟨s, hs, rfl⟩, t, ht, e⟩
      exact ⟨s, hs, t, ht, p.1, p.2, e.symm, rfl⟩
    · rintro ⟨s, hs, t, ht, a, b, e, rfl⟩
      exact ⟨_, ⟨s, hs, rfl⟩, t, ht, e.symm⟩
  rw [h]
  refine isClosedMap_snd_of_compactSpace _ (isClosed_eq ?_ ?_) <;>
  · simp only [AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add]
    fun_prop

end MathlibExt.KhesinClosed
