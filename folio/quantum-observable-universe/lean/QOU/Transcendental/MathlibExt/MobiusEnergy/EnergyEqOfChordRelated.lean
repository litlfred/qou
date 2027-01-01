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
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveHasDerivAt
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveContDiffSpeed
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveArc
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurvePeriodicIntegrand
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveIntervalIntegrableIntegrand
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveIntervalIntegrableInner
import QOU.Transcendental.MathlibExt.MobiusEnergy.ChordRelatedSpeed

/-!
# The Möbius energy of a closed curve: `energy_eq_of_chordRelated`

Archimedean step: T3 `energy_eq_of_chordRelated`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [NormedAddCommGroup F] [InnerProductSpace ℝ F]

/-- **Möbius invariance of the Möbius energy, chord form.** -/
theorem energy_eq_of_chordRelated {p : ℝ} {γ : ℝ → E} {η : ℝ → F} {r : ℝ → ℝ} (h : IsClosedCurve p γ)
    (h' : IsClosedCurve p η) (hr : ChordRelated γ η r) : energy p η = energy p γ := by
  have hsp (t : ℝ) : ‖deriv η t‖ = r t * ‖deriv γ t‖ :=
    hr.speed (h.hasDerivAt t).differentiableAt (h'.hasDerivAt t).differentiableAt
  have e1 (t s : ℝ) : integrand p η t s - integrand p γ t s
      = ‖deriv γ s‖ * ‖deriv γ t‖ / ‖((arcLength γ s - arcLength γ t : ℝ) : AddCircle (arcLength γ p))‖ ^ 2
        - ‖deriv η s‖ * ‖deriv η t‖ / ‖((arcLength η s - arcLength η t : ℝ) : AddCircle (arcLength η p))‖ ^ 2 := by
    have : 1 / ‖η s - η t‖ ^ 2 * (‖deriv η s‖ * ‖deriv η t‖) = 1 / ‖γ s - γ t‖ ^ 2 * (‖deriv γ s‖ * ‖deriv γ t‖) := by
      have h3 : r s * r t ≠ 0 := (mul_pos (hr.pos s) (hr.pos t)).ne'
      rw [hr.chord, hsp, hsp, one_div_mul_eq_div, one_div_mul_eq_div,
        show r s * ‖deriv γ s‖ * (r t * ‖deriv γ t‖) = r s * r t * (‖deriv γ s‖ * ‖deriv γ t‖) by ring,
        mul_div_mul_left _ _ h3]
    rw [integrand, integrand, sub_mul, sub_mul, this]; ring
  have e2 (t : ℝ) : (∫ s in (0)..p, integrand p η t s) - ∫ s in (0)..p, integrand p γ t s
      = 4 / arcLength η p * ‖deriv η t‖ - 4 / arcLength γ p * ‖deriv γ t‖ := by
    have hi := (h'.intervalIntegrable_integrand t t (t + p)).sub (h.intervalIntegrable_integrand t t (t + p))
    have a := (h.periodic_integrand t).intervalIntegral_add_eq 0 t
    have b := (h'.periodic_integrand t).intervalIntegral_add_eq 0 t
    rw [zero_add] at a b
    rw [a, b, ← intervalIntegral.integral_sub (h'.intervalIntegrable_integrand _ _ _)
      (h.intervalIntegrable_integrand _ _ _), intervalIntegral.integral_congr fun s _ => e1 t s,
      h.arc.integral_sub h'.arc t (hi.congr fun s _ => e1 t s)]
    ring
  rw [← sub_eq_zero, energy, energy,
    ← intervalIntegral.integral_sub h'.intervalIntegrable_inner h.intervalIntegrable_inner,
    intervalIntegral.integral_congr fun t _ => e2 t, intervalIntegral.integral_sub
      ((continuous_const.fun_mul h'.contDiff_speed.continuous).intervalIntegrable _ _)
      ((continuous_const.fun_mul h.contDiff_speed.continuous).intervalIntegrable _ _),
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul]
  change 4 / arcLength η p * arcLength η p - 4 / arcLength γ p * arcLength γ p = 0
  have hl := (strictMono_of_hasDerivAt_pos h.arc.hasDeriv h.arc.speed).pos_of_map_add h.arc.per h.arc.pos
  have hl' := (strictMono_of_hasDerivAt_pos h'.arc.hasDeriv h'.arc.speed).pos_of_map_add h'.arc.per h'.arc.pos
  rw [div_mul_cancel₀ _ hl.ne', div_mul_cancel₀ _ hl'.ne', sub_self]

end MobiusEnergy
