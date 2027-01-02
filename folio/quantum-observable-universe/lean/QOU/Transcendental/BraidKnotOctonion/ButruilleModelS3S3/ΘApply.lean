import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3.NJ₀Apply

/-!
# The homogeneous nearly Kähler manifold `S³ × S³`, step 11 of 16: `Θ_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.Θ_apply`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.SquareNK MathlibExt.DotCross

/-- The invariant coframe. -/
noncomputable def Θ (u : E6) : E6 →L[ℝ] E6 :=
  (blocks.symm : V3 × V3 →L[ℝ] E6).comp
    (((coframe (blocks u).1).prodMap (coframe (blocks u).2)).comp (blocks : E6 →L[ℝ] V3 × V3))

theorem Θ_apply (u v : E6) :
    Θ u v =
      blocks.symm (coframe (blocks u).1 (blocks v).1, coframe (blocks u).2 (blocks v).2) := rfl

end QOU.Eightfold.ButruilleNK.SU2
