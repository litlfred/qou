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
# The Möbius energy of a closed curve: `tendsto_inner_view_right`

Archimedean step: T3 `tendsto_inner_view_right`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsClosedCurve
variable {p : ℝ} {γ : ℝ → E} (h : IsClosedCurve p γ)
include h

theorem tendsto_inner_view_right (t : ℝ) : Tendsto (fun s => ⟪view γ t s, deriv γ t⟫) (𝓝[>] t) atTop := by
  obtain ⟨L, hL⟩ := h.tendsto_inner_view t
  have h1 := hL.mono_left (nhdsWithin_mono t fun x (hx : t < x) => hx.ne')
  have h2 : Tendsto (fun s => 1 / (s - t)) (𝓝[>] t) atTop := by
    simp only [one_div]
    refine tendsto_inv_nhdsGT_zero.comp (tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩)
    · have : ContinuousAt (fun s : ℝ => s - t) t := by fun_prop
      simpa using this.tendsto.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with s hs using sub_pos.2 (mem_Ioi.1 hs)
  exact (h1.add_atTop h2).congr fun s => by ring

end IsClosedCurve
end MobiusEnergy
