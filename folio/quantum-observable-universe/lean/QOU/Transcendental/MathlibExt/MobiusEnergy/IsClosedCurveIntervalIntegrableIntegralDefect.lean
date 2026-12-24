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
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveContDiffSpeed
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurvePeriodicIntegrand
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveIntervalIntegrableInner
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveIntegralIntegrand
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveIntegralDefectEq

/-!
# The Möbius energy of a closed curve: `intervalIntegrable_integral_defect`

Archimedean step: T3 `intervalIntegrable_integral_defect`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsClosedCurve
variable {p : ℝ} {γ : ℝ → E} (h : IsClosedCurve p γ)
include h

theorem intervalIntegrable_integral_defect :
    IntervalIntegrable (fun t => ∫ s in (0)..p, defect γ t s) volume 0 p := by
  refine (h.intervalIntegrable_inner.sub ((continuous_const.mul h.contDiff_speed.continuous).intervalIntegrable
    (μ := volume) (a := 0) (b := p) (u := fun t => 4 / arcLength γ p * ‖deriv γ t‖))).congr fun t _ => ?_
  have a := (h.periodic_integrand t).intervalIntegral_add_eq 0 t
  rw [zero_add] at a
  rw [a, h.integral_defect_eq, (h.integral_integrand t).2]; ring

end IsClosedCurve
end MobiusEnergy
