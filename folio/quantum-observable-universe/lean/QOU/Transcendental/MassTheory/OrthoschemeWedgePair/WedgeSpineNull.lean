import QOU.Transcendental.MassTheory.OrthoschemeWedgePair.MeasurableSetWedgeSpine

/-!
# `OrthoschemeWedgePair`, step 6 of 13: `wedgeSpine_null`

Split from `QOU.Transcendental.MassTheory.OrthoschemeWedgePair` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeWedgePair.lean`.

Archimedean step: T1 wedgeSpine_null
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- The spine is null — a segment in the plane. -/
theorem wedgeSpine_null (R ψ : ℝ) : (volume : Measure (ℝ × ℝ)) (wedgeSpine R ψ) = 0 := by
  rw [wedgeSpine, Measure.volume_eq_prod, Measure.prod_prod, Real.volume_singleton, mul_zero]

end QOU.Archimedean.HyperbolicVolume
