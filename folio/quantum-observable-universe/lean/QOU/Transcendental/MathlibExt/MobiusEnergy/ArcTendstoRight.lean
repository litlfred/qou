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
# The Möbius energy of a closed curve: `tendsto_right`

Archimedean step: T3 `tendsto_right`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

namespace Arc
variable {p ℓ : ℝ} {S v : ℝ → ℝ} (h : Arc p ℓ S v)
include h

theorem tendsto_right (t : ℝ) : Tendsto (fun s => v t * prim ℓ (S s - S t) + 1 / (s - t)) (𝓝[>] t)
    (𝓝 (deriv v t / 2 / v t + 2 * v t / ℓ)) := by
  have h1 := (tendsto_inv_primitive (.of_forall h.hasDeriv) (h.diff t).hasDerivAt (h.speed t)).mono_left
    (nhdsWithin_mono t fun x (hx : t < x) => hx.ne')
  have h2 : ∀ᶠ s in 𝓝[>] t, S s - S t ≤ ℓ / 2 := by
    have : ContinuousAt (fun s => S s - S t) t := (h.hasDeriv t).continuousAt.sub continuousAt_const
    have h3 := this.eventually (Iio_mem_nhds (show S t - S t < ℓ / 2 by linarith [((strictMono_of_hasDerivAt_pos h.hasDeriv h.speed).pos_of_map_add h.per h.pos)]))
    exact (h3.filter_mono nhdsWithin_le_nhds).mono fun s hs => le_of_lt hs
  refine ((h1.neg.add_const (2 * v t / ℓ)).congr' ?_).trans_eq ?_
  · filter_upwards [h2] with s hs
    rw [prim, if_pos hs]; ring
  · congr 1; ring

end Arc
end MobiusEnergy
