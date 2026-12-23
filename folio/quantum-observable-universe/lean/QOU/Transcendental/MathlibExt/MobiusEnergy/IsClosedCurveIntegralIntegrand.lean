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
import QOU.Transcendental.MathlibExt.MobiusEnergy.HasDerivAtPrim
import QOU.Transcendental.MathlibExt.MobiusEnergy.ArcHasDerivAtPrim
import QOU.Transcendental.MathlibExt.MobiusEnergy.ArcTendstoRight
import QOU.Transcendental.MathlibExt.MobiusEnergy.ArcTendstoLeft
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveHasDerivAt
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveArc
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveNeOfMemIoo
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveIntervalIntegrableIntegrand
import QOU.Transcendental.MathlibExt.MobiusEnergy.IntegralOfNonnegDeriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.HasDerivAtView
import QOU.Transcendental.MathlibExt.MobiusEnergy.DefectNonneg
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveTendstoInnerView
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveContinuousOnIntegrand

/-!
# The Möbius energy of a closed curve: `integral_integrand`

Archimedean step: T3 `integral_integrand`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsClosedCurve
variable {p : ℝ} {γ : ℝ → E} (h : IsClosedCurve p γ)
include h

/-- **The cosine formula at one point.** -/
theorem integral_integrand (t : ℝ) : IntervalIntegrable (defect γ t) volume t (t + p) ∧
    ∫ s in t..t + p, integrand p γ t s = 4 / arcLength γ p * ‖deriv γ t‖ + ∫ s in t..t + p, defect γ t s := by
  have hp := h.pos
  have hlt : t < t + p := by linarith
  set ℓ := arcLength γ p
  set S := arcLength γ
  obtain ⟨L, hL⟩ := h.tendsto_inner_view t
  have hi := h.intervalIntegrable_integrand t
  have hcp : Continuous fun s => ∫ x in t..s, integrand p γ t x :=
    intervalIntegral.continuous_primitive (fun a b => hi a b) t
  have hd (s : ℝ) (hs : s ∈ Ioo t (t + p)) : HasDerivAt (fun s => (∫ x in t..s, integrand p γ t x)
      + (⟪view γ t s, deriv γ t⟫ + ‖deriv γ t‖ * prim ℓ (S s - S t))) (defect γ t s) s := by
    have hne := h.ne_of_mem_Ioo hs
    have h1 : HasDerivAt (fun s => ∫ x in t..s, integrand p γ t x) (integrand p γ t s) s :=
      intervalIntegral.integral_hasDerivAt_right (hi t s)
        (h.continuousOn_integrand t |>.stronglyMeasurableAtFilter isOpen_Ioo s hs)
        ((h.continuousOn_integrand t).continuousAt (isOpen_Ioo.mem_nhds hs))
    have h2 := (hasDerivAt_view (h.hasDerivAt s) hne).inner ℝ (hasDerivAt_const s (deriv γ t))
    refine (h1.add (h2.add (h.arc.hasDerivAt_prim hs))).congr_deriv ?_
    rw [inner_zero_right, zero_add, inner_sub_left, inner_smul_left, inner_smul_left, integrand, defect,
      real_inner_comm (deriv γ t) (γ s - γ t)]
    simp only [conj_trivial]
    ring
  have hr : Tendsto (fun s => (∫ x in t..s, integrand p γ t x)
      + (⟪view γ t s, deriv γ t⟫ + ‖deriv γ t‖ * prim ℓ (S s - S t))) (𝓝[>] t)
      (𝓝 (0 + (L + (deriv (fun t => ‖deriv γ t‖) t / 2 / ‖deriv γ t‖ + 2 * ‖deriv γ t‖ / ℓ)))) := by
    have h1 := (hcp.tendsto t).mono_left (nhdsWithin_le_nhds (s := Ioi t))
    rw [intervalIntegral.integral_same] at h1
    refine h1.add (((hL.mono_left (nhdsWithin_mono t fun x (hx : t < x) => hx.ne')).add
      (h.arc.tendsto_right t)).congr fun s => by ring)
  have hl : Tendsto (fun s => (∫ x in t..s, integrand p γ t x)
      + (⟪view γ t s, deriv γ t⟫ + ‖deriv γ t‖ * prim ℓ (S s - S t))) (𝓝[<] (t + p))
      (𝓝 ((∫ x in t..t + p, integrand p γ t x)
        + (L + (deriv (fun t => ‖deriv γ t‖) t / 2 / ‖deriv γ t‖ - 2 * ‖deriv γ t‖ / ℓ)))) := by
    have h1 := (hcp.tendsto (t + p)).mono_left (nhdsWithin_le_nhds (s := Iio (t + p)))
    have ht : Tendsto (fun s => s - p) (𝓝[<] (t + p)) (𝓝[≠] t) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
      · have : ContinuousAt (fun s : ℝ => s - p) (t + p) := by fun_prop
        simpa using this.tendsto.mono_left nhdsWithin_le_nhds
      · filter_upwards [self_mem_nhdsWithin] with s hs
        have : s < t + p := hs
        exact ne_of_lt (show s - p < t by linarith)
    refine h1.add (((hL.comp ht).add (h.arc.tendsto_left t)).congr fun s => ?_)
    have e : view γ t (s - p) = view γ t s := by rw [view, view, h.periodic.sub_eq]
    simp only [Function.comp, e]
    rw [show s - p - t = s - (t + p) by ring]; ring
  obtain ⟨a, b⟩ := integral_of_nonneg_deriv hlt hd
    (fun s _ => defect_nonneg (h.hasDerivAt s).differentiableAt) hr hl
  refine ⟨a, ?_⟩
  rw [b]; ring

end IsClosedCurve
end MobiusEnergy
