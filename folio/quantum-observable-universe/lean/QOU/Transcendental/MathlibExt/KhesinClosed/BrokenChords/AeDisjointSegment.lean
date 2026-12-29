import QOU.Transcendental.MathlibExt.KhesinClosed.BrokenChords.IsClosedMeet

/-!
# Broken chords with independent break points are disjoint: `ae_disjoint_segment`

One step towards `ae_disjoint_brokenChord`; see `BrokenChords.lean`.

Archimedean step: T2 ae_disjoint_segment
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set

/-- Two segments from different points to independent end points do not meet, almost always. -/
lemma ae_disjoint_segment {u w : R3} (h : u ≠ w) :
    ∀ᵐ p : R3 × R3, Disjoint (segment ℝ u p.1) (segment ℝ w p.2) := by
  have hc := isClosed_meet u w
  rw [ae_iff, Measure.volume_eq_prod, Measure.measure_prod_null hc.measurableSet]
  have h1 : ∀ᵐ m : R3, m ∉ (affineSpan ℝ (({u, w, w} : Finset R3) : Set R3) : Set R3) :=
    measure_eq_zero_iff_ae_notMem.1 (volume_affineSpan_eq_zero _ Finset.card_le_three)
  filter_upwards [h1] with m hm
  have hw : w ∉ segment ℝ u m := fun hw => hm <| by
    have := mem_affineSpan_of_meet hw (right_mem_segment ℝ w w) (by simpa using h)
    simpa using this
  refine measure_mono_null (fun n hn => ?_)
    (volume_affineSpan_eq_zero ({w, u, m} : Finset R3) Finset.card_le_three)
  obtain ⟨q, h2, h3⟩ := not_disjoint_iff.1 hn
  simpa using mem_affineSpan_of_meet h3 h2 hw

end MathlibExt.KhesinClosed
