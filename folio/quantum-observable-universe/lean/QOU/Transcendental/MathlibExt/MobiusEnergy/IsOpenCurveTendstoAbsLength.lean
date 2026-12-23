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
# The Möbius energy of a closed curve: `tendsto_abs_length`

Archimedean step: T3 `tendsto_abs_length`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

namespace IsOpenCurve
variable {η : ℝ → F} {a b : ℝ} (h : IsOpenCurve η a b)
include h

theorem tendsto_abs_length {x : ℝ} (hx : x ∈ Ioo a b) {l : Filter ℝ} (hl : ∀ᶠ s in l, s ∈ Ioo a b)
    (ht : Tendsto (fun s => ‖η s‖) l atTop) : Tendsto (fun s => |∫ u in x..s, ‖deriv η u‖|) l atTop := by
  refine tendsto_atTop_mono' l ?_ (tendsto_atTop_add_const_right l (-‖η x‖) ht)
  filter_upwards [hl] with s hs
  have := norm_sub_norm_le (η s) (η x)
  linarith [h.chord_le hx hs]

end IsOpenCurve
end MobiusEnergy
