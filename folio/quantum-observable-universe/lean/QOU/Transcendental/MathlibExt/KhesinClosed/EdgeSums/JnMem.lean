import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.JnOne

/-!
# Crossing numbers and winding numbers add up over edges: `jn_mem`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 jn_mem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma jn_mem {Y : Type*} {e e' : ℝ → Y} {A : Set Y} (h : ∀ s ∈ Icc (0 : ℝ) 1, e s ∈ A)
    (h' : ∀ s ∈ Icc (0 : ℝ) 1, e' s ∈ A) : ∀ s ∈ Icc (0 : ℝ) 1, jn e e' s ∈ A := fun s hs => by
  rcases le_or_gt s (1 / 2) with h1 | h1
  · rw [jn_left _ _ h1]; exact h _ ⟨by linarith [hs.1], by linarith⟩
  · rw [jn, if_neg (not_le.2 h1)]; exact h' _ ⟨by linarith, by linarith [hs.2]⟩

end MathlibExt.KhesinClosed
