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
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsOpenCurveIntervalIntegrableSpeed

/-!
# The Möbius energy of a closed curve: `length_ne`

Archimedean step: T3 `length_ne`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

namespace IsOpenCurve
variable {η : ℝ → F} {a b : ℝ} (h : IsOpenCurve η a b)
include h

theorem length_ne {x s : ℝ} (hx : x ∈ Ioo a b) (hs : s ∈ Ioo a b) (hne : s ≠ x) :
    ∫ u in x..s, ‖deriv η u‖ ≠ 0 := by
  have key {x s : ℝ} (hx : x ∈ Ioo a b) (hs : s ∈ Ioo a b) (hxs : x < s) : 0 < ∫ u in x..s, ‖deriv η u‖ :=
    intervalIntegral.intervalIntegral_pos_of_pos_on (h.intervalIntegrable_speed hx hs)
      (fun y hy => norm_pos_iff.2 (h.regular y ⟨hx.1.trans hy.1, hy.2.trans hs.2⟩)) hxs
  rcases hne.lt_or_gt with h1 | h1
  · rw [intervalIntegral.integral_symm]; exact neg_ne_zero.2 (key hs hx h1).ne'
  · exact (key hx hs h1).ne'

end IsOpenCurve
end MobiusEnergy
