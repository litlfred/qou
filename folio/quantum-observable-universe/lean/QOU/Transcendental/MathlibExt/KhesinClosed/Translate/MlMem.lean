import QOU.Transcendental.MathlibExt.KhesinClosed.Translate.DvMem

/-!
# The two ways to write the linking number: `ml_mem`

One step towards `isLinkingNumber_iff`; see `Translate.lean`.

Archimedean step: T1 ml_mem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] {μ : ThreeForm I M}

lemma ml_mem {L : ℝ} (hL : 0 < L) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) : L * s ∈ Icc 0 L :=
  ⟨mul_nonneg hL.le hs.1, mul_le_of_le_one_right hL.le hs.2⟩

end

end MathlibExt.KhesinClosed
