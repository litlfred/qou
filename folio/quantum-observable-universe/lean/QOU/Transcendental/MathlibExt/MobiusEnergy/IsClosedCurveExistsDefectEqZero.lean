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
import QOU.Transcendental.MathlibExt.MobiusEnergy.DefectNonneg
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveIntegralIntegrand
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveEnergyEq
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveContinuousOnDefect
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveIntegralDefectEq
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveIntervalIntegrableIntegralDefect

/-!
# The Möbius energy of a closed curve: `exists_defect_eq_zero`

Archimedean step: T3 `exists_defect_eq_zero`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsClosedCurve
variable {p : ℝ} {γ : ℝ → E} (h : IsClosedCurve p γ)
include h

theorem exists_defect_eq_zero (h4 : energy p γ = 4) : ∃ t, ∀ s ∈ Ioo t (t + p), defect γ t s = 0 := by
  have hp := h.pos
  have hnn (t s : ℝ) : 0 ≤ defect γ t s := defect_nonneg (h.hasDerivAt s).differentiableAt
  have h1 : ∫ t in (0)..p, ∫ s in (0)..p, defect γ t s = 0 := by have := h.energy_eq; linarith
  rw [intervalIntegral.integral_eq_zero_iff_of_le_of_nonneg_ae hp.le
    (.of_forall fun t => intervalIntegral.integral_nonneg hp.le fun s _ => hnn t s)
    h.intervalIntegrable_integral_defect] at h1
  haveI : NeBot (ae (volume.restrict (Ioc (0 : ℝ) p))) := by
    rw [ae_neBot, Ne, Measure.restrict_eq_zero, Real.volume_Ioc]; simpa using hp
  obtain ⟨t, ht⟩ := h1.exists
  refine ⟨t, ?_⟩
  simp only [Pi.zero_apply] at ht
  rw [h.integral_defect_eq, intervalIntegral.integral_eq_zero_iff_of_le_of_nonneg_ae (by linarith)
    (.of_forall fun s => hnn t s) (h.integral_integrand t).1] at ht
  exact Measure.eqOn_open_of_ae_eq (ae_restrict_of_ae_restrict_of_subset Ioo_subset_Ioc_self ht) isOpen_Ioo
    (h.continuousOn_defect t) continuousOn_const

end IsClosedCurve
end MobiusEnergy
