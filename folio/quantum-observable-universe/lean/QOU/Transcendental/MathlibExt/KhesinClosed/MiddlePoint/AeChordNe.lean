import QOU.Transcendental.MathlibExt.KhesinClosed.MiddlePoint.MeasurableChord

/-!
# The choice of the middle points: `ae_chord_ne`

One step towards `exists_middle`; see `MiddlePoint.lean`.

Archimedean step: T2 ae_chord_ne
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set

namespace MathlibExt.KhesinClosed

noncomputable section

/-- Almost no broken chord meets a point that is not an end. -/
lemma ae_chord_ne {u v z : R3} (hu : u ≠ z) (hv : v ≠ z) (s : ℝ) :
    ∀ᵐ p : R3 × R3, ∀ t ∈ Icc (0 : ℝ) 1, chord u (p.1 + s • p.2) v t ≠ z := by
  have h1 : ∀ s' : ℝ, brokenChord z z z = {z} := fun _ => by simp [brokenChord]
  have h2 := ae_disjoint_brokenChord (s := s) (s' := s + 1) (h1 := hu) hu hv hv (by simp)
  filter_upwards [h2] with p hp t ht h
  exact disjoint_left.1 hp (h ▸ chord_mem _ _ _ ht) (Or.inl (left_mem_segment ℝ _ _))

end

end MathlibExt.KhesinClosed
