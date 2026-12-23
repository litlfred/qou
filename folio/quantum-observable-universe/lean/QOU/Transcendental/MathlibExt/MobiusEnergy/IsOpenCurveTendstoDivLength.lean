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
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsOpenCurveTendstoAbsLength

/-!
# The Möbius energy of a closed curve: `tendsto_div_length`

Archimedean step: T3 `tendsto_div_length`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

namespace IsOpenCurve
variable {η : ℝ → F} {a b : ℝ} (h : IsOpenCurve η a b)
include h

/-- The primitive of the subtracted term vanishes at the ends. -/
theorem tendsto_div_length {x : ℝ} (hx : x ∈ Ioo a b) (c : ℝ) {l : Filter ℝ} (hl : ∀ᶠ s in l, s ∈ Ioo a b)
    (ht : Tendsto (fun s => ‖η s‖) l atTop) :
    Tendsto (fun s => c / ∫ u in x..s, ‖deriv η u‖) l (𝓝 0) := by
  rw [tendsto_zero_iff_abs_tendsto_zero]
  refine (tendsto_const_nhds.div_atTop (h.tendsto_abs_length hx hl ht) : Tendsto (fun s => |c| / _) l _).congr fun s => ?_
  simp only [Function.comp, abs_div]

end IsOpenCurve
end MobiusEnergy
