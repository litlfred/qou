import QOU.Transcendental.MathlibExt.KhesinClosed.RungMean.RungBMean

/-!
# The mean of the absolute Gauss integral of a curve and a random segment: `gauss_self`

One step towards `rung_left`; see `RungMean.lean`.

Archimedean step: T2 gauss_self
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M]

omit [ChartedSpace H M] [T2Space M] in
lemma gauss_self (x u v : R3) : gauss x x u v = 0 := by
  rw [gauss, sub_self, bsK, smul_zero, zero_dotProduct]

end

end MathlibExt.KhesinClosed
