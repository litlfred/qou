import QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra.Rep1One

/-!
# The left multiplication of a vector

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.rep1_vec`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology

theorem rep1_vec (p : SU 2) (w : V3) :
    rep1 p (0, w) = (-dotProduct (im p) w, re p • w + crossProduct (im p) w) := by
  refine (lmulC_apply _ _).trans ?_
  refine quat_ext ?_ ?_ ?_ ?_ <;>
    simp [lmul_apply, qmul, quat, cross_apply, dotV]

end QOU.Eightfold.ButruilleNK.SU2
