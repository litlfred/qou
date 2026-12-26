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
# The Möbius energy of a closed curve: `norm_coe_eq_min`

Archimedean step: T3 `norm_coe_eq_min`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

theorem norm_coe_eq_min {ℓ a : ℝ} (h0 : 0 ≤ a) (h1 : a ≤ ℓ) : ‖(a : AddCircle ℓ)‖ = min a (ℓ - a) := by
  rcases h0.eq_or_lt with rfl | h0
  · simp [h1]
  have hl : 0 < ℓ := h0.trans_le h1
  rcases le_total a (ℓ / 2) with h | h
  · rw [min_eq_left (by linarith), (AddCircle.norm_coe_eq_abs_iff ℓ hl.ne').2 (by rw [abs_of_pos h0, abs_of_pos hl]; exact h), abs_of_pos h0]
  · have e : |a - ℓ| = ℓ - a := by rw [abs_of_nonpos (by linarith)]; ring
    have := (AddCircle.norm_coe_eq_abs_iff ℓ hl.ne' (x := a - ℓ)).2 (by rw [e, abs_of_pos hl]; linarith)
    rw [AddCircle.coe_sub, AddCircle.coe_period ℓ, sub_zero] at this
    rw [this, e, min_eq_right (by linarith)]

end MobiusEnergy
