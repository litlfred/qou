import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.PiecewiseC1Affine

/-!
# Crossing numbers and winding numbers add up over edges: `piecewiseC1_rev`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 piecewiseC1_rev
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma piecewiseC1_rev {b : ℝ → M} (hb : PiecewiseC1 I b 1) : PiecewiseC1 I (rev 1 b) 1 := by
  have h := piecewiseC1_affine hb (α := -1) (β := 1) (by norm_num)
    fun s hs => ⟨by linarith [hs.2], by linarith [hs.1]⟩
  have e : (fun s => b (-1 * s + 1)) = rev 1 b := funext fun s => congrArg b (by ring)
  rwa [e] at h

end MathlibExt.KhesinClosed
