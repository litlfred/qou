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
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurvePeriodicDeriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveContDiffSpeed
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveArc
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurvePeriodicIntegrand
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurvePeriodicIntegrandLeft
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveIntervalIntegrableInner
import QOU.Transcendental.MathlibExt.MobiusEnergy.IntegralOpenIntegrand

/-!
# The Möbius energy of a closed curve: `openEnergy_eq`

Archimedean step: T3 `openEnergy_eq`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [NormedAddCommGroup F] [InnerProductSpace ℝ F]
variable {p t : ℝ} {γ : ℝ → E} {η : ℝ → F} {r : ℝ → ℝ}

/-- **The Möbius energy drops by `4` when a point of the curve goes to infinity**, chord form. -/
theorem openEnergy_eq (h : IsClosedCurve p γ) (hη : IsOpenCurve η t (t + p))
    (hr : ChordRelatedOn γ η r (Ioo t (t + p))) : openEnergy η t (t + p) = energy p γ - 4 := by
  have hlt := hη.lt
  have hc : Continuous fun x => 4 / arcLength γ p * ‖deriv γ x‖ := continuous_const.mul h.contDiff_speed.continuous
  have hper : Function.Periodic (fun x => ∫ s in (0)..p, integrand p γ x s) p := fun x =>
    intervalIntegral.integral_congr fun s _ => h.periodic_integrand_left s x
  have hin (x : ℝ) : ∫ s in t..t + p, integrand p γ x s = ∫ s in (0)..p, integrand p γ x s := by
    have := (h.periodic_integrand x).intervalIntegral_add_eq t 0
    rwa [zero_add] at this
  have e1 : openEnergy η t (t + p)
      = ∫ x in t..t + p, ((∫ s in (0)..p, integrand p γ x s) - 4 / arcLength γ p * ‖deriv γ x‖) := by
    rw [openEnergy, intervalIntegral.integral_of_le hlt.le, intervalIntegral.integral_of_le hlt.le,
      integral_Ioc_eq_integral_Ioo, integral_Ioc_eq_integral_Ioo]
    exact setIntegral_congr_fun measurableSet_Ioo fun x hx => by
      simp only [(integral_openIntegrand h hη hr hx).2, hin]
  have hperv : Function.Periodic (fun x => 4 / arcLength γ p * ‖deriv γ x‖) p := fun x => by
    simp only [h.periodic_deriv x]
  have e2 := (hper.sub hperv).intervalIntegral_add_eq t 0
  simp only [Pi.sub_apply, zero_add] at e2
  rw [e1, e2, intervalIntegral.integral_sub h.intervalIntegrable_inner (hc.intervalIntegrable _ _),
    intervalIntegral.integral_const_mul]
  change energy p γ - 4 / arcLength γ p * arcLength γ p = _
  rw [div_mul_cancel₀ _ ((strictMono_of_hasDerivAt_pos h.arc.hasDeriv h.arc.speed).pos_of_map_add h.arc.per h.arc.pos).ne']

end MobiusEnergy
