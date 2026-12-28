import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3.ΘApply

/-!
# The homogeneous nearly Kähler manifold `S³ × S³`, step 12 of 16: `hasFDerivAt_Θ`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.hasFDerivAt_Θ`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.SquareNK MathlibExt.DotCross

theorem hasFDerivAt_Θ (u : E6) :
    HasFDerivAt (charted.move (charted.φ.symm u : SS)⁻¹) (Θ u) u := by
  have h1 := (hasFDerivAt_coframe (blocks u).1).prodMap (blocks u)
    (hasFDerivAt_coframe (blocks u).2)
  exact blocks.symm.hasFDerivAt.comp u (h1.comp u blocks.hasFDerivAt)

end QOU.Eightfold.ButruilleNK.SU2
