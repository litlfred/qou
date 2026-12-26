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
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveChordLe
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsOpenCurveChordLe

/-!
# The Möbius energy of a closed curve: `openIntegrand_nonneg`

Archimedean step: T3 `openIntegrand_nonneg`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

namespace IsOpenCurve
variable {η : ℝ → F} {a b : ℝ} (h : IsOpenCurve η a b)
include h

theorem openIntegrand_nonneg {x s : ℝ} (hx : x ∈ Ioo a b) (hs : s ∈ Ioo a b) (hne : η s ≠ η x) :
    0 ≤ openIntegrand η x s := by
  have h1 : 0 < ‖η s - η x‖ := norm_pos_iff.2 (sub_ne_zero.2 hne)
  refine mul_nonneg (sub_nonneg.2 (one_div_le_one_div_of_le (by positivity) ?_)) (by positivity)
  rw [← sq_abs (∫ u in x..s, ‖deriv η u‖)]
  exact pow_le_pow_left₀ h1.le (h.chord_le hx hs) 2

end IsOpenCurve
end MobiusEnergy
