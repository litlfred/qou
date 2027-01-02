import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3.TargetEq

/-!
# The homogeneous nearly Kähler manifold `S³ × S³`, step 6 of 16: `stabiliser_eq`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.stabiliser_eq`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.SquareNK MathlibExt.DotCross

theorem stabiliser_eq {h : SS} (hh : h • charted.o = charted.o) : h = 1 :=
  (mul_one h).symm.trans hh

end QOU.Eightfold.ButruilleNK.SU2
