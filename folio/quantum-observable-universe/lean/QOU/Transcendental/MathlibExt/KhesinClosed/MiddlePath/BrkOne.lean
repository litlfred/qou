import QOU.Transcendental.MathlibExt.KhesinClosed.MiddlePath.BrkZero

/-!
# Paths through a middle point: `brk_one`

One step towards `link_err`; see `MiddlePath.lean`.

Archimedean step: T1 brk_one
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
lemma brk_one (A B : R3) (x' x : M) : brk k ρ A B x' x 1 = k.symm (tip k ρ x) := by
  rw [brk, jn, if_neg (by norm_num)]; norm_num [cseg_one]

end paths

end

end MathlibExt.KhesinClosed
