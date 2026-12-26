import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.Darboux
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.Analysis.Calculus.LHopital
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Taylor
import Mathlib.Analysis.Convex.StrictConvexBetween
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.InnerProductSpace.Convex
import Mathlib.Analysis.Normed.Affine.Isometry
import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Geometry.Euclidean.Inversion.Calculus
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Measure.OpenPos
import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveExistsBound
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveMeasurableIntegrand

/-!
# The Möbius energy of a closed curve: `integrable_integrand`

Archimedean step: T3 `integrable_integrand`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsClosedCurve
variable {p : ℝ} {γ : ℝ → E} (h : IsClosedCurve p γ)
include h

/-- **The Möbius energy of a closed curve of class `C²` is finite**: its integrand is integrable on the torus. -/
theorem integrable_integrand : Integrable (Function.uncurry (integrand p γ))
    ((volume.restrict (Ioc 0 p)).prod (volume.restrict (Ioc 0 p))) := by
  obtain ⟨C, hC⟩ := h.exists_bound
  have hm := h.measurable_integrand.aestronglyMeasurable
    (μ := (volume.restrict (Ioc 0 p)).prod (volume.restrict (Ioc 0 p)))
  refine Integrable.of_bound hm C (.of_forall fun z => ?_)
  rw [Real.norm_eq_abs]
  exact hC z.1 z.2

end IsClosedCurve
end MobiusEnergy
