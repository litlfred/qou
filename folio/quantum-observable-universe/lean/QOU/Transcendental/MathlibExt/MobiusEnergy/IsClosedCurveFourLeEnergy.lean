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
import QOU.Transcendental.MathlibExt.MobiusEnergy.DefectNonneg
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveEnergyEq

/-!
# The Möbius energy of a closed curve: `four_le_energy`

Archimedean step: T3 `four_le_energy`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsClosedCurve
variable {p : ℝ} {γ : ℝ → E} (h : IsClosedCurve p γ)
include h

/-- **The Möbius energy of a closed curve is at least `4`** (Freedman–He–Wang). -/
theorem four_le_energy : 4 ≤ energy p γ := by
  rw [h.energy_eq]
  have : 0 ≤ ∫ t in (0)..p, ∫ s in (0)..p, defect γ t s :=
    intervalIntegral.integral_nonneg h.pos.le fun t _ => intervalIntegral.integral_nonneg h.pos.le fun s _ =>
      defect_nonneg (h.hasDerivAt s).differentiableAt
  linarith

end IsClosedCurve
end MobiusEnergy
