import QOU.Transcendental.MassTheory.OrthoschemeTiling.InscribedTriangleSubsetMilnorWedgesOfNe

/-!
# `OrthoschemeTiling`, step 15 of 19: `perpFunctional_apply`

Split from `QOU.Transcendental.MassTheory.OrthoschemeTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeTiling.lean`.

Archimedean step: T1 perpFunctional_apply
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-! ### 7. The exceptional set is null

The three edge lines.  Larger than the three spine SEGMENTS that actually get
lost, but null for a much cheaper reason: each is the kernel of a nonzero
linear functional. -/

/-- The functional whose kernel is the edge line in direction `φ`. -/
noncomputable def perpFunctional (φ : ℝ) : (ℝ × ℝ) →ₗ[ℝ] ℝ where
  toFun w := -(w.1 * Real.sin φ) + w.2 * Real.cos φ
  map_add' := by intro a b; simp; ring
  map_smul' := by intro c a; simp; ring

@[simp] theorem perpFunctional_apply (φ : ℝ) (w : ℝ × ℝ) :
    perpFunctional φ w = -(w.1 * Real.sin φ) + w.2 * Real.cos φ := rfl

end QOU.Archimedean.HyperbolicVolume
