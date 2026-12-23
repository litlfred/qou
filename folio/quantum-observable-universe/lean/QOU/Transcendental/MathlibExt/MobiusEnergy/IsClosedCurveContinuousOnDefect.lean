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
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveContDiffDeriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveNeOfMemIoo

/-!
# The Möbius energy of a closed curve: `continuousOn_defect`

Archimedean step: T3 `continuousOn_defect`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsClosedCurve
variable {p : ℝ} {γ : ℝ → E} (h : IsClosedCurve p γ)
include h

theorem continuousOn_defect (t : ℝ) : ContinuousOn (defect γ t) (Ioo t (t + p)) := by
  have hγ := h.smooth.continuous
  have hd := h.contDiff_deriv.continuous
  have hne (s : ℝ) (hs : s ∈ Ioo t (t + p)) : ‖γ s - γ t‖ ≠ 0 :=
    norm_ne_zero_iff.2 (sub_ne_zero.2 (h.ne_of_mem_Ioo hs))
  refine ContinuousOn.sub (ContinuousOn.div ?_ (by fun_prop) fun s hs => pow_ne_zero 2 (hne s hs))
    (ContinuousOn.div ?_ (by fun_prop) fun s hs => pow_ne_zero 4 (hne s hs))
  · exact ((hd.norm.mul continuous_const).add (hd.inner continuous_const)).continuousOn
  · exact ((continuous_const.mul (hd.inner (hγ.sub continuous_const))).mul
      (continuous_const.inner (hγ.sub continuous_const))).continuousOn

end IsClosedCurve
end MobiusEnergy
