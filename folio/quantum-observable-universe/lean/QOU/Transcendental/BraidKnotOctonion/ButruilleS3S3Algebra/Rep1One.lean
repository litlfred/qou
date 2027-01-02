import QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra.QDiff

/-!
# The left multiplication of the unit

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.rep1_one`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology

theorem rep1_one (p : SU 2) : rep1 p (1, 0) = (re p, im p) := lmul_apply_one (quat p)

end QOU.Eightfold.ButruilleNK.SU2
