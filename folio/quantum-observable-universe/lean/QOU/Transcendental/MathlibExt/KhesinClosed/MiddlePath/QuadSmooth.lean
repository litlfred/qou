import QOU.Transcendental.MathlibExt.KhesinClosed.MiddlePath.QuadEnds

/-!
# Paths through a middle point: `quad_smooth`

One step towards `link_err`; see `MiddlePath.lean`.

Archimedean step: T1 quad_smooth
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
include hk hρ

omit [MeasurableSpace M] hρ in
lemma quad_smooth (A B z : R3) (x' x : M) (i : Fin 4) : PiecewiseC1 I (quad k ρ A B z x' x i)
    1 := by
  fin_cases i <;> exact piecewiseC1_cseg hk _ _

end paths

end

end MathlibExt.KhesinClosed
