import QOU.Transcendental.MathlibExt.KhesinClosed.Legs.MeasurableGlue
import MathlibExt.CurvePieces.Times

/-!
# Paths from all points into an open set: `PiecewiseC1_congr`

One step towards `exists_legs`; see `Legs.lean`.

Archimedean step: T1 PiecewiseC1_congr
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma PiecewiseC1_congr {c c' : ℝ → M} (h : PiecewiseC1 I c 1)
    (he : ∀ t ∈ Icc (0 : ℝ) 1, c' t = c t) : PiecewiseC1 I c' 1 := by
  obtain ⟨S, hS⟩ := h
  exact ⟨S, fun s t hs hst ht hd => (hS s t hs hst ht hd).congr fun r hr =>
    he r ⟨hs.trans hr.1, hr.2.trans ht⟩⟩

end

end

end MathlibExt.KhesinClosed
