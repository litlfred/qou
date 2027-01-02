import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahlerData
import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3
import MathlibExt.CrossAutomorphism

/-!
# Uniqueness of the invariant nearly Kähler structure on `S³ × S³`, step 1 of 9: `blockForm_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS3S3`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.blockForm_apply`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped Manifold ContDiff Topology
open MathlibExt.DotCross MathlibExt.CrossSquare MathlibExt.LeftInvariantNK

/-- The metric of invariant data on `ℝ³ × ℝ³`. -/
noncomputable def blockForm (D : InvariantNK charted) : (V3 × V3) →ₗ[ℝ] (V3 × V3) →ₗ[ℝ] ℝ :=
  LinearMap.mk₂ ℝ (fun X Y => D.g₀ (blocks.symm X) (blocks.symm Y))
    (fun _ _ _ => by simp) (fun _ _ _ => by simp) (fun _ _ _ => by simp) (fun _ _ _ => by simp)

theorem blockForm_apply (D : InvariantNK charted) (X Y : V3 × V3) :
    blockForm D X Y = D.g₀ (blocks.symm X) (blocks.symm Y) := rfl

end QOU.Eightfold.ButruilleNK.SU2
