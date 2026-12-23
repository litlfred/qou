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
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveSpeedPos
import QOU.Transcendental.MathlibExt.MobiusEnergy.TendstoSecondOrder

/-!
# The Möbius energy of a closed curve: `IsClosedCurve.tendsto_inner_view`

Archimedean step: T3 `IsClosedCurve.tendsto_inner_view`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- The projection of the inverted curve on the tangent has the same pole, `1/(s-t)`, on both sides. -/
theorem IsClosedCurve.tendsto_inner_view {p : ℝ} {γ : ℝ → E} (h : IsClosedCurve p γ) (t : ℝ) :
    ∃ L, Tendsto (fun s => ⟪view γ t s, deriv γ t⟫ - 1 / (s - t)) (𝓝[≠] t) (𝓝 L) := by
  obtain ⟨q, hq⟩ := tendsto_second_order h.smooth t
  have h1 := hasDerivAt_iff_tendsto_slope.1 (h.hasDerivAt t)
  have h2 := (hq.inner h1).mul (((h1.norm).pow 2).inv₀ (pow_ne_zero 2 (h.speed_pos t).ne'))
  refine ⟨_, h2.congr' ?_⟩
  have hne : ∀ᶠ s in 𝓝[≠] t, γ s ≠ γ t := (h.hasDerivAt t).eventually_ne (h.regular t)
  filter_upwards [self_mem_nhdsWithin, hne] with s hs hs'
  have h3 : s - t ≠ 0 := sub_ne_zero.2 hs
  have h4 : ‖γ s - γ t‖ ≠ 0 := norm_ne_zero_iff.2 (sub_ne_zero.2 hs')
  rw [slope_def_module, view, inner_smul_left, inner_smul_left, inner_smul_right, inner_sub_left, inner_smul_left,
    real_inner_self_eq_norm_sq, norm_smul, norm_inv, Real.norm_eq_abs, mul_pow, inv_pow, sq_abs,
    real_inner_comm (deriv γ t) (γ s - γ t)]
  simp only [conj_trivial]
  field_simp

end MobiusEnergy
