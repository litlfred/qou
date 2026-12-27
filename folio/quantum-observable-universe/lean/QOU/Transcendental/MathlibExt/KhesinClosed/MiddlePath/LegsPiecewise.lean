import QOU.Transcendental.MathlibExt.KhesinClosed.MiddlePath.LegsSymmTip

/-!
# Paths through a middle point: `Legs.piecewise`

One step towards `link_err`; see `MiddlePath.lean`.

Archimedean step: T1 Legs.piecewise
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]
variable [MeasurableSpace M] {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M}

section paths

variable (hk : SmoothChart I k) (hρ : Legs I ν k ρ)

include hρ in
lemma Legs.piecewise (x : M) : PiecewiseC1 I (ρ x) 1 := (hρ.fam x).smooth () x

end paths

end

end MathlibExt.KhesinClosed
