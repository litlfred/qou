import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.PiecewiseC1Rev

/-!
# Crossing numbers and winding numbers add up over edges: `piecewiseC1_piece`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 piecewiseC1_piece
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma piecewiseC1_piece {b : ℝ → M} (hb : PiecewiseC1 I b 1) {u v : ℝ} (hu : 0 ≤ u) (huv : u < v)
    (hv : v ≤ 1) : PiecewiseC1 I (piece b u v) 1 := by
  have h := piecewiseC1_affine hb (α := v - u) (β := u) (sub_pos.2 huv).ne' fun s hs => by
    have h1 := piece_mem huv.le hs
    rw [mul_comm, add_comm]
    exact ⟨hu.trans h1.1, h1.2.trans hv⟩
  have e : (fun s => b ((v - u) * s + u)) = piece b u v := funext fun s => congrArg b (by ring)
  rwa [e] at h

end MathlibExt.KhesinClosed
