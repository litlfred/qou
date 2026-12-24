import QOU.Transcendental.MassTheory.OrthoschemeWedgePair

/-!
# `OrthoschemeRotation`, step 1 of 16: `rotL_apply`

Split from `QOU.Transcendental.MassTheory.OrthoschemeRotation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeRotation.lean`.

Archimedean step: T1 rotL_apply
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-! ### 1. Rotation as a linear map, and its determinant -/

/-- **Rotation of the plane by `θ`**, as an `ℝ`-linear map. -/
noncomputable def rotL (θ : ℝ) : (ℝ × ℝ) →ₗ[ℝ] (ℝ × ℝ) where
  toFun w := (w.1 * Real.cos θ - w.2 * Real.sin θ, w.1 * Real.sin θ + w.2 * Real.cos θ)
  map_add' := by intro a b; simp [Prod.ext_iff]; constructor <;> ring
  map_smul' := by intro c a; simp [Prod.ext_iff]; constructor <;> ring

@[simp] theorem rotL_apply (θ : ℝ) (w : ℝ × ℝ) :
    rotL θ w = (w.1 * Real.cos θ - w.2 * Real.sin θ, w.1 * Real.sin θ + w.2 * Real.cos θ) :=
  rfl

end QOU.Archimedean.HyperbolicVolume
