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
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsOpenCurveContinuousOnSpeed

/-!
# The Möbius energy of a closed curve: `intervalIntegrable_speed`

Archimedean step: T3 `intervalIntegrable_speed`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

namespace IsOpenCurve
variable {η : ℝ → F} {a b : ℝ} (h : IsOpenCurve η a b)
include h

theorem intervalIntegrable_speed {x s : ℝ} (hx : x ∈ Ioo a b) (hs : s ∈ Ioo a b) :
    IntervalIntegrable (fun s => ‖deriv η s‖) volume x s :=
  (h.continuousOn_speed.mono (ordConnected_Ioo.uIcc_subset hx hs)).intervalIntegrable

end IsOpenCurve
end MobiusEnergy
