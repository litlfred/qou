import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.IsVarWindingNo

/-!
# Crossing numbers and winding numbers add up over edges: `windingNo_of_isVar`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 windingNo_of_isVar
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
lemma windingNo_of_isVar {w : ℝ} (h : IsVar (fun s => circleMap k a η (e s)) 0 1
    (2 * Real.pi * w)) : windingNo k a η e 1 = w := by
  rw [windingNo, h.turn_eq zero_le_one, mul_div_cancel_left₀ _ Real.two_pi_pos.ne']

end wind

end MathlibExt.KhesinClosed
