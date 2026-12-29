import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS3S3.BlockFormApply

/-!
# Uniqueness of the invariant nearly Kähler structure on `S³ × S³`, step 2 of 9: `blockEndo_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS3S3`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.blockEndo_apply`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped Manifold ContDiff Topology
open MathlibExt.DotCross MathlibExt.CrossSquare MathlibExt.LeftInvariantNK

/-- The almost complex structure of invariant data on `ℝ³ × ℝ³`. -/
noncomputable def blockEndo (D : InvariantNK charted) : (V3 × V3) →ₗ[ℝ] V3 × V3 :=
  (blocks : E6 →L[ℝ] V3 × V3).toLinearMap ∘ₗ D.J₀.toLinearMap ∘ₗ
    (blocks.symm : V3 × V3 →L[ℝ] E6).toLinearMap

theorem blockEndo_apply (D : InvariantNK charted) (X : V3 × V3) :
    blockEndo D X = blocks (D.J₀ (blocks.symm X)) := rfl

end QOU.Eightfold.ButruilleNK.SU2
