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

/-!
# The Möbius energy of a closed curve: `tendsto_left`

Archimedean step: T3 `tendsto_left`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

namespace Arc
variable {p ℓ : ℝ} {S v : ℝ → ℝ} (h : Arc p ℓ S v)
include h

theorem tendsto_left (t : ℝ) : Tendsto (fun s => v t * prim ℓ (S s - S t) + 1 / (s - (t + p))) (𝓝[<] (t + p))
    (𝓝 (deriv v t / 2 / v t - 2 * v t / ℓ)) := by
  have h1 := (tendsto_inv_primitive (.of_forall h.hasDeriv) (h.diff t).hasDerivAt (h.speed t)).mono_left
    (nhdsWithin_mono t fun x (hx : x < t) => hx.ne)
  have ht : Tendsto (fun s => s - p) (𝓝[<] (t + p)) (𝓝[<] t) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have : ContinuousAt (fun s : ℝ => s - p) (t + p) := by fun_prop
      simpa using this.tendsto.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with s hs
      have : s < t + p := hs
      exact show s - p < t by linarith
  have h2 : ∀ᶠ s in 𝓝[<] (t + p), ℓ / 2 < S s - S t := by
    have : ContinuousAt (fun s => S s - S t) (t + p) := (h.hasDeriv _).continuousAt.sub continuousAt_const
    have h3 := this.eventually (Ioi_mem_nhds (show ℓ / 2 < S (t + p) - S t by rw [h.per]; linarith [((strictMono_of_hasDerivAt_pos h.hasDeriv h.speed).pos_of_map_add h.per h.pos)]))
    exact h3.filter_mono nhdsWithin_le_nhds
  refine (((h1.comp ht).neg.sub_const (2 * v t / ℓ)).congr' ?_).trans_eq ?_
  · filter_upwards [h2, self_mem_nhdsWithin] with s hs hs'
    have hp : S s = S (s - p) + ℓ := by rw [← h.per, sub_add_cancel]
    have hlt : S (s - p) - S t < 0 := sub_neg.2 ((strictMono_of_hasDerivAt_pos h.hasDeriv h.speed) (by have : s < t + p := hs'; linarith))
    rw [prim, if_neg (not_le.2 hs)]
    simp only [Function.comp]
    rw [show ℓ - (S s - S t) = -(S (s - p) - S t) by rw [hp]; ring, show s - p - t = s - (t + p) by ring]
    have := hlt.ne
    rw [one_div_neg_eq_neg_one_div]
    ring
  · congr 1; ring

end Arc
end MobiusEnergy
