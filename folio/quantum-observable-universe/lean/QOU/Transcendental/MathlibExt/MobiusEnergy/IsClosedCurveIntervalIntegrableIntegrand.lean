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
# The Möbius energy of a closed curve: `intervalIntegrable_integrand`

Archimedean step: T3 `intervalIntegrable_integrand`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsClosedCurve
variable {p : ℝ} {γ : ℝ → E} (h : IsClosedCurve p γ)
include h

theorem intervalIntegrable_integrand (t a b : ℝ) : IntervalIntegrable (integrand p γ t) volume a b := by
  obtain ⟨C, hC⟩ := h.exists_bound
  have hm : Measurable (integrand p γ t) :=
    Measurable.of_uncurry_left h.measurable_integrand
  have : IsFiniteMeasure (volume.restrict (uIoc a b)) := by rw [uIoc]; infer_instance
  refine intervalIntegrable_iff.2 (Integrable.of_bound (μ := volume.restrict _) hm.aestronglyMeasurable C
    (.of_forall fun s => ?_))
  rw [Real.norm_eq_abs]
  exact hC t s

end IsClosedCurve
end MobiusEnergy
