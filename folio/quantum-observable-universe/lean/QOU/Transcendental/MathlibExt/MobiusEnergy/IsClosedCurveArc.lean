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
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveHasDerivAt
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurvePeriodicDeriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveSpeedPos
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveContDiffSpeed

/-!
# The Möbius energy of a closed curve: `arc`

Archimedean step: T3 `arc`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsClosedCurve
variable {p : ℝ} {γ : ℝ → E} (h : IsClosedCurve p γ)
include h

theorem arc : Arc p (arcLength γ p) (arcLength γ) fun t => ‖deriv γ t‖ where
  pos := h.pos
  hasDeriv s := h.contDiff_speed.continuous.integral_hasStrictDerivAt 0 s |>.hasDerivAt
  diff := h.contDiff_speed.differentiable (by simp)
  speed := h.speed_pos
  per s := by
    have hc := h.contDiff_speed.continuous
    have hp : Function.Periodic (fun t => ‖deriv γ t‖) p := fun t => by simp only [h.periodic_deriv t]
    have h1 := hp.intervalIntegral_add_eq s 0
    rw [zero_add] at h1
    rw [arcLength, arcLength, arcLength, ← h1,
      intervalIntegral.integral_add_adjacent_intervals (hc.intervalIntegrable _ _) (hc.intervalIntegrable _ _)]

end IsClosedCurve
end MobiusEnergy
