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
import QOU.Transcendental.MathlibExt.MobiusEnergy.ArcIntegralSub
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveContDiffSpeed
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveArc
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurvePeriodicIntegrand
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveIntervalIntegrableInner
import QOU.Transcendental.MathlibExt.MobiusEnergy.DefectPeriodic
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveIntegralIntegrand

/-!
# The Möbius energy of a closed curve: `energy_eq`

Archimedean step: T3 `energy_eq`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsClosedCurve
variable {p : ℝ} {γ : ℝ → E} (h : IsClosedCurve p γ)
include h

/-- **The cosine formula** (Doyle and Schramm): the energy is `4` plus an integral of a nonnegative function which only
involves angles and cross ratios. -/
theorem energy_eq : energy p γ = 4 + ∫ t in (0)..p, ∫ s in (0)..p, defect γ t s := by
  have e (t : ℝ) : ∫ s in (0)..p, defect γ t s
      = (∫ s in (0)..p, integrand p γ t s) - 4 / arcLength γ p * ‖deriv γ t‖ := by
    have a := (h.periodic_integrand t).intervalIntegral_add_eq 0 t
    have b := (defect_periodic h.periodic t).intervalIntegral_add_eq 0 t
    rw [zero_add] at a b
    rw [a, b, (h.integral_integrand t).2]; ring
  simp only [e]
  rw [intervalIntegral.integral_sub h.intervalIntegrable_inner
    ((continuous_const.fun_mul h.contDiff_speed.continuous).intervalIntegrable _ _), intervalIntegral.integral_const_mul]
  change energy p γ = 4 + (energy p γ - 4 / arcLength γ p * arcLength γ p)
  rw [div_mul_cancel₀ _ ((strictMono_of_hasDerivAt_pos h.arc.hasDeriv h.arc.speed).pos_of_map_add h.arc.per h.arc.pos).ne']; ring

end IsClosedCurve
end MobiusEnergy
