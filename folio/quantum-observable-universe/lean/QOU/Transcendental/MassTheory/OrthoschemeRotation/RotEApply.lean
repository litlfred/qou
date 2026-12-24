import QOU.Transcendental.MassTheory.OrthoschemeRotation.RotLNegRotL

/-!
# `OrthoschemeRotation`, step 4 of 16: `rotE_apply`

Split from `QOU.Transcendental.MassTheory.OrthoschemeRotation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeRotation.lean`.

Archimedean step: T1 rotE_apply
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **Rotation as a measurable equivalence**, with `rot (−θ)` as inverse. -/
noncomputable def rotE (θ : ℝ) : (ℝ × ℝ) ≃ᵐ (ℝ × ℝ) where
  toFun := rotL θ
  invFun := rotL (-θ)
  left_inv := rotL_neg_rotL θ
  right_inv := by
    intro w
    have h := rotL_neg_rotL (-θ) w
    simpa using h
  measurable_toFun := by
    refine Measurable.prodMk ?_ ?_ <;> fun_prop
  measurable_invFun := by
    refine Measurable.prodMk ?_ ?_ <;> fun_prop

@[simp] theorem rotE_apply (θ : ℝ) (w : ℝ × ℝ) : rotE θ w = rotL θ w := rfl

end QOU.Archimedean.HyperbolicVolume
