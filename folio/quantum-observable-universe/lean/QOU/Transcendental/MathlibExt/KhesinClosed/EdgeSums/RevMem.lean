import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.JnMem

/-!
# Crossing numbers and winding numbers add up over edges: `rev_mem`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 rev_mem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma rev_mem {Y : Type*} {e : ℝ → Y} {A : Set Y} (h : ∀ s ∈ Icc (0 : ℝ) 1, e s ∈ A) :
    ∀ s ∈ Icc (0 : ℝ) 1, rev 1 e s ∈ A := fun s hs =>
  h _ ⟨by linarith [hs.2], by linarith [hs.1]⟩

end MathlibExt.KhesinClosed
