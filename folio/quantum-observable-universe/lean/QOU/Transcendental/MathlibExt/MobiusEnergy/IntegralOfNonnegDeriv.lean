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
# The Möbius energy of a closed curve: `integral_of_nonneg_deriv`

Archimedean step: T3 `integral_of_nonneg_deriv`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

/-- A nonnegative derivative on an open interval, of a function with limits at both ends, is integrable, and its
integral is the difference of the limits. -/
theorem integral_of_nonneg_deriv {f f' : ℝ → ℝ} {a b la lb : ℝ} (hab : a < b)
    (hd : ∀ x ∈ Ioo a b, HasDerivAt f (f' x) x) (h0 : ∀ x ∈ Ioo a b, 0 ≤ f' x)
    (ha : Tendsto f (𝓝[>] a) (𝓝 la)) (hb : Tendsto f (𝓝[<] b) (𝓝 lb)) :
    IntervalIntegrable f' volume a b ∧ ∫ x in a..b, f' x = lb - la := by
  have hc : ContinuousOn f (Ioo a b) := fun x hx => (hd x hx).continuousAt.continuousWithinAt
  have hi : IntervalIntegrable f' volume a b := by
    rw [intervalIntegrable_iff_integrableOn_Ioc_of_le hab.le]
    refine intervalIntegral.integrableOn_deriv_of_nonneg (g := extendFrom (Ioo a b) f)
      (continuousOn_Icc_extendFrom_Ioo hab.ne hc ha hb) (fun x hx => ?_) h0
    refine (hd x hx).congr_of_eventuallyEq ?_
    filter_upwards [isOpen_Ioo.mem_nhds hx] with y hy
    exact extendFrom_eq (subset_closure hy) (hc y hy)
  exact ⟨hi, intervalIntegral.integral_eq_sub_of_hasDerivAt_of_tendsto hab hd hi ha hb⟩

end MobiusEnergy
