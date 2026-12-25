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
import QOU.Transcendental.MathlibExt.MobiusEnergy.SpeedOfChord
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsOpenCurveHasDerivAt

/-!
# The Möbius energy of a closed curve: `openIntegrand_eq`

Archimedean step: T3 `openIntegrand_eq`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [NormedAddCommGroup F] [InnerProductSpace ℝ F]
variable {p t : ℝ} {γ : ℝ → E} {η : ℝ → F} {r : ℝ → ℝ}

theorem openIntegrand_eq (h : IsClosedCurve p γ) (hη : IsOpenCurve η t (t + p))
    (hr : ChordRelatedOn γ η r (Ioo t (t + p))) {x s : ℝ} (hx : x ∈ Ioo t (t + p)) (hs : s ∈ Ioo t (t + p)) :
    openIntegrand η x s = integrand p γ x s
      + (‖deriv γ s‖ * ‖deriv γ x‖ / ‖((arcLength γ s - arcLength γ x : ℝ) : AddCircle (arcLength γ p))‖ ^ 2
        - ‖deriv η s‖ * ‖deriv η x‖ / (∫ u in x..s, ‖deriv η u‖) ^ 2) := by
  have hsp {y : ℝ} (hy : y ∈ Ioo t (t + p)) : ‖deriv η y‖ = r y * ‖deriv γ y‖ :=
    speed_of_chord (hr.cont.continuousAt (isOpen_Ioo.mem_nhds hy)) (hr.pos y hy)
      (by filter_upwards [isOpen_Ioo.mem_nhds hy] with z hz using hr.chord z hz y hy)
      (h.hasDerivAt y).differentiableAt (hη.hasDerivAt hy).differentiableAt
  have : 1 / ‖η s - η x‖ ^ 2 * (‖deriv η s‖ * ‖deriv η x‖) = 1 / ‖γ s - γ x‖ ^ 2 * (‖deriv γ s‖ * ‖deriv γ x‖) := by
    have h3 : r s * r x ≠ 0 := (mul_pos (hr.pos s hs) (hr.pos x hx)).ne'
    rw [hr.chord s hs x hx, hsp hs, hsp hx, one_div_mul_eq_div, one_div_mul_eq_div,
      show r s * ‖deriv γ s‖ * (r x * ‖deriv γ x‖) = r s * r x * (‖deriv γ s‖ * ‖deriv γ x‖) by ring,
      mul_div_mul_left _ _ h3]
  rw [openIntegrand, integrand, sub_mul, sub_mul, this]; ring

end MobiusEnergy
