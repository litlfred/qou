import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3.PairChartApply

/-!
# The homogeneous nearly Kähler manifold `S³ × S³`, step 2 of 16: `pairChart_symm`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.pairChart_symm`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.SquareNK MathlibExt.DotCross

theorem pairChart_symm (u : E6) :
    pairChart.symm u = (gnomonic.symm (blocks u).1, gnomonic.symm (blocks u).2) := rfl

end QOU.Eightfold.ButruilleNK.SU2
