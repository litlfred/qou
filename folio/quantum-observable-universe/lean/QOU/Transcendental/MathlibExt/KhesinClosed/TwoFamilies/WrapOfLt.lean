import QOU.Transcendental.MathlibExt.KhesinClosed.Rungs
import QOU.Transcendental.MathlibExt.KhesinClosed.LadderSum

/-!
# The mean linking number of two families of loops: `wrap_of_lt`

One step towards `link_families`; see `TwoFamilies.lean`.

Archimedean step: T1 wrap_of_lt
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

/-- The index on the circle with `K` places. -/
def wrap (K : ℕ) (hK : 0 < K) (j : ℕ) : Fin K := if h : j < K then ⟨j, h⟩ else ⟨0, hK⟩

lemma wrap_of_lt {K : ℕ} (hK : 0 < K) {j : ℕ} (h : j < K) : wrap K hK j = ⟨j, h⟩ := dif_pos h

end

end MathlibExt.KhesinClosed
