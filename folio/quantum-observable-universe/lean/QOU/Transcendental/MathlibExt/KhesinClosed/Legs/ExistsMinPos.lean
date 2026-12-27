import QOU.Transcendental.MathlibExt.KhesinClosed.Legs.MeasurableGlue

/-!
# Paths from all points into an open set: `exists_min_pos`

One step towards `exists_legs`; see `Legs.lean`.

Archimedean step: T1 exists_min_pos
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

lemma exists_min_pos (n : ℕ) {δ : ℕ → ℝ} (h : ∀ i, 0 < δ i) : ∃ d > 0, ∀ i < n, d ≤ δ i := by
  induction n with
  | zero => exact ⟨1, one_pos, fun i hi => absurd hi (Nat.not_lt_zero i)⟩
  | succ n ih =>
    obtain ⟨d, hd, h1⟩ := ih
    refine ⟨min d (δ n), lt_min hd (h n), fun i hi => ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.1 hi with h2 | rfl
    · exact (min_le_left _ _).trans (h1 i h2)
    · exact min_le_right _ _

end

end MathlibExt.KhesinClosed
