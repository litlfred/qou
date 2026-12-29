import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.WindingNoJn

/-!
# Crossing numbers and winding numbers add up over edges: `windingNo_rev`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 windingNo_rev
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

/-- The winding number of the reversed curve. -/
theorem windingNo_rev (he : ContinuousOn e (Icc 0 1))
    (hd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc 0 a, e s ≠ k.symm (η t)) :
    windingNo k a η (rev 1 e) 1 = -windingNo k a η e 1 := by
  refine windingNo_of_isVar ?_
  rw [mul_neg]
  exact (isVar_windingNo hk hη he hd).comp_neg (σ := fun s => 1 - s) (by fun_prop)
    (fun u hu => ⟨by linarith [hu.2], by linarith [hu.1]⟩) (by norm_num) (by norm_num)

end wind

end MathlibExt.KhesinClosed
