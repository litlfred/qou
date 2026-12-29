import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.MSumRev

/-!
# Crossing numbers and winding numbers add up over edges: `isVar_windingNo`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 isVar_windingNo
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

/-- The angle along a curve off `η`. -/
lemma isVar_windingNo (he : ContinuousOn e (Icc 0 1))
    (hd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc 0 a, e s ≠ k.symm (η t)) :
    IsVar (fun s => circleMap k a η (e s)) 0 1 (2 * Real.pi * windingNo k a η e 1) := by
  have h := isVar_turn zero_le_one (continuousOn_circleMap_comp hk hη he hd)
  have h1 : 2 * Real.pi * windingNo k a η e 1 = turn (fun s => circleMap k a η (e s)) 0 1 := by
    rw [windingNo, mul_div_cancel₀ _ Real.two_pi_pos.ne']
  rwa [h1]

end wind

end MathlibExt.KhesinClosed
