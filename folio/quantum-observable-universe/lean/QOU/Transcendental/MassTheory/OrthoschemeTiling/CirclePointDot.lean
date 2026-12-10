import QOU.Transcendental.MassTheory.OrthoschemeTiling.MeasurableSetInscribedTriangle

/-!
# `OrthoschemeTiling`, step 10 of 19: `circlePoint_dot`

Split from `QOU.Transcendental.MassTheory.OrthoschemeTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeTiling.lean`.

Archimedean step: T1 circlePoint_dot
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- The point of the circle of radius `R` at angle `a`. -/
noncomputable def circlePoint (R a : ℝ) : ℝ × ℝ := (R * Real.cos a, R * Real.sin a)

/-- Testing a circle point against a chord direction sees only the angle
between them. -/
theorem circlePoint_dot (R a θ : ℝ) :
    (circlePoint R a).1 * Real.cos θ + (circlePoint R a).2 * Real.sin θ
      = R * Real.cos (a - θ) := by
  simp only [circlePoint, Real.cos_sub]; ring

end QOU.Archimedean.HyperbolicVolume
