import QOU.Transcendental.MassTheory.OrthoschemeRotation.WedgeAtSubsetDisk

/-!
# `OrthoschemeRotation`, step 14 of 16: `baseIntegrand_rotL`

Split from `QOU.Transcendental.MassTheory.OrthoschemeRotation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeRotation.lean`.

Archimedean step: T1 baseIntegrand_rotL
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-! ### 4. H4-5c-i — the wedge value at any axis -/

/-- The base integrand is rotation-invariant: it sees the point only through
`x² + y²`. -/
theorem baseIntegrand_rotL (R θ : ℝ) (w : ℝ × ℝ) :
    ENNReal.ofReal (1 / (2 * (R ^ 2 - (rotL θ w).1 ^ 2 - (rotL θ w).2 ^ 2)))
      = ENNReal.ofReal (1 / (2 * (R ^ 2 - w.1 ^ 2 - w.2 ^ 2))) := by
  have h := rotL_normSq θ w
  have : R ^ 2 - (rotL θ w).1 ^ 2 - (rotL θ w).2 ^ 2 = R ^ 2 - w.1 ^ 2 - w.2 ^ 2 := by linarith
  rw [this]

end QOU.Archimedean.HyperbolicVolume
