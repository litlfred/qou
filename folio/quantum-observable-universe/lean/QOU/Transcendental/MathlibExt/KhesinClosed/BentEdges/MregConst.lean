import QOU.Transcendental.MathlibExt.KhesinClosed.BentEdges.MregOfChart

/-!
# Edges in general position: `mreg_const`

One step towards `ae_mcross_bent`; see `BentEdges.lean`.

Archimedean step: T2 mreg_const
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma mreg_const (a : ℝ) (P : M) : MReg I a fun _ : ℝ => P :=
  fun _ _ _ => Reg.of_contDiff a contDiff_const

end MathlibExt.KhesinClosed
