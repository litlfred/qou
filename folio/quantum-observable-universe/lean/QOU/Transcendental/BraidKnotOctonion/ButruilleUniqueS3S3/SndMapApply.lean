import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS3S3.ContinuousConjSnd

/-!
# Uniqueness of the invariant nearly Kähler structure on `S³ × S³`, step 7 of 9: `sndMap_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS3S3`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.sndMap_apply`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped Manifold ContDiff Topology
open MathlibExt.DotCross MathlibExt.CrossSquare MathlibExt.LeftInvariantNK

/-- Conjugation by `u` in the second factor, as a homeomorphism. -/
def conjHomeo (u : SU 2) : SS ≃ₜ SS where
  toFun := conjSnd u
  invFun := conjSnd u⁻¹
  left_inv p := Prod.ext rfl (by simp [conjSnd, mul_assoc])
  right_inv p := Prod.ext rfl (by simp [conjSnd, mul_assoc])
  continuous_toFun := continuous_conjSnd u
  continuous_invFun := continuous_conjSnd u⁻¹

/-- The differential of `conjSnd`. -/
noncomputable def sndMap (ρ : V3 →ₗ[ℝ] V3) : E6 →L[ℝ] E6 :=
  (blocks.symm : V3 × V3 →L[ℝ] E6).comp
    (((ContinuousLinearMap.id ℝ V3).prodMap (LinearMap.toContinuousLinearMap ρ)).comp
      (blocks : E6 →L[ℝ] V3 × V3))

theorem sndMap_apply (ρ : V3 →ₗ[ℝ] V3) (v : E6) :
    sndMap ρ v = blocks.symm ((blocks v).1, ρ (blocks v).2) := rfl

end QOU.Eightfold.ButruilleNK.SU2
