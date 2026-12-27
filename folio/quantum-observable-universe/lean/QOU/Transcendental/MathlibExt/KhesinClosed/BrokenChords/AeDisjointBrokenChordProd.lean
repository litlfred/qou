import QOU.Transcendental.MathlibExt.KhesinClosed.BrokenChords.AeDisjointSegment

/-!
# Broken chords with independent break points are disjoint: `ae_disjoint_brokenChord_prod`

One step towards `ae_disjoint_brokenChord`; see `BrokenChords.lean`.

Archimedean step: T2 ae_disjoint_brokenChord_prod
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set

/-- For independent break points two broken chords with different ends do not meet. -/
lemma ae_disjoint_brokenChord_prod {u v u' v' : R3} (h1 : u ≠ u') (h2 : u ≠ v') (h3 : v ≠ u')
    (h4 : v ≠ v') :
    ∀ᵐ p : R3 × R3, Disjoint (brokenChord u p.1 v) (brokenChord u' p.2 v') := by
  filter_upwards [ae_disjoint_segment h1, ae_disjoint_segment h2, ae_disjoint_segment h3,
    ae_disjoint_segment h4] with p a b c d
  exact disjoint_union_left.2 ⟨disjoint_union_right.2 ⟨a, b⟩, disjoint_union_right.2 ⟨c, d⟩⟩

end MathlibExt.KhesinClosed
