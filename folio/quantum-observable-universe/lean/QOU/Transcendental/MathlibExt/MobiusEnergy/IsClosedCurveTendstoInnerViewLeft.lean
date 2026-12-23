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
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveTendstoInnerView

/-!
# The Möbius energy of a closed curve: `tendsto_inner_view_left`

Archimedean step: T3 `tendsto_inner_view_left`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsClosedCurve
variable {p : ℝ} {γ : ℝ → E} (h : IsClosedCurve p γ)
include h

theorem tendsto_inner_view_left (t : ℝ) : Tendsto (fun s => ⟪view γ t s, deriv γ t⟫) (𝓝[<] (t + p)) atBot := by
  obtain ⟨L, hL⟩ := h.tendsto_inner_view t
  have ht : Tendsto (fun s => s - p) (𝓝[<] (t + p)) (𝓝[<] t) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have : ContinuousAt (fun s : ℝ => s - p) (t + p) := by fun_prop
      simpa using this.tendsto.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with s hs
      have : s < t + p := hs
      exact show s - p < t by linarith
  have h1 := hL.mono_left (nhdsWithin_mono t fun x (hx : x < t) => hx.ne)
  have h2 : Tendsto (fun s => 1 / (s - t)) (𝓝[<] t) atBot := by
    simp only [one_div]
    refine tendsto_inv_nhdsLT_zero.comp (tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩)
    · have : ContinuousAt (fun s : ℝ => s - t) t := by fun_prop
      simpa using this.tendsto.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with s hs using sub_neg.2 (mem_Iio.1 hs)
  refine ((h1.add_atBot h2).comp ht).congr fun s => ?_
  have e : view γ t (s - p) = view γ t s := by rw [view, view, h.periodic.sub_eq]
  simp only [Function.comp, e]; ring

end IsClosedCurve
end MobiusEnergy
