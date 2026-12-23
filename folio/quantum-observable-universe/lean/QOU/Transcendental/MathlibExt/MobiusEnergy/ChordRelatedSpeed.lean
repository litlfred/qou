import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.Analysis.Calculus.LHopital
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Convex.StrictConvexBetween
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.InnerProductSpace.Convex
import Mathlib.Analysis.Normed.Affine.Isometry
import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Geometry.Euclidean.Inversion.Calculus
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.MeasureTheory.Integral.Prod
import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveHasDerivAt

/-!
# The Möbius energy of a closed curve: `ChordRelated.speed`

Archimedean step: T3 `ChordRelated.speed`

-- Ref: [freedman1994] §2, Theorem 2.1
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [NormedAddCommGroup F] [InnerProductSpace ℝ F]

/-- The speeds are then related by the factor `r`. -/
theorem ChordRelated.speed {γ : ℝ → E} {η : ℝ → F} {r : ℝ → ℝ} (h : ChordRelated γ η r) {t : ℝ}
    (h1 : DifferentiableAt ℝ γ t) (h2 : DifferentiableAt ℝ η t) : ‖deriv η t‖ = r t * ‖deriv γ t‖ := by
  have a := (hasDerivAt_iff_tendsto_slope.1 h1.hasDerivAt).norm.pow 2
  have b := (hasDerivAt_iff_tendsto_slope.1 h2.hasDerivAt).norm.pow 2
  have c : Tendsto (fun s => r s * r t) (𝓝[≠] t) (𝓝 (r t * r t)) :=
    ((h.cont.tendsto t).mono_left nhdsWithin_le_nhds).mul_const _
  have d := tendsto_nhds_unique b ((c.mul a).congr fun s => ?_)
  · rw [← abs_of_pos (h.pos t), ← sq_eq_sq₀ (norm_nonneg _) (by positivity), d, mul_pow, sq_abs]; ring
  · simp only [slope, vsub_eq_sub, norm_smul, mul_pow, h.chord]; ring

end MobiusEnergy
