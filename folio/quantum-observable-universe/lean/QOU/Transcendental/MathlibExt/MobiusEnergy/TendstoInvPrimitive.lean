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

/-!
# The Möbius energy of a closed curve: `tendsto_inv_primitive`

Archimedean step: T3 `tendsto_inv_primitive`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

/-- Second-order expansion of a primitive at a point. -/
theorem tendsto_inv_primitive {S v : ℝ → ℝ} {t a : ℝ} (hS : ∀ᶠ s in 𝓝 t, HasDerivAt S (v s) s)
    (hv : HasDerivAt v a t) (h0 : 0 < v t) :
    Tendsto (fun s => v t / (S s - S t) - 1 / (s - t)) (𝓝[≠] t) (𝓝 (-a / 2 / v t)) := by
  have hS0 := hS.self_of_nhds
  have h1 : Tendsto (fun s => (v t * (s - t) - (S s - S t)) / (s - t) ^ 2) (𝓝[≠] t) (𝓝 (-a / 2)) := by
    refine HasDerivAt.lhopital_zero_nhdsNE (f' := fun s => v t - v s) (g' := fun s => 2 * (s - t))
      ((hS.filter_mono nhdsWithin_le_nhds).mono fun s hs => ?_) (.of_forall fun s => ?_) ?_ ?_ ?_ ?_
    · exact ((((hasDerivAt_id s).sub_const t).const_mul (v t)).sub (hs.sub_const _)).congr_deriv (by ring)
    · exact (((hasDerivAt_id s).sub_const t).pow 2).congr_deriv (by simp)
    · filter_upwards [self_mem_nhdsWithin] with s hs
      exact mul_ne_zero two_ne_zero (sub_ne_zero.2 hs)
    · have : ContinuousAt (fun s => v t * (s - t) - (S s - S t)) t := by
        have := hS0.continuousAt; fun_prop
      simpa using this.tendsto.mono_left nhdsWithin_le_nhds
    · have : ContinuousAt (fun s : ℝ => (s - t) ^ 2) t := by fun_prop
      simpa using this.tendsto.mono_left nhdsWithin_le_nhds
    · refine ((hasDerivAt_iff_tendsto_slope.1 hv).const_mul (-1 / 2)).congr' ?_ |>.trans_eq ?_
      · filter_upwards [self_mem_nhdsWithin] with s hs
        have : s - t ≠ 0 := sub_ne_zero.2 hs
        rw [slope_def_field]; field_simp; ring
      · congr 1; ring
  have h2 : Tendsto (fun s => ((S s - S t) / (s - t))⁻¹) (𝓝[≠] t) (𝓝 (v t)⁻¹) := by
    refine (((hasDerivAt_iff_tendsto_slope.1 hS0)).congr fun s => ?_).inv₀ h0.ne'
    rw [slope_def_field]
  have h3 : ∀ᶠ s in 𝓝[≠] t, S s ≠ S t := hS0.eventually_ne h0.ne'
  refine (h1.mul h2).congr' ?_
  filter_upwards [self_mem_nhdsWithin, h3] with s hs h
  have h4 : s - t ≠ 0 := sub_ne_zero.2 hs
  have h5 : S s - S t ≠ 0 := sub_ne_zero.2 h
  field_simp

end MobiusEnergy
