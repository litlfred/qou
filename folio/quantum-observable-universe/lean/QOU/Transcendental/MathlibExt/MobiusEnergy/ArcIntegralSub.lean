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

/-!
# The Möbius energy of a closed curve: `Arc.integral_sub`

Archimedean step: T3 `Arc.integral_sub`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

/-- **The subtracted terms of two closed curves over the same parameter circle differ, after one integration, by an
exact term.** -/
theorem Arc.integral_sub {p ℓ ℓ' : ℝ} {S v S' v' : ℝ → ℝ} (h : Arc p ℓ S v) (h' : Arc p ℓ' S' v') (t : ℝ)
    (hi : IntervalIntegrable (fun s => v s * v t / ‖((S s - S t : ℝ) : AddCircle ℓ)‖ ^ 2
      - v' s * v' t / ‖((S' s - S' t : ℝ) : AddCircle ℓ')‖ ^ 2) volume t (t + p)) :
    ∫ s in t..t + p, (v s * v t / ‖((S s - S t : ℝ) : AddCircle ℓ)‖ ^ 2
      - v' s * v' t / ‖((S' s - S' t : ℝ) : AddCircle ℓ')‖ ^ 2)
      = 4 * v' t / ℓ' - 4 * v t / ℓ := by
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt_of_tendsto (by linarith [h.pos])
    (fun s hs => (h.hasDerivAt_prim hs).sub (h'.hasDerivAt_prim hs)) hi
    (((h.tendsto_right t).sub (h'.tendsto_right t)).congr fun s => by simp only [Pi.sub_apply]; ring)
    (((h.tendsto_left t).sub (h'.tendsto_left t)).congr fun s => by simp only [Pi.sub_apply]; ring)]
  ring

end MobiusEnergy
