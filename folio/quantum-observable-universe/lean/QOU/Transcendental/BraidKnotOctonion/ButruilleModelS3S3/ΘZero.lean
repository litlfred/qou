import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3.ContDiffΘ

/-!
# The homogeneous nearly Kähler manifold `S³ × S³`, step 14 of 16: `Θ_zero`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.Θ_zero`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.SquareNK MathlibExt.DotCross

theorem Θ_zero : Θ 0 = ContinuousLinearMap.id ℝ E6 := by
  ext1 v
  rw [Θ_apply, map_zero, Prod.fst_zero, Prod.snd_zero, coframe_zero]
  exact blocks.symm_apply_apply v

end QOU.Eightfold.ButruilleNK.SU2
