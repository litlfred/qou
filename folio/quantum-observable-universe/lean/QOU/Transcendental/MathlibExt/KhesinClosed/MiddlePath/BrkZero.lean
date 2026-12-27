import QOU.Transcendental.MathlibExt.KhesinClosed.MiddlePath.PiecewiseBrk

/-!
# Paths through a middle point: `brk_zero`

One step towards `link_err`; see `MiddlePath.lean`.

Archimedean step: T1 brk_zero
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

omit [ChartedSpace H M] [MeasurableSpace M] hk hρ in
lemma brk_zero (A B : R3) (x' x : M) : brk k ρ A B x' x 0 = k.symm (tip k ρ x') := by
  rw [brk, jn_left _ _ (by norm_num), mul_zero, cseg_zero]

end paths

end

end MathlibExt.KhesinClosed
