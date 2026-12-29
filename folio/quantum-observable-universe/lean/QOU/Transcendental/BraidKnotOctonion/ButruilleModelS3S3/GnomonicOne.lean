import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3.PairChartSymm

/-!
# The homogeneous nearly Kähler manifold `S³ × S³`, step 3 of 16: `gnomonic_one`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.gnomonic_one`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.SquareNK MathlibExt.DotCross

theorem gnomonic_one : gnomonic 1 = 0 := by
  change (re 1)⁻¹ • im 1 = 0
  rw [im_one, smul_zero]

end QOU.Eightfold.ButruilleNK.SU2
