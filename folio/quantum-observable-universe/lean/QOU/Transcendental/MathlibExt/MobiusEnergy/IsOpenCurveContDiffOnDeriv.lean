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

/-!
# The Möbius energy of a closed curve: `contDiffOn_deriv`

Archimedean step: T3 `contDiffOn_deriv`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

namespace IsOpenCurve
variable {η : ℝ → F} {a b : ℝ} (h : IsOpenCurve η a b)
include h

theorem contDiffOn_deriv : ContDiffOn ℝ 1 (deriv η) (Ioo a b) :=
  ((contDiffOn_succ_iff_deriv_of_isOpen (n := 1) isOpen_Ioo).1 h.smooth).2.2

end IsOpenCurve
end MobiusEnergy
