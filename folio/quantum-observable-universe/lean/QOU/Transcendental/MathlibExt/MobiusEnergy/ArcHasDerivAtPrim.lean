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
import QOU.Transcendental.MathlibExt.MobiusEnergy.HasDerivAtPrim

/-!
# The Möbius energy of a closed curve: `hasDerivAt_prim`

Archimedean step: T3 `hasDerivAt_prim`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

namespace Arc
variable {p ℓ : ℝ} {S v : ℝ → ℝ} (h : Arc p ℓ S v)
include h

theorem hasDerivAt_prim {t s : ℝ} (hs : s ∈ Ioo t (t + p)) :
    HasDerivAt (fun s => v t * prim ℓ (S s - S t)) (v s * v t / ‖((S s - S t : ℝ) : AddCircle ℓ)‖ ^ 2) s := by
  have hm := (strictMono_of_hasDerivAt_pos h.hasDeriv h.speed).sub_mem_Ioo_of_map_add h.per hs
  have := ((MobiusEnergy.hasDerivAt_prim hm.1 hm.2).comp s ((h.hasDeriv s).sub_const (S t))).const_mul (v t)
  exact this.congr_deriv (by ring)

end Arc
end MobiusEnergy
