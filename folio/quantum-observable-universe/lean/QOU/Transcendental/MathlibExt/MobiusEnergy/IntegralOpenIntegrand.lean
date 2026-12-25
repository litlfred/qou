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
import QOU.Transcendental.MathlibExt.MobiusEnergy.TendstoInvPrimitive
import QOU.Transcendental.MathlibExt.MobiusEnergy.HasDerivAtPrim
import QOU.Transcendental.MathlibExt.MobiusEnergy.ArcHasDerivAtPrim
import QOU.Transcendental.MathlibExt.MobiusEnergy.ArcTendstoRight
import QOU.Transcendental.MathlibExt.MobiusEnergy.ArcTendstoLeft
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveHasDerivAt
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurvePeriodicDeriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveArc
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurvePeriodicIntegrand
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveContinuousArcLength
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveMeasurableIntegrand
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveIntervalIntegrableIntegrand
import QOU.Transcendental.MathlibExt.MobiusEnergy.IntegralOfNonnegDeriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveContinuousOnIntegrand
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsOpenCurveHasDerivAt
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsOpenCurveDifferentiableAtSpeed
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsOpenCurveHasDerivAtLength
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsOpenCurveLengthNe
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsOpenCurveTendstoDivLength
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsOpenCurveOpenIntegrandNonneg
import QOU.Transcendental.MathlibExt.MobiusEnergy.OpenIntegrandEq

/-!
# The Möbius energy of a closed curve: `integral_openIntegrand`

Archimedean step: T3 `integral_openIntegrand`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [NormedAddCommGroup F] [InnerProductSpace ℝ F]
variable {p t : ℝ} {γ : ℝ → E} {η : ℝ → F} {r : ℝ → ℝ}

theorem integral_openIntegrand (h : IsClosedCurve p γ) (hη : IsOpenCurve η t (t + p))
    (hr : ChordRelatedOn γ η r (Ioo t (t + p))) {x : ℝ} (hx : x ∈ Ioo t (t + p)) :
    IntervalIntegrable (openIntegrand η x) volume t (t + p) ∧ ∫ s in t..t + p, openIntegrand η x s
      = (∫ s in t..t + p, integrand p γ x s) - 4 / arcLength γ p * ‖deriv γ x‖ := by
  have hp := h.pos
  set ℓ := arcLength γ p
  set S := arcLength γ
  set Λ : ℝ → ℝ := fun s => ∫ u in x..s, ‖deriv η u‖ with hΛ
  have hΛx : Λ x = 0 := intervalIntegral.integral_same
  have hi := h.intervalIntegrable_integrand x
  have hcp : Continuous fun s => ∫ y in x..s, integrand p γ x y :=
    intervalIntegral.continuous_primitive (fun a b => hi a b) x
  have hne {s : ℝ} (hs : s ∈ Ioo t (t + p)) (h0 : s ≠ x) : γ s ≠ γ x := by
    rcases h0.lt_or_gt with h1 | h1
    · have := h.periodic.ne_of_mem_Ioo h.pos h.injOn (t := x) (s := s + p) ⟨by linarith [hs.1, hx.2], by linarith⟩
      rwa [h.periodic] at this
    · exact h.periodic.ne_of_mem_Ioo h.pos h.injOn ⟨h1, by linarith [hs.2, hx.1]⟩
  have hnn {s : ℝ} (hs : s ∈ Ioo t (t + p)) (h0 : s ≠ x) : 0 ≤ openIntegrand η x s := by
    refine hη.openIntegrand_nonneg hx hs fun e => ?_
    have := hr.chord s hs x hx
    rw [sub_eq_zero.2 e, norm_zero, zero_pow two_ne_zero, eq_comm, mul_eq_zero,
      or_iff_right (mul_pos (hr.pos s hs) (hr.pos x hx)).ne', sq_eq_zero_iff, norm_eq_zero, sub_eq_zero] at this
    exact hne hs h0 this
  have hcont {s : ℝ} (hs : s ∈ Ioo t (t + p)) (h0 : s ≠ x) : ContinuousAt (integrand p γ x) s ∧
      StronglyMeasurableAtFilter (integrand p γ x) (𝓝 s) volume := by
    refine ⟨?_, (Measurable.of_uncurry_left h.measurable_integrand).stronglyMeasurable.stronglyMeasurableAtFilter⟩
    rcases h0.lt_or_gt with h1 | h1
    · have h2 : s + p ∈ Ioo x (x + p) := ⟨by linarith [hs.1, hx.2], by linarith⟩
      have h3 := (h.continuousOn_integrand x).continuousAt (isOpen_Ioo.mem_nhds h2)
      have h4 : ContinuousAt (fun s => integrand p γ x (s + p)) s :=
        ContinuousAt.comp (g := integrand p γ x) (f := fun s => s + p) h3 (by fun_prop)
      exact h4.congr (.of_forall fun y => h.periodic_integrand x y)
    · exact (h.continuousOn_integrand x).continuousAt (isOpen_Ioo.mem_nhds ⟨h1, by linarith [hs.2, hx.1]⟩)
  have hdΦ {s : ℝ} (hs : s ∈ Ioo t (t + p)) (h0 : s ≠ x) :
      HasDerivAt (fun s => ∫ y in x..s, integrand p γ x y) (integrand p γ x s) s :=
    intervalIntegral.integral_hasDerivAt_right (hi x s) (hcont hs h0).2 (hcont hs h0).1
  have hdΛ {s : ℝ} (hs : s ∈ Ioo t (t + p)) (h0 : s ≠ x) :
      HasDerivAt (fun s => ‖deriv η x‖ / Λ s) (-(‖deriv η s‖ * ‖deriv η x‖ / Λ s ^ 2)) s := by
    refine ((hasDerivAt_const s ‖deriv η x‖).div (hη.hasDerivAt_length hx hs)
      (hη.length_ne hx hs h0)).congr_deriv ?_
    ring
  have hLx : Tendsto (fun s => ‖deriv η x‖ / Λ s - 1 / (s - x)) (𝓝[≠] x)
      (𝓝 (-deriv (fun s => ‖deriv η s‖) x / 2 / ‖deriv η x‖)) := by
    have := tendsto_inv_primitive (S := Λ) (v := fun s => ‖deriv η s‖) (t := x)
      (by filter_upwards [isOpen_Ioo.mem_nhds hx] with s hs using hη.hasDerivAt_length hx hs)
      (hη.differentiableAt_speed hx).hasDerivAt (norm_pos_iff.2 (hη.regular x hx))
    rw [hΛx] at this
    simpa only [sub_zero] using this
  have hPx := (hcp.tendsto x)
  rw [intervalIntegral.integral_same] at hPx
  have hend : ContinuousAt (prim ℓ) (S (t + p) - S x) := by
    have := (strictMono_of_hasDerivAt_pos h.arc.hasDeriv h.arc.speed).sub_mem_Ioo_of_map_add h.arc.per (t := x) (s := t + p) ⟨hx.2, by linarith [hx.1]⟩
    exact (hasDerivAt_prim this.1 this.2).continuousAt
  have hSc := h.continuous_arcLength
  -- the part after `x`
  obtain ⟨i1, e1⟩ := integral_of_nonneg_deriv (a := x) (b := t + p) (f' := openIntegrand η x)
    (f := fun s => (∫ y in x..s, integrand p γ x y) + (‖deriv γ x‖ * prim ℓ (S s - S x) + ‖deriv η x‖ / Λ s))
    hx.2 (fun s hs => by
      have hs' : s ∈ Ioo t (t + p) := ⟨hx.1.trans hs.1, hs.2⟩
      refine ((hdΦ hs' hs.1.ne').add ((h.arc.hasDerivAt_prim (t := x) ⟨hs.1, by linarith [hs.2, hx.1]⟩).add
        (hdΛ hs' hs.1.ne'))).congr_deriv ?_
      rw [openIntegrand_eq h hη hr hx hs']; ring)
    (fun s hs => hnn ⟨hx.1.trans hs.1, hs.2⟩ hs.1.ne')
    ((hPx.mono_left nhdsWithin_le_nhds).add (((h.arc.tendsto_right x).add
      (hLx.mono_left (nhdsWithin_mono x fun y (hy : x < y) => hy.ne'))).congr fun s => by ring))
    (((hcp.tendsto (t + p)).mono_left nhdsWithin_le_nhds).add (((hend.tendsto.comp
      ((hSc.sub continuous_const).tendsto (t + p) |>.mono_left nhdsWithin_le_nhds)).const_mul ‖deriv γ x‖).add
      (hη.tendsto_div_length hx _ (Ioo_mem_nhdsLT hη.lt) hη.right)))
  -- the part before `x`
  have hshift : Tendsto (fun s => s + p) (𝓝[<] x) (𝓝[<] (x + p)) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have : ContinuousAt (fun s : ℝ => s + p) x := by fun_prop
      exact this.tendsto.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with s hs
      have : s < x := hs
      exact show s + p < x + p by linarith
  obtain ⟨i2, e2⟩ := integral_of_nonneg_deriv (a := t) (b := x) (f' := openIntegrand η x)
    (f := fun s => (∫ y in x..s, integrand p γ x y) + (‖deriv γ x‖ * prim ℓ (S (s + p) - S x) + ‖deriv η x‖ / Λ s))
    hx.1 (fun s hs => by
      have hs' : s ∈ Ioo t (t + p) := ⟨hs.1, hs.2.trans hx.2⟩
      have h2 : s + p ∈ Ioo x (x + p) := ⟨by linarith [hs.1, hx.2], by linarith [hs.2]⟩
      refine ((hdΦ hs' hs.2.ne).add (((h.arc.hasDerivAt_prim (t := x) h2).comp_add_const s p).add
        (hdΛ hs' hs.2.ne))).congr_deriv ?_
      rw [openIntegrand_eq h hη hr hx hs', h.periodic_deriv, h.arc.per, add_sub_right_comm, AddCircle.coe_add,
        AddCircle.coe_period ℓ, add_zero]
      ring)
    (fun s hs => hnn ⟨hs.1, hs.2.trans hx.2⟩ hs.2.ne)
    (((hcp.tendsto t).mono_left nhdsWithin_le_nhds).add (((hend.tendsto.comp
      (((hSc.comp (continuous_id.add continuous_const)).sub continuous_const).tendsto t
        |>.mono_left nhdsWithin_le_nhds)).const_mul ‖deriv γ x‖).add
      (hη.tendsto_div_length hx _ (Ioo_mem_nhdsGT hη.lt) hη.left)))
    ((hPx.mono_left nhdsWithin_le_nhds).add ((((h.arc.tendsto_left x).comp hshift).add
      (hLx.mono_left (nhdsWithin_mono x fun y (hy : y < x) => hy.ne))).congr fun s => by
        simp only [Function.comp]; rw [add_sub_add_right_eq_sub]; ring))
  refine ⟨i2.trans i1, ?_⟩
  rw [← intervalIntegral.integral_add_adjacent_intervals i2 i1, e1, e2,
    ← intervalIntegral.integral_add_adjacent_intervals (hi t x) (hi x (t + p)), intervalIntegral.integral_symm t x]
  ring

end MobiusEnergy
