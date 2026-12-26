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

/-!
# The Möbius energy of a closed curve: `speed_of_chord`

Archimedean step: T3 `speed_of_chord`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [NormedAddCommGroup F] [InnerProductSpace ℝ F]

/-- The speeds are then related by the factor `r`. -/
theorem speed_of_chord {γ : ℝ → E} {η : ℝ → F} {r : ℝ → ℝ} {t : ℝ} (hc : ContinuousAt r t) (h0 : 0 < r t)
    (h : ∀ᶠ s in 𝓝 t, ‖η s - η t‖ ^ 2 = r s * r t * ‖γ s - γ t‖ ^ 2)
    (h1 : DifferentiableAt ℝ γ t) (h2 : DifferentiableAt ℝ η t) : ‖deriv η t‖ = r t * ‖deriv γ t‖ := by
  have a := (hasDerivAt_iff_tendsto_slope.1 h1.hasDerivAt).norm.pow 2
  have b := (hasDerivAt_iff_tendsto_slope.1 h2.hasDerivAt).norm.pow 2
  have c : Tendsto (fun s => r s * r t) (𝓝[≠] t) (𝓝 (r t * r t)) :=
    (hc.tendsto.mono_left nhdsWithin_le_nhds).mul_const _
  have d := tendsto_nhds_unique b ((c.mul a).congr' ?_)
  · rw [← abs_of_pos h0, ← sq_eq_sq₀ (norm_nonneg _) (by positivity), d, mul_pow, sq_abs]; ring
  · filter_upwards [h.filter_mono nhdsWithin_le_nhds] with s hs
    simp only [slope, vsub_eq_sub, norm_smul, mul_pow, hs]; ring

end MobiusEnergy
