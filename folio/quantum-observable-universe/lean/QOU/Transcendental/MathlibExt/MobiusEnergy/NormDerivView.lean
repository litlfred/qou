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
# The Möbius energy of a closed curve: `norm_deriv_view`

Archimedean step: T3 `norm_deriv_view`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

theorem norm_deriv_view {w x : E} (hw : w ≠ 0) :
    ‖(‖w‖ ^ 2)⁻¹ • x - (2 * ⟪x, w⟫ / ‖w‖ ^ 4) • w‖ = ‖x‖ / ‖w‖ ^ 2 := by
  have h0 : 0 < ‖w‖ := norm_pos_iff.2 hw
  rw [← sq_eq_sq₀ (norm_nonneg _) (by positivity), norm_sub_sq_real, norm_smul, norm_smul, inner_smul_left,
    inner_smul_right]
  simp only [conj_trivial, mul_pow, norm_inv, norm_pow, Real.norm_eq_abs, sq_abs]
  field_simp
  ring

end MobiusEnergy
