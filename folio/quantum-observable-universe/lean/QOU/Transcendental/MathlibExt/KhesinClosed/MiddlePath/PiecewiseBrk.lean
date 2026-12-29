import QOU.Transcendental.MathlibExt.KhesinClosed.MiddlePath.IsPathCone

/-!
# Paths through a middle point: `piecewise_brk`

One step towards `link_err`; see `MiddlePath.lean`.

Archimedean step: T1 piecewise_brk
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
lemma piecewise_brk (A B : R3) (x' x : M) : PiecewiseC1 I (brk k ρ A B x' x) 1 :=
  piecewiseC1_jn (piecewiseC1_cseg hk _ _) (piecewiseC1_cseg hk _ _) (by rw [cseg_one, cseg_zero])

end paths

end

end MathlibExt.KhesinClosed
