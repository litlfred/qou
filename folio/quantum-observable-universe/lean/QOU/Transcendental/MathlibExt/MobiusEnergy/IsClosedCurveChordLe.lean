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
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveArc

/-!
# The Möbius energy of a closed curve: `chord_le`

Archimedean step: T3 `chord_le`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsClosedCurve
variable {p : ℝ} {γ : ℝ → E} (h : IsClosedCurve p γ)
include h

theorem chord_le {t s : ℝ} (hs : t ≤ s) : ‖γ s - γ t‖ ≤ arcLength γ s - arcLength γ t := by
  refine image_norm_le_of_norm_deriv_right_le_deriv_boundary (f := fun x => γ x - γ t) (f' := deriv γ)
    (B := fun x => arcLength γ x - arcLength γ t) (B' := fun x => ‖deriv γ x‖)
    (h.smooth.continuous.sub continuous_const).continuousOn
    (fun x _ => ((h.hasDerivAt x).sub_const _).hasDerivWithinAt) (by simp)
    (fun x => (h.arc.hasDeriv x).sub_const _) (fun x _ => le_rfl) ⟨hs, le_rfl⟩

end IsClosedCurve
end MobiusEnergy
