import QOU.Transcendental.MathlibExt.KhesinClosed.MiddlePath.IsPathMidPath

/-!
# Paths through a middle point: `quad_ends`

One step towards `link_err`; see `MiddlePath.lean`.

Archimedean step: T1 quad_ends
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

omit [TopologicalSpace H] [ChartedSpace H M] [MeasurableSpace M] hk hρ in
lemma quad_ends (A B z : R3) (x' x : M) : CellEnds (quad k ρ A B z x' x 0) (quad k ρ A B z x' x 1)
    (quad k ρ A B z x' x 2) (quad k ρ A B z x' x 3) :=
  ⟨(cseg_one _ _ _).trans (cseg_zero _ _ _).symm, (cseg_one _ _ _).trans (cseg_one _ _ _).symm,
    (cseg_zero _ _ _).trans (cseg_one _ _ _).symm, (cseg_zero _ _ _).trans (cseg_zero _ _ _).symm⟩

end paths

end

end MathlibExt.KhesinClosed
