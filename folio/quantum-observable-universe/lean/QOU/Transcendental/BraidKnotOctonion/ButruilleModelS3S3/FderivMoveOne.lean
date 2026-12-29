import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3.StabiliserEq

/-!
# The homogeneous nearly Kähler manifold `S³ × S³`, step 7 of 16: `fderiv_move_one`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.fderiv_move_one`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.SquareNK MathlibExt.DotCross

theorem fderiv_move_one : fderiv ℝ (charted.move 1) 0 = ContinuousLinearMap.id ℝ E6 := by
  have h : charted.move 1 = id := funext fun u => by
    change pairChart ((1 : SS) * pairChart.symm u) = u
    rw [one_mul]
    exact charted.φ.right_inv (by rw [target_eq]; trivial)
  rw [h]; exact fderiv_id

end QOU.Eightfold.ButruilleNK.SU2
