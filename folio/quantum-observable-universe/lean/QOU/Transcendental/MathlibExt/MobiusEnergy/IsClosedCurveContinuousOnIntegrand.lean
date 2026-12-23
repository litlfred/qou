import MathlibExt.Order.PeriodicArc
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
import QOU.Transcendental.MathlibExt.MobiusEnergy.NormCoeEqMin
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveContDiffSpeed
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveArc
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveContinuousArcLength

/-!
# The Möbius energy of a closed curve: `continuousOn_integrand`

Archimedean step: T3 `continuousOn_integrand`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsClosedCurve
variable {p : ℝ} {γ : ℝ → E} (h : IsClosedCurve p γ)
include h

theorem continuousOn_integrand (t : ℝ) : ContinuousOn (integrand p γ t) (Ioo t (t + p)) := by
  have hS := h.continuous_arcLength
  have hγ := h.smooth.continuous
  have hv := h.contDiff_speed.continuous
  refine ContinuousOn.mul (ContinuousOn.sub ?_ ?_) (hv.mul continuous_const).continuousOn
  · exact continuousOn_const.div (by fun_prop) fun s hs =>
      pow_ne_zero 2 (norm_ne_zero_iff.2 (sub_ne_zero.2 (h.periodic.ne_of_mem_Ioo h.pos h.injOn hs)))
  · have hq : Continuous fun s : ℝ => ((arcLength γ s - arcLength γ t : ℝ) : AddCircle (arcLength γ p)) :=
      (AddCircle.continuous_mk' _).comp (by fun_prop)
    refine continuousOn_const.div (hq.norm.pow 2).continuousOn fun s hs => ?_
    have := (strictMono_of_hasDerivAt_pos h.arc.hasDeriv h.arc.speed).sub_mem_Ioo_of_map_add h.arc.per hs
    rw [norm_coe_eq_min this.1.le this.2.le]
    exact pow_ne_zero 2 (lt_min this.1 (sub_pos.2 this.2)).ne'

end IsClosedCurve
end MobiusEnergy
