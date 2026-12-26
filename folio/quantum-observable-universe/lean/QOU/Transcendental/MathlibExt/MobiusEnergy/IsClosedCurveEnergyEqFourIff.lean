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
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveEnergyEq
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveIsRoundCircleOfDefect
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveIntegralDefectEq
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveExistsDefectEqZero
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveDefectEqZeroOfIsRoundCircle

/-!
# The Möbius energy of a closed curve: `energy_eq_four_iff`

Archimedean step: T3 `energy_eq_four_iff`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsClosedCurve
variable {p : ℝ} {γ : ℝ → E} (h : IsClosedCurve p γ)
include h

/-- **The Möbius energy of a closed curve is `4` exactly when the curve is a round circle** (Freedman–He–Wang). -/
theorem energy_eq_four_iff : energy p γ = 4 ↔ IsRoundCircle (range γ) := by
  constructor
  · intro h4
    obtain ⟨t, ht⟩ := h.exists_defect_eq_zero h4
    exact h.isRoundCircle_of_defect ht
  · intro hC
    rw [h.energy_eq]
    have e (t : ℝ) : ∫ s in (0)..p, defect γ t s = 0 := by
      rw [h.integral_defect_eq, intervalIntegral.integral_of_le (by linarith [h.pos]), integral_Ioc_eq_integral_Ioo,
        setIntegral_congr_fun measurableSet_Ioo fun s hs => h.defect_eq_zero_of_isRoundCircle hC hs]
      simp
    simp [e]

end IsClosedCurve
end MobiusEnergy
