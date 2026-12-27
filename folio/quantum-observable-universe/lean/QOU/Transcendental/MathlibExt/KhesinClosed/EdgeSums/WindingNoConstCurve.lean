import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.WindingNoOfIsVar

/-!
# Crossing numbers and winding numbers add up over edges: `windingNo_const_curve`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 windingNo_const_curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

section wind

variable [T2Space M] {k : OpenPartialHomeomorph M R3} (hk : k.target = univ) {a : ℝ} {η : ℝ → R3}
  (hη : GaussLinking.ClosedCurve a η) {e e' : ℝ → M}
include hk hη

omit [T2Space M] hk hη in
lemma windingNo_const_curve (P : M) : windingNo k a η (fun _ => P) 1 = 0 :=
  windingNo_of_isVar (by rw [mul_zero]; exact IsVar.const _ _ _)

end wind

end MathlibExt.KhesinClosed
