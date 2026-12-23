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
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveHasDerivAt
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveChordLe
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsOpenCurveHasDerivAt
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsOpenCurveHasDerivAtLength

/-!
# The Möbius energy of a closed curve: `chord_le`

Archimedean step: T3 `chord_le`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

namespace IsOpenCurve
variable {η : ℝ → F} {a b : ℝ} (h : IsOpenCurve η a b)
include h

theorem chord_le {x s : ℝ} (hx : x ∈ Ioo a b) (hs : s ∈ Ioo a b) :
    ‖η s - η x‖ ≤ |∫ u in x..s, ‖deriv η u‖| := by
  have key {x s : ℝ} (hx : x ∈ Ioo a b) (hs : s ∈ Ioo a b) (hxs : x ≤ s) :
      ‖η s - η x‖ ≤ ∫ u in x..s, ‖deriv η u‖ := by
    have hsub : Icc x s ⊆ Ioo a b := fun y hy => ⟨hx.1.trans_le hy.1, hy.2.trans_lt hs.2⟩
    refine image_norm_le_of_norm_deriv_right_le_deriv_boundary' (f := fun y => η y - η x) (f' := deriv η)
      (B := fun s => ∫ u in x..s, ‖deriv η u‖) (B' := fun s => ‖deriv η s‖)
      (fun y hy => ((h.hasDerivAt (hsub hy)).continuousAt.sub continuousAt_const).continuousWithinAt)
      (fun y hy => ((h.hasDerivAt (hsub (Ico_subset_Icc_self hy))).sub_const _).hasDerivWithinAt) (by simp)
      (fun y hy => (h.hasDerivAt_length hx (hsub hy)).continuousAt.continuousWithinAt)
      (fun y hy => (h.hasDerivAt_length hx (hsub (Ico_subset_Icc_self hy))).hasDerivWithinAt)
      (fun y _ => le_rfl) ⟨hxs, le_rfl⟩
  rcases le_total x s with hxs | hxs
  · exact (key hx hs hxs).trans (le_abs_self _)
  · rw [norm_sub_rev, intervalIntegral.integral_symm, abs_neg]
    exact (key hs hx hxs).trans (le_abs_self _)

end IsOpenCurve
end MobiusEnergy
