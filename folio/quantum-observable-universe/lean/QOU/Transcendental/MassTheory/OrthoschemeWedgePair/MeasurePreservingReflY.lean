import QOU.Transcendental.MassTheory.OrthoschemeWedgePair.ReflYApply

/-!
# `OrthoschemeWedgePair`, step 2 of 13: `measurePreserving_reflY`

Split from `QOU.Transcendental.MassTheory.OrthoschemeWedgePair` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeWedgePair.lean`.

Archimedean step: T1 measurePreserving_reflY
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- Reflection preserves Lebesgue measure on the plane: the identity on the
first factor, negation on the second, and `volume` on `ℝ` is neg-invariant. -/
theorem measurePreserving_reflY :
    MeasurePreserving reflY (volume : Measure (ℝ × ℝ)) (volume : Measure (ℝ × ℝ)) := by
  have h : MeasurePreserving (Prod.map (id : ℝ → ℝ) (Neg.neg : ℝ → ℝ))
      ((volume : Measure ℝ).prod (volume : Measure ℝ))
      ((volume : Measure ℝ).prod (volume : Measure ℝ)) :=
    (MeasurePreserving.id (volume : Measure ℝ)).prod
      (Measure.measurePreserving_neg (volume : Measure ℝ))
  rw [Measure.volume_eq_prod]
  exact h

end QOU.Archimedean.HyperbolicVolume
