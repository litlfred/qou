import QOU.Transcendental.MathlibExt.KhesinClosed.RandomVertex.SymmCoo

/-!
# Random points of a chart: `measurable_coo`

One step towards `mean_kap_edge`; see `RandomVertex.lean`.

Archimedean step: T1 a homothety scales volumes
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

section

variable {M : Type*} [TopologicalSpace M] {k : OpenPartialHomeomorph M R3} {ρ : ℝ}

lemma measurable_coo [MeasurableSpace M] [BorelSpace M] : Measurable (coo k ρ) :=
  measurable_indicator_chart k ρ

end

end

end MathlibExt.KhesinClosed
