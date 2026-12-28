import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler
import QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart
import MathlibExt.SquareNearlyKahler
import MathlibExt.ThreeSymmetricModels
import Mathlib.Tactic

/-!
# The homogeneous nearly Kähler manifold `S³ × S³`, step 1 of 16: `pairChart_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.pairChart_apply`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.SquareNK MathlibExt.DotCross

/-- The tangent space `𝔰𝔲(2) ⊕ 𝔰𝔲(2)`, in two blocks. -/
noncomputable def blocks : E6 ≃L[ℝ] V3 × V3 :=
  (EuclideanSpace.equiv (Fin 6) ℝ).trans
    ((LinearEquiv.funCongrLeft ℝ ℝ (finSumFinEquiv (m := 3) (n := 3))).trans
      (LinearEquiv.sumArrowLequivProdArrow (Fin 3) (Fin 3) ℝ ℝ)).toContinuousLinearEquiv

/-- The group `SU(2) × SU(2)`. -/
abbrev SS : Type := SU 2 × SU 2

/-- The product of the gnomonic charts. -/
noncomputable def pairChart : OpenPartialHomeomorph SS E6 :=
  (gnomonic.prod gnomonic).transHomeomorph blocks.symm.toHomeomorph

theorem pairChart_apply (p : SS) :
    pairChart p = blocks.symm (gnomonic p.1, gnomonic p.2) := rfl

end QOU.Eightfold.ButruilleNK.SU2
