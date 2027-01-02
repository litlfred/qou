import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3.GnomonicOne

/-!
# The homogeneous nearly Kähler manifold `S³ × S³`, step 4 of 16: `one_mem`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.one_mem`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.SquareNK MathlibExt.DotCross

theorem one_mem : (1 : SU 2) ∈ gnomonic.source := by
  change 0 < re 1
  rw [re_one]; exact one_pos

end QOU.Eightfold.ButruilleNK.SU2
