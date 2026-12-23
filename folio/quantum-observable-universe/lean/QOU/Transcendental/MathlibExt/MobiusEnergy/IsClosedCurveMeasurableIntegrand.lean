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
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveContDiffSpeed
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveContinuousArcLength

/-!
# The Möbius energy of a closed curve: `measurable_integrand`

Archimedean step: T3 `measurable_integrand`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsClosedCurve
variable {p : ℝ} {γ : ℝ → E} (h : IsClosedCurve p γ)
include h

theorem measurable_integrand : Measurable (Function.uncurry (integrand p γ)) := by
  have hS := h.continuous_arcLength
  have hγ := h.smooth.continuous
  have hv := h.contDiff_speed.continuous
  have hq : Continuous fun z : ℝ × ℝ =>
      ((arcLength γ z.2 - arcLength γ z.1 : ℝ) : AddCircle (arcLength γ p)) :=
    (AddCircle.continuous_mk' _).comp (by fun_prop)
  have h1 : Measurable fun z : ℝ × ℝ => ‖γ z.2 - γ z.1‖ := Continuous.measurable (by fun_prop)
  have h2 : Measurable fun z : ℝ × ℝ => ‖deriv γ z.2‖ * ‖deriv γ z.1‖ :=
    ((hv.comp continuous_snd).mul (hv.comp continuous_fst)).measurable
  exact (((h1.pow_const 2).const_div 1).sub ((hq.norm.measurable.pow_const 2).const_div 1)).mul h2

end IsClosedCurve
end MobiusEnergy
