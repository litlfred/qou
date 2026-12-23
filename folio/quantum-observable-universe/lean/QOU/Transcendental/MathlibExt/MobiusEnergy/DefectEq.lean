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
import QOU.Transcendental.MathlibExt.MobiusEnergy.HasDerivAtView
import QOU.Transcendental.MathlibExt.MobiusEnergy.NormDerivView

/-!
# The Möbius energy of a closed curve: `defect_eq`

Archimedean step: T3 `defect_eq`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

theorem defect_eq {γ : ℝ → E} {t s : ℝ} (h : DifferentiableAt ℝ γ s) (h0 : γ s ≠ γ t) :
    defect γ t s = ‖deriv γ t‖ * ‖deriv (view γ t) s‖ + ⟪deriv (view γ t) s, deriv γ t⟫ := by
  rw [(hasDerivAt_view h.hasDerivAt h0).deriv, norm_deriv_view (sub_ne_zero.2 h0), defect, inner_sub_left,
    inner_smul_left, inner_smul_left, real_inner_comm (deriv γ t) (γ s - γ t)]
  simp only [conj_trivial]
  ring

end MobiusEnergy
