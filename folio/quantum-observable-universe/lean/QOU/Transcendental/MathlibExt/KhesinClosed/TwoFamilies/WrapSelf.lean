import QOU.Transcendental.MathlibExt.KhesinClosed.TwoFamilies.WrapOfLt

/-!
# The mean linking number of two families of loops: `wrap_self`

One step towards `link_families`; see `TwoFamilies.lean`.

Archimedean step: T1 wrap_self
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] {ν : Measure M} {Q : Type*}
  {m : M}

lemma wrap_self {K : ℕ} (hK : 0 < K) : wrap K hK K = wrap K hK 0 := by
  rw [wrap, dif_neg (lt_irrefl K), wrap_of_lt hK hK]

end

end MathlibExt.KhesinClosed
