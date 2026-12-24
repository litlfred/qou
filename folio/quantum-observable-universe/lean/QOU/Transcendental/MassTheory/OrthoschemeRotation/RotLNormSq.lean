import QOU.Transcendental.MassTheory.OrthoschemeRotation.MeasurePreservingRotE

/-!
# `OrthoschemeRotation`, step 7 of 16: `rotL_normSq`

Split from `QOU.Transcendental.MassTheory.OrthoschemeRotation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeRotation.lean`.

Archimedean step: T1 rotL_normSq
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-! ### 2. Rotation preserves the integrand

The base integrand `1/(2(R² − x² − y²))` sees the point only through
`x² + y²`, which is exactly what a rotation fixes.  This is why rotation
invariance of the base integral holds for THIS integrand; it is not a formal
consequence of measure-preservation alone. -/

/-- Rotation preserves the squared distance to the origin. -/
theorem rotL_normSq (θ : ℝ) (w : ℝ × ℝ) :
    (rotL θ w).1 ^ 2 + (rotL θ w).2 ^ 2 = w.1 ^ 2 + w.2 ^ 2 := by
  have hpyth := Real.sin_sq_add_cos_sq θ
  simp only [rotL_apply]
  linear_combination (w.1 ^ 2 + w.2 ^ 2) * hpyth

end QOU.Archimedean.HyperbolicVolume
