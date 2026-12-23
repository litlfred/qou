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
# The Möbius energy of a closed curve: `hasDerivAt_view`

Archimedean step: T3 `hasDerivAt_view`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

theorem hasDerivAt_view {γ : ℝ → E} {γ' : E} {t s : ℝ} (h : HasDerivAt γ γ' s) (h0 : γ s ≠ γ t) :
    HasDerivAt (view γ t) ((‖γ s - γ t‖ ^ 2)⁻¹ • γ'
      - (2 * ⟪γ', γ s - γ t⟫ / ‖γ s - γ t‖ ^ 4) • (γ s - γ t)) s := by
  have hn : ‖γ s - γ t‖ ^ 2 ≠ 0 := pow_ne_zero 2 (norm_ne_zero_iff.2 (sub_ne_zero.2 h0))
  have h1 := h.sub_const (γ t)
  refine ((h1.norm_sq.inv hn).smul h1).congr_deriv ?_
  have e : -(2 * ⟪γ s - γ t, γ'⟫) / (‖γ s - γ t‖ ^ 2) ^ 2 = -(2 * ⟪γ', γ s - γ t⟫ / ‖γ s - γ t‖ ^ 4) := by
    rw [real_inner_comm]; ring
  simp only [Pi.inv_apply]
  rw [e, neg_smul, ← sub_eq_add_neg]

end MobiusEnergy
